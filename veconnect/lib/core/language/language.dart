

enum Language {
  english, vietnamese
}


extension LangEx on Language {
  String getLanguageCode() {
    switch (this) {
      case Language.english:
        return 'en';
      case Language.vietnamese:
        return 'vi';
    }
  }
}
Language getLanguageFromCode(String code) {
  switch (code) {
    case 'vi':
      return Language.vietnamese;
    case 'en':
    default:
      return Language.english;
  }
}
String getLanguageDisplay(Language lang) {
  switch (lang) {
    case Language.english:
      return 'English';
    case Language.vietnamese:
      return 'Tiếng Việt';
  }
}
