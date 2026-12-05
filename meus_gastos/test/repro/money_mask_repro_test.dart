// Repro of Crashlytics 627d6069 (Mac 45.4.0, 193 events / 15 users):
//   RangeError: Invalid value: Not in inclusive range 0..1: -1
//   List.insert <- MoneyMaskedTextController.numberValue
//   <- new MoneyMaskedTextController.<fn> <- ChangeNotifier.notifyListeners
//   <- EditableTextState.updateEditingValue (TextInput)
// On the Mac the user selects the whole amount (Cmd+A) and types one digit,
// or cuts it: the field holds fewer digits than `precision` (2).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meus_gastos/designSystem/Components/SafeMoneyMaskedTextController.dart';

/// Same configuration as the amount field of AddTransaction/HeaderCard.dart
/// (the call sites now build SafeMoneyMaskedTextController).
SafeMoneyMaskedTextController buildAmountController() =>
    SafeMoneyMaskedTextController(
      leftSymbol: 'R\$ ',
      decimalSeparator: ',',
      initialValue: 0.0,
    );

Future<SafeMoneyMaskedTextController> _pumpField(WidgetTester tester) async {
  final controller = buildAmountController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(body: TextField(controller: controller)),
  ));
  await tester.showKeyboard(find.byType(TextField));
  return controller;
}

void main() {
  testWidgets('627d6069: select all + type one digit -> no RangeError',
      (tester) async {
    final controller = await _pumpField(tester);

    // enterText replaces the whole value through TextInput, like Cmd+A + "5".
    await tester.enterText(find.byType(TextField), '5');
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(controller.numberValue, closeTo(0.05, 1e-9));
  });

  testWidgets('627d6069: cut the whole amount (empty field) -> no RangeError',
      (tester) async {
    final controller = await _pumpField(tester);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(controller.numberValue, 0.0);
  });
}
