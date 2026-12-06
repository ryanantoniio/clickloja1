import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:clickloja1/main.dart';

void main() {
  testWidgets('App abre na SplashPage', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ClickLojaApp());

    expect(find.text('ClickLoja'), findsWidgets);

    // Deixa o timer da splash terminar para o teste não ficar pendente.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
  });
}
