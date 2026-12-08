import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sou9scan/main.dart';
import 'package:sou9scan/services/locale_controller.dart';

void main() {
  testWidgets('language switches direction and is saved', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final locale = await LocaleController.load();
    await tester.pumpWidget(Sou9ScanApp(locale: locale));
    await tester.pumpAndSettle();

    TextDirection direction() =>
        Directionality.of(tester.element(find.byType(NavigationBar)));
    expect(direction(), TextDirection.rtl);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(direction(), TextDirection.ltr);
    expect((await LocaleController.load()).value.languageCode, 'en');
  });
}
