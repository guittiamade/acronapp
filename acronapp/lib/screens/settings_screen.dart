import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/accessible_appbar.dart';
import 'package:provider/provider.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: const AccessibleAppBar(title: 'Paramètres'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Activer Contrôle Vocal'),
              value: settings.voiceControlEnabled,
              onChanged: (val) => settings.toggleVoiceControl(),
            ),
            SwitchListTile(
              title: const Text('Activer Contrôle Gestuel'),
              value: settings.gestureControlEnabled,
              onChanged: (val) => settings.toggleGestureControl(),
            ),
            SwitchListTile(
              title: const Text('Activer Lecture d\'Écran'),
              value: settings.screenReaderEnabled,
              onChanged: (val) => settings.toggleScreenReader(),
            ),
          ],
        ),
      ),
    );
  }
}
