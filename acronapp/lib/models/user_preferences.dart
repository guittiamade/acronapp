import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String _voiceControlKey = 'voice_control_enabled';
  static const String _gestureControlKey = 'gesture_control_enabled';
  static const String _subtitlesEnabledKey = 'subtitles_enabled';
  static const String _screenReaderEnabledKey = 'screen_reader_enabled';

  /// Active ou désactive le contrôle vocal
  static Future<void> setVoiceControlEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceControlKey, value);
  }

  static Future<bool> isVoiceControlEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_voiceControlKey) ?? false;
  }

  /// Active ou désactive le contrôle gestuel
  static Future<void> setGestureControlEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_gestureControlKey, value);
  }

  static Future<bool> isGestureControlEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_gestureControlKey) ?? false;
  }

  /// Active ou désactive les sous-titres
  static Future<void> setSubtitlesEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_subtitlesEnabledKey, value);
  }

  static Future<bool> areSubtitlesEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_subtitlesEnabledKey) ?? false;
  }

  /// Active ou désactive le lecteur d'écran
  static Future<void> setScreenReaderEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_screenReaderEnabledKey, value);
  }

  static Future<bool> isScreenReaderEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_screenReaderEnabledKey) ?? false;
  }
}
