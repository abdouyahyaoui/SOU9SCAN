import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'features/shell/app_shell.dart';
import 'l10n/app_localizations.dart';
import 'services/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(Sou9ScanApp(locale: await LocaleController.load()));
}

class Sou9ScanApp extends StatelessWidget {
  const Sou9ScanApp({super.key, required this.locale});

  final LocaleController locale;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: locale,
      builder: (context, value, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SOU9SCAN',
        theme: appTheme,
        locale: value,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: AppShell(locale: locale),
      ),
    );
  }
}
