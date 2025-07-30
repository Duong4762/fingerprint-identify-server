part of 'app_share_pref.dart';

enum AppSharePrefKey {
  tokenUser(key: 'token_user'),
  isLogged(key: 'is_logged'),
  localeManager(key: 'locale_manager'),
  showOnboarding(key: 'show_onboarding'),
  hasCompletedOnboarding(key: 'has_completed_onboarding');
  final String key;

  const AppSharePrefKey({required this.key});
}
