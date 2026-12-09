// Meus Gastos' one-tap feature poll (card #375, 08/12/2026): the 3 premium candidates +
// "Outra coisa…", at the end of the Dashboards feed (after the category progress bars —
// UX-DECISIONS.md). "Sugerir uma ideia" lives in Settings, below the options card.
// Rule / card / sheet: feature_poll.dart + feature_poll_widgets.dart (port of GambitCoreKit).

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:meus_gastos/designSystem/Constants/AppColors.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';
import 'package:meus_gastos/services/AnalyticsService.dart';
import 'package:meus_gastos/services/ProManeger.dart';

import 'feature_poll.dart';
import 'feature_poll_widgets.dart';

// MARK: - Constants

/// pubspec version (Flutter has no bundle version without a plugin); the update check also
/// reads the binary's timestamp, so a stale value here only mislabels the server line.
const String kMgAppVersion = '45.3.3';
const String kMgAppSlug = 'meus_gastos';
const String kMgBundleId = 'com.gambit.meusgastos';
const String kMgPollId = 'premium_v1';

// MARK: - Startup

/// Called once from main() after Firebase: analytics hook + the session record behind the rule.
Future<void> startMgFeaturePoll() async {
  final service = FeaturePollService.instance;
  service.onEvent = (name, params) => AnalyticsService().logEvent(name, params);
  try {
    await service.startSession(appVersion: kMgAppVersion);
  } catch (_) {
    // The poll must never block app startup.
  }
}

// MARK: - Config

FeaturePollConfig mgPollConfig(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final pro = context.read<ProManeger>();
  return FeaturePollConfig(
    pollId: kMgPollId,
    appSlug: kMgAppSlug,
    bundleId: kMgBundleId,
    appVersion: kMgAppVersion,
    languageCode: Localizations.localeOf(context).languageCode,
    options: [
      FeaturePollOption('export_excel_pdf', l10n.featurePollOptionExportExcelPdf),
      FeaturePollOption('bill_reminder', l10n.featurePollOptionBillReminder),
      FeaturePollOption('sync', l10n.featurePollOptionSync),
    ],
    strings: FeaturePollStrings(
      title: l10n.featurePollTitle,
      subtitle: l10n.featurePollSubtitle,
      other: l10n.featurePollOther,
      close: l10n.featurePollClose,
      thanksTitle: l10n.featurePollThanksTitle,
      thanksBody: l10n.featurePollThanksBody,
    ),
    style: FeaturePollStyle(
      accent: AppColors.button,
      cardBackground: AppColors.card,
      textPrimary: AppColors.label,
      textSecondary: AppColors.labelSecondary,
      outline: AppColors.label.withValues(alpha: 0.18),
      cornerRadius: 20,
      shadowOpacity: 0,
    ),
    isPro: () => pro.isPro,
  );
}

FeatureSuggestionStrings mgSuggestionStrings(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return FeatureSuggestionStrings(
    title: l10n.suggestIdeaTitle,
    subtitle: l10n.suggestIdeaSubtitle,
    placeholder: l10n.suggestIdeaPlaceholder,
    send: l10n.suggestIdeaSend,
    cancel: l10n.suggestIdeaCancel,
    successTitle: l10n.featurePollThanksTitle,
    successBody: l10n.suggestIdeaSuccessBody,
    close: l10n.featurePollClose,
    error: l10n.suggestIdeaError,
  );
}

Future<bool> showMgSuggestion(BuildContext context, String source) => showFeatureSuggestionSheet(
      context,
      config: mgPollConfig(context),
      strings: mgSuggestionStrings(context),
      source: source,
      background: AppColors.modalBackground,
    );

// MARK: - Dashboards slot

/// The card's slot at the end of the Dashboards feed: empty unless the rule says show.
/// [isBlocked] = the tab is not the one on screen (tabs keep their state laid out).
class MgPollSlot extends StatelessWidget {
  const MgPollSlot({super.key, required this.isBlocked});

  final bool isBlocked;

  @override
  Widget build(BuildContext context) {
    final service = FeaturePollService.instance;
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final show = service.shouldShow(kMgPollId, isBlocked: isBlocked);
        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: show
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: FeaturePollCard(
                    config: mgPollConfig(context),
                    onOther: () async {
                      final sent = await showMgSuggestion(context, 'poll_other');
                      if (sent) service.closeAfterOther();
                    },
                  ),
                )
              : const SizedBox(width: double.infinity),
        );
      },
    );
  }
}

// MARK: - Settings row

/// "Sugerir uma ideia" card below the Settings options card (same row look).
class MgSuggestIdeaCard extends StatelessWidget {
  const MgSuggestIdeaCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.background1,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => showMgSuggestion(context, 'settings'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.button.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(CupertinoIcons.lightbulb_fill, color: AppColors.button, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.suggestIdeaRow,
                        style: const TextStyle(
                          color: AppColors.label,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.suggestIdeaSubtitle,
                        style: TextStyle(
                          color: AppColors.label.withValues(alpha: 0.6),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: AppColors.label.withValues(alpha: 0.3), size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
