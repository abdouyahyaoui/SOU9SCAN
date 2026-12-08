import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../services/locale_controller.dart';
import '../../widgets/empty_state.dart';
import '../home/home_screen.dart';
import '../settings/settings_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.locale});

  final LocaleController locale;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _open(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final code = widget.locale.value.languageCode;
    final items = [
      (Icons.home_rounded, t.homeNav),
      (Icons.search_rounded, t.discoverNav),
      (Icons.qr_code_scanner_rounded, t.scanNav),
      (Icons.favorite_border_rounded, t.favoritesNav),
      (Icons.settings_outlined, t.settingsNav),
    ];
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            currentLanguage: code,
            onLanguageChanged: widget.locale.change,
            onOpenTab: _open,
          ),
          for (final i in [1, 2, 3])
            EmptyState(icon: items[i].$1, message: t.notAvailableYet),
          SettingsScreen(
            currentLanguage: code,
            onLanguageChanged: widget.locale.change,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _open,
        destinations: [
          for (final item in items)
            NavigationDestination(icon: Icon(item.$1), label: item.$2),
        ],
      ),
    );
  }
}
