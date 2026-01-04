/// This file acts as the "Central Brain" for the app's fixed data.
/// It stores hardcoded strings, storage keys, and UI labels in one place.
/// This prevents typos in the code and makes it easy to rename the app or
/// change storage settings later without searching through multiple files.
class AppConstants {
  // --- App Branding ---
  static const String appName = 'Vyana';
  static const String tagline = 'India\'s own secure messaging app';

  // --- Storage Keys ---
  // These are the "labels" used by StorageService/SharedPreferences to save data.
  // Using constants here ensures the 'save' and 'load' functions always use the same key.
  static const String userKey = 'vyana_user_profile';
  static const String isLoggedInKey = 'is_logged_in';
  static const String settingsKey = 'vyana_app_preferences';
  static const String themeKey = 'is_dark_mode';

  // --- Chat UI Constants ---
  // These labels define the Tab names and categories used in the ChatListScreen.
  static const List<String> chatSections = ['Personal', 'Business', 'Groups'];

  // --- API Constants (Optional/Future) ---
  // If you connect to a server later, store the URL here.
  // static const String baseUrl = 'https://api.vyana.com/v1';
}
