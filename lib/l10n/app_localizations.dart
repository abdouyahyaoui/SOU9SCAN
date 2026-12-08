import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @welcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسوّق بذكاء.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اعرف منتجاتك قبل شرائها.'**
  String get welcomeSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتج أو علامة تجارية...'**
  String get searchHint;

  /// No description provided for @categoriesTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح الفئات'**
  String get categoriesTitle;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'جميع الفئات'**
  String get allCategories;

  /// No description provided for @featuredProducts.
  ///
  /// In ar, this message translates to:
  /// **'منتجات مميزة'**
  String get featuredProducts;

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @scannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعرّف على منتجك في ثوانٍ.'**
  String get scannerTitle;

  /// No description provided for @scannerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'امسح الباركود لعرض معلومات المنتج.'**
  String get scannerSubtitle;

  /// No description provided for @startScan.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المسح'**
  String get startScan;

  /// No description provided for @electronics.
  ///
  /// In ar, this message translates to:
  /// **'إلكترونيات'**
  String get electronics;

  /// No description provided for @groceries.
  ///
  /// In ar, this message translates to:
  /// **'مواد غذائية'**
  String get groceries;

  /// No description provided for @beauty.
  ///
  /// In ar, this message translates to:
  /// **'العناية والجمال'**
  String get beauty;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'المنزل'**
  String get home;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً: اكتشف المنتجات'**
  String get comingSoon;

  /// No description provided for @productsDescription.
  ///
  /// In ar, this message translates to:
  /// **'ستُعرض المنتجات وأسعار المتاجر هنا.'**
  String get productsDescription;

  /// No description provided for @homeNav.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get homeNav;

  /// No description provided for @discoverNav.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف'**
  String get discoverNav;

  /// No description provided for @scanNav.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get scanNav;

  /// No description provided for @favoritesNav.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favoritesNav;

  /// No description provided for @profileNav.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get profileNav;

  /// No description provided for @cameraComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'سيتم تفعيل الكاميرا في المرحلة القادمة.'**
  String get cameraComingSoon;

  /// No description provided for @settingsNav.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsNav;

  /// No description provided for @languageTitle.
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر اللغة التي تفضلها'**
  String get languageSubtitle;

  /// No description provided for @tagline.
  ///
  /// In ar, this message translates to:
  /// **'تسوّق ذكي'**
  String get tagline;

  /// No description provided for @smartScanner.
  ///
  /// In ar, this message translates to:
  /// **'الماسح الذكي'**
  String get smartScanner;

  /// No description provided for @notAvailableYet.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة غير متوفرة بعد.'**
  String get notAvailableYet;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
