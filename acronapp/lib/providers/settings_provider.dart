import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  bool _voiceControlEnabled = true;
  bool _gestureControlEnabled = true;
  bool _screenReaderEnabled = false;

  bool get voiceControlEnabled => _voiceControlEnabled;
  bool get gestureControlEnabled => _gestureControlEnabled;
  bool get screenReaderEnabled => _screenReaderEnabled;

  void toggleVoiceControl() {
    _voiceControlEnabled = !_voiceControlEnabled;
    notifyListeners();
  }

  void toggleGestureControl() {
    _gestureControlEnabled = !_gestureControlEnabled;
    notifyListeners();
  }

  void toggleScreenReader() {
    _screenReaderEnabled = !_screenReaderEnabled;
    notifyListeners();
  }
}
