import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<int> onOpenTab;
  final String currentLanguage;

  const HomeScreen({
    super.key,
    required this.onLanguageChanged,
    required this.currentLanguage,
    required this.onOpenTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AppLocalizations get t => AppLocalizations.of(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 30),
              _welcome(),
              const SizedBox(height: 22),
              _searchBar(),
              const SizedBox(height: 24),
              _scannerCard(),
              const SizedBox(height: 30),
              Text(
                t.categoriesTitle,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _categories(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.green.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.qr_code_scanner_rounded,
            color: AppColors.green,
            size: 27,
          ),
        ),
        const SizedBox(width: 11),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SOU9SCAN',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.3,
              ),
            ),
            Text(
              t.tagline,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 9,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        const Spacer(),

        PopupMenuButton<String>(
          tooltip: t.languageTitle,
          icon: const Icon(
            Icons.language_rounded,
            color: AppColors.green,
            size: 25,
          ),
          color: AppColors.surface,
          onSelected: widget.onLanguageChanged,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'ar',
              child: Text('العربية 🇲🇦'),
            ),
            const PopupMenuItem(
              value: 'fr',
              child: Text('Français 🇫🇷'),
            ),
            const PopupMenuItem(
              value: 'en',
              child: Text('English 🇬🇧'),
            ),
          ],
        ),

      ],
    );
  }

  Widget _welcome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.welcomeTitle,
          style: const TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          t.welcomeSubtitle,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return GestureDetector(
      onTap: () => widget.onOpenTab(1),
      child: Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: AppColors.muted,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              t.searchHint,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _scannerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF174D46),
            Color(0xFF12332F),
            Color(0xFF17263A),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.green.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: AppColors.green,
                size: 19,
              ),
              const SizedBox(width: 8),
              Text(
                t.smartScanner,
                style: const TextStyle(
                  color: AppColors.green,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            t.scannerTitle,
            style: const TextStyle(
              fontSize: 23,
              height: 1.5,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            t.scannerSubtitle,
            style: const TextStyle(
              color: Color(0xFFB7D7D0),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 23),
          SizedBox(
            height: 49,
            child: ElevatedButton.icon(
              onPressed: () => widget.onOpenTab(2),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.green,
                foregroundColor: AppColors.background,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
              ),
              icon: const Icon(
                Icons.qr_code_scanner_rounded,
              ),
              label: Text(
                t.startScan,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categories() {
    final categories = [
      (t.electronics, Icons.devices_rounded),
      (t.groceries, Icons.shopping_basket_rounded),
      (t.beauty, Icons.spa_rounded),
      (t.home, Icons.chair_rounded),
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Container(
            width: 85,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  categories[index].$2,
                  color: AppColors.green,
                  size: 25,
                ),
                const SizedBox(height: 9),
                Text(
                  categories[index].$1,
                  style: const TextStyle(fontSize: 10),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
