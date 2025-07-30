import 'dart:ui';
import 'package:veconnect/core/data/sharepref/app_share_pref.dart';
import 'language.dart';

abstract class LocaleUtils {
  Locale getLocale();
  Future<void> saveLocale(Language language);
}

class LocaleUtilsImpl extends LocaleUtils {

  final AppSharePreference appSharePreference;

  LocaleUtilsImpl(this.appSharePreference);

  @override
  Locale getLocale() {
    final langCode = appSharePreference.getString(key: AppSharePrefKey.localeManager);
    // Check language code save in sharePreference
    final String languageCode;
    if (langCode == null) {
      languageCode = Language.english.getLanguageCode();
      appSharePreference.saveString(
        key: AppSharePrefKey.localeManager,
        value: Language.english.getLanguageCode(),
      );
    } else {
      languageCode = langCode;
    }
    final locale = Locale.fromSubtags(languageCode: languageCode);
    return locale;
  }

  @override
  Future<void> saveLocale(Language language)  async {
    await appSharePreference.saveString(key: AppSharePrefKey.localeManager, value: language.getLanguageCode());
  }

}