// Repro of Crashlytics 3fd136ef (Mac 45.4.0):
//   Unsupported operation: Infinity or NaN toInt
//   MonthInsightsViewModel.buildGroupedPhrases <- MonthInsightsScreenState.build
// The "highest increase" ratio divides by last month's total of the category;
// a category whose total last month was 0 (zero-amount entry, or an expense
// netted out by a refund) gives x / 0 = Infinity, and .round() throws.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meus_gastos/controllers/CategoryCreater/CetegoryViewModel.dart';
import 'package:meus_gastos/controllers/Dashboards/ViewComponents/monthInsights/MonthInsightsViewModel.dart';
import 'package:meus_gastos/controllers/RecurrentExpense/FixedExpensesViewModel.dart';
import 'package:meus_gastos/controllers/Transactions/TransactionsViewModel.dart';
import 'package:meus_gastos/l10n/app_localizations.dart';

class _FakeTransactionsViewModel extends Fake implements TransactionsViewModel {
  @override
  void addListener(VoidCallback listener) {}
}

class _FakeCategoryViewModel extends Fake implements CategoryViewModel {}

class _FakeFixedExpensesViewModel extends Fake
    implements FixedExpensesViewModel {}

MonthInsightsViewModel _viewModel() => MonthInsightsViewModel(
      transactionsViewModel: _FakeTransactionsViewModel(),
      categoryViewModel: _FakeCategoryViewModel(),
      fixedExpensesViewModel: _FakeFixedExpensesViewModel(),
    );

Future<BuildContext> _localizedContext(WidgetTester tester) async {
  late BuildContext captured;
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(builder: (context) {
      captured = context;
      return const SizedBox();
    }),
  ));
  return captured;
}

void main() {
  testWidgets('baseline: empty month builds the phrases', (tester) async {
    final context = await _localizedContext(tester);
    expect(
        _viewModel().buildGroupedPhrases(context, DateTime.now()), isNotEmpty);
  });

  testWidgets(
      '3fd136ef: category with a zero total last month -> no '
      '"Infinity or NaN toInt"', (tester) async {
    final context = await _localizedContext(tester);
    final vm = _viewModel()
      ..monthExpenses = 50
      ..highestIncrease = {'food': 50.0}
      ..listOfExpensesByCategoryOfCurrentMonth = {'food': 50.0}
      ..listOfExpenseByCategoryOfPreviousMonth = {'food': 0.0};

    final phrases = vm.buildGroupedPhrases(context, DateTime.now());

    expect(phrases, hasLength(3));
  });
}
