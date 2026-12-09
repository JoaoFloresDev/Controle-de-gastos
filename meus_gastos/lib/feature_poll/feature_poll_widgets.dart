// Home card of the one-tap feature poll + the lite suggestion sheet — Dart port of
// GambitCoreKit's FeaturePollCard (UX-DECISIONS.md, 08/12/2026): lightbulb + question +
// subtitle + X; the 3 options as full-width tinted rows in a per-user shuffled order (never
// a filled button: the card must not outrank the app's own action); "Outra coisa…" last,
// outlined, with a chevron. A tap = the answer → "Recebido, obrigado!" for 2.5 s → the card
// leaves. The once-only showing is spent only when the card is ≥ 50% on screen.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import 'feature_poll.dart';

// MARK: - Card

class FeaturePollCard extends StatefulWidget {
  const FeaturePollCard({super.key, required this.config, required this.onOther});

  final FeaturePollConfig config;

  /// Open the suggestion sheet (source "poll_other"); when it sends, call
  /// `FeaturePollService.instance.closeAfterOther()`.
  final VoidCallback onOther;

  @override
  State<FeaturePollCard> createState() => _FeaturePollCardState();
}

class _FeaturePollCardState extends State<FeaturePollCard> {
  final FeaturePollService _service = FeaturePollService.instance;
  late List<FeaturePollOption> _options;
  ScrollPosition? _position;
  Timer? _thanksTimer;

  FeaturePollConfig get _config => widget.config;
  FeaturePollStyle get _style => widget.config.style;

