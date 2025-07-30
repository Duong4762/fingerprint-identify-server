import 'package:flutter/material.dart';
import 'package:veconnect/core/provider/providers.dart';
import 'package:veconnect/generated/l10n.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'language.dart';

part 'locale_provider.g.dart';

/// Class provide Language for app
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {

  @override
  Locale build() {
    final localeUtils = ref.read(localeUtilProvider);
    final locale = localeUtils.getLocale();
    return locale;
  }

  void saveLanguage({required Language language}) async {
    final localeUtils = ref.read(localeUtilProvider);
    final locale = Locale.fromSubtags(languageCode: language.getLanguageCode());
    await localeUtils.saveLocale(language);
    state = locale;
    S.load(locale);
  }
}
