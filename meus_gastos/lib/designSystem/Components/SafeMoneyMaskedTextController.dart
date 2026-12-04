import 'package:flutter_masked_text2/flutter_masked_text2.dart';

// MARK: - SafeMoneyMaskedTextController

/// Drop-in replacement for [MoneyMaskedTextController] with the same mask and
/// formatting, minus the crash in its `numberValue`.
///
/// The package getter does `digits.insert(digits.length - precision, '.')`,
/// which throws a RangeError whenever the field holds fewer digits than
/// [precision] — e.g. on macOS, Cmd+A then typing one digit (or cutting the
/// whole value) leaves "5" or "" in the field before the mask re-applies.
/// Crashlytics 627d6069: 193 events / 15 users on the Mac build 45.4.0.
///
/// The constructor listener and every caller go through the overridden getter
/// (dynamic dispatch), so the mask keeps re-formatting exactly as before.
class SafeMoneyMaskedTextController extends MoneyMaskedTextController {
  SafeMoneyMaskedTextController({
    super.initialValue,
    super.decimalSeparator,
    super.thousandSeparator,
    super.rightSymbol,
    super.leftSymbol,
    super.precision,
  });

  static final RegExp _nonDigits = RegExp(r'[^\d]');

  // MARK: - Value

  @override
  double get numberValue {
    final digits = text.replaceAll(_nonDigits, '');
    if (digits.isEmpty) return 0.0;
    if (precision <= 0) return double.tryParse(digits) ?? 0.0;

    // Left-pad so there is always at least one integer digit before the
    // decimal point: "5" -> "0.05", "" -> 0.0.
    final padded = digits.padLeft(precision + 1, '0');
    final split = padded.length - precision;
    final normalized =
        '${padded.substring(0, split)}.${padded.substring(split)}';
    return double.tryParse(normalized) ?? 0.0;
  }
}