  @override
  void initState() {
    super.initState();
    _options = _service.orderedOptions(_config);
    _service.addListener(_onService);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisible());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_checkVisible);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_checkVisible);
    // Tabs in an IndexedStack stay laid out while hidden: re-check when this tab shows.
    if (Visibility.of(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisible());
    }
  }

  @override
  void dispose() {
    _thanksTimer?.cancel();
    _position?.removeListener(_checkVisible);
    _service.removeListener(_onService);
    super.dispose();
  }

  void _onService() {
    if (!mounted) return;
    setState(() {});
    if (_service.phase == FeaturePollPhase.thanks && _thanksTimer == null) {
      SemanticsService.sendAnnouncement(
          View.of(context), _config.strings.thanksTitle, Directionality.of(context));
      // With a screen reader on, the thank-you stays for the session.
      if (MediaQuery.maybeAccessibleNavigationOf(context) ?? false) return;
      _thanksTimer = Timer(FeaturePollRule.thanksDuration, _service.finishThanks);
    }
  }

  /// Reports the card once at least half of it is on screen.
  void _checkVisible() {
    if (!mounted || _service.isCardVisibleThisSession) return;
    // A route pushed over the tab (paywall, detail, sheet) hides the card.
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    // A hidden tab of an IndexedStack (laid out, not painted) is not on screen.
    if (!Visibility.of(context)) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final height = box.size.height;
    final screen = MediaQuery.sizeOf(context).height;
    final visible = (top + height).clamp(0, screen) - top.clamp(0, screen);
    if (height > 0 && visible >= (height * 0.5).clamp(0, 160)) {
      _service.noteVisible(_config.pollId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final thanks = _service.phase == FeaturePollPhase.thanks;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _style.cardBackground,
            borderRadius: BorderRadius.circular(_style.cornerRadius),
            boxShadow: _style.shadowOpacity > 0
                ? [BoxShadow(color: Colors.black.withValues(alpha: _style.shadowOpacity), blurRadius: 10, offset: const Offset(0, 4))]
                : null,
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: thanks ? _thanksView() : _questionView(),
          ),
        ),
      ),
    );
  }

  Widget _questionView() {
    final s = _config.strings;
    return Semantics(
      key: const ValueKey('question'),
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconBox(CupertinoIcons.lightbulb_fill),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(s.title,
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: _style.textPrimary)),
                    ),
                    const SizedBox(height: 3),
                    Text(s.subtitle, style: TextStyle(fontSize: 15, color: _style.textSecondary)),
                  ],
                ),
              ),
              Transform.translate(
                offset: const Offset(10, -10),
                child: Semantics(
                  button: true,
                  label: s.close,
                  excludeSemantics: true,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _service.dismiss(_config.pollId),
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(CupertinoIcons.xmark, size: 15, color: _style.textSecondary),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < _options.length; i++) ...[
            _optionRow(_options[i], i + 1),
            const SizedBox(height: 8),
          ],
          _otherRow(),
        ],
      ),
    );
  }

  Widget _iconBox(IconData icon) => Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: _style.accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: _style.accent),
      );

  Widget _optionRow(FeaturePollOption option, int position) {
    return _PressableRow(
      onTap: () {
        HapticFeedback.lightImpact();
        _service.answer(option, position, _config);
      },
      decoration: BoxDecoration(
        color: _style.accent.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(option.title,
          maxLines: 3,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: _style.accent)),
    );
  }

  Widget _otherRow() {
    return _PressableRow(
      onTap: () {
        _service.chooseOther(_options.length + 1, _config);
        widget.onOther();
      },
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _style.outline, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(_config.strings.other,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: _style.textSecondary)),
          ),
          Icon(CupertinoIcons.chevron_right, size: 15, color: _style.textSecondary),
        ],
      ),
    );
  }

  Widget _thanksView() {
    final s = _config.strings;
    return Semantics(
      key: const ValueKey('thanks'),
      container: true,
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: Icon(CupertinoIcons.checkmark_circle_fill, size: 28, color: _style.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.thanksTitle,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: _style.textPrimary)),
                const SizedBox(height: 3),
                Text(s.thanksBody, style: TextStyle(fontSize: 15, color: _style.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Press feedback by tap state only: a drag that starts on a row still scrolls the feed.
class _PressableRow extends StatefulWidget {
  const _PressableRow({required this.onTap, required this.decoration, required this.child});

  final VoidCallback onTap;
  final BoxDecoration decoration;
  final Widget child;

  @override
  State<_PressableRow> createState() => _PressableRowState();
}

class _PressableRowState extends State<_PressableRow> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.98 : 1,
          duration: const Duration(milliseconds: 120),
          child: AnimatedOpacity(
            opacity: _pressed ? 0.85 : 1,
            duration: const Duration(milliseconds: 120),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 46),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: widget.decoration,
              alignment: Alignment.centerLeft,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

// MARK: - Suggestion sheet (lite)

class FeatureSuggestionStrings {
  const FeatureSuggestionStrings({
    required this.title,
    required this.subtitle,
    required this.placeholder,
    required this.send,
    required this.cancel,
    required this.successTitle,
    required this.successBody,
    required this.close,
    required this.error,
  });

  final String title;
  final String subtitle;
  final String placeholder;
  final String send;
  final String cancel;
  final String successTitle;
  final String successBody;
  final String close;
  final String error;
}

/// Opens the text sheet; resolves true when a suggestion was sent.
Future<bool> showFeatureSuggestionSheet(
  BuildContext context, {
  required FeaturePollConfig config,
  required FeatureSuggestionStrings strings,
  required String source,
  required Color background,
}) async {
  FeaturePollService.instance.onEvent?.call('feature_suggestion_opened', {'source': source});
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: background,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => _SuggestionSheet(config: config, strings: strings, source: source),
  );
  return sent ?? false;
}

class _SuggestionSheet extends StatefulWidget {
  const _SuggestionSheet({required this.config, required this.strings, required this.source});

  final FeaturePollConfig config;
  final FeatureSuggestionStrings strings;
  final String source;

  @override
  State<_SuggestionSheet> createState() => _SuggestionSheetState();
}

class _SuggestionSheetState extends State<_SuggestionSheet> {
  final TextEditingController _text = TextEditingController();
  bool _sending = false;
  bool _sent = false;
  bool _failed = false;

  FeaturePollStyle get _style => widget.config.style;
  String get _trimmed => _text.text.trim();
  bool get _canSend => _trimmed.length >= 5 && _trimmed.length <= 1000 && !_sending;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_canSend) return;
    setState(() {
      _sending = true;
      _failed = false;
    });
    final ok = await FeaturePollService.sendSuggestion(widget.config, _trimmed, widget.source);
    if (!mounted) return;
    setState(() {
      _sending = false;
      _sent = ok;
      _failed = !ok;   // the text stays; the button is the retry
    });
    if (ok) {
      FeaturePollService.instance.onEvent?.call('feature_suggestion_sent', {'source': widget.source});
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: _sent ? _success(s) : _form(s),
        ),
      ),
    );
  }

  Widget _form(FeatureSuggestionStrings s) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(s.cancel, style: TextStyle(color: _style.accent, fontSize: 17)),
          ),
        ),
        Text(s.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _style.textPrimary)),
        const SizedBox(height: 6),
        Text(s.subtitle, style: TextStyle(fontSize: 15, color: _style.textSecondary)),
        const SizedBox(height: 14),
        CupertinoTextField(
          controller: _text,
          autofocus: true,
          minLines: 5,
          maxLines: 8,
          maxLength: 1000,
          placeholder: s.placeholder,
          placeholderStyle: TextStyle(color: _style.textSecondary.withValues(alpha: 0.8), fontSize: 17),
          style: TextStyle(color: _style.textPrimary, fontSize: 17),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _style.cardBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _style.outline),
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (_failed) ...[
          const SizedBox(height: 8),
          Text(s.error, style: const TextStyle(color: Colors.red, fontSize: 13)),
        ],
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: CupertinoButton(
            color: _style.accent,
            disabledColor: _style.accent.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(14),
            onPressed: _canSend ? _send : null,
            child: _sending
                ? const CupertinoActivityIndicator(color: Colors.white)
                : Text(s.send, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  Widget _success(FeatureSuggestionStrings s) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        Icon(CupertinoIcons.checkmark_circle_fill, size: 56, color: _style.accent),
        const SizedBox(height: 14),
        Text(s.successTitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _style.textPrimary)),
        const SizedBox(height: 8),
        Text(s.successBody, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: _style.textSecondary)),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: CupertinoButton(
            color: _style.accent,
            borderRadius: BorderRadius.circular(14),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(s.close, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }
}
