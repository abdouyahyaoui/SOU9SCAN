import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ValueNotifier<Locale> {
  LocaleController._(this._prefs, Locale locale) : super(locale);

  static const _key = 'app_language';
  static const codes = ['ar', 'fr', 'en'];
  final SharedPreferences _prefs;

  static Future<LocaleController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    return LocaleController._(
      prefs,
      Locale(codes.contains(saved) ? saved! : 'ar'),
    );
  }

  Future<void> change(String code) async {
    if (!codes.contains(code)) return;
    value = Locale(code);
    await _prefs.setString(_key, code);
  }
}
