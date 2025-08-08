import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/voice_control_screen.dart';
import 'screens/gesture_control_screen.dart';
import 'screens/screen_reader_screen.dart';
import 'screens/settings_screen.dart';

final Map<String, WidgetBuilder> routes = {
  '/': (context) => const SplashScreen(),
  '/home': (context) => const HomeScreen(),
  '/voice_control': (context) => const VoiceControlScreen(),
  '/gesture_control': (context) => const GestureControlScreen(),
  '/screen_reader': (context) => const ScreenReaderScreen(),
  '/settings': (context) => const SettingsScreen(),
};