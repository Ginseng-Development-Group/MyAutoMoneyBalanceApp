import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_auto_money_balance_app/app/app.dart';

void main() {
  testWidgets('shows the initial finance dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MyAutoMoneyBalanceApp(),
      ),
    );

    expect(find.text('Auto Money'), findsOneWidget);
    expect(find.text('Proximo pago'), findsOneWidget);
    expect(find.text('Tarjetas'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Bandeja de revision'),
      400,
    );
    expect(find.text('Bandeja de revision'), findsOneWidget);
  });
}
