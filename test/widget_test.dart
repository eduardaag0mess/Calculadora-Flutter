import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora_app/main.dart';

void main() {
  testWidgets('Teste da calculadora', (WidgetTester tester) async {
    // Constrói a aplicação
    await tester.pumpWidget(Calculadora());

    // Verifica se o botão "2" existe
    expect(find.text('2'), findsOneWidget);

    // Digita 2
    await tester.tap(find.text('2'));
    await tester.pump();

    // Pressiona +
    await tester.tap(find.text('+'));
    await tester.pump();

    // Digita 3
    await tester.tap(find.text('3'));
    await tester.pump();

    // Pressiona =
    await tester.tap(find.text('='));
    await tester.pump();

    // Verifica se o resultado é 5.0
    expect(find.text('5.0'), findsOneWidget);
  });
}