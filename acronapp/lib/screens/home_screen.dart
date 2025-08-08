import 'package:flutter/material.dart';
import '../widgets/accessible_appbar.dart';
import '../widgets/large_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AccessibleAppBar(title: 'Accueil'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Bienvenue dans Acron, votre assistant d’accessibilité.',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            LargeButton(
              icon: Icons.mic,
              label: 'Contrôle Vocal',
              onPressed: () => Navigator.pushNamed(context, '/voice_control'),
            ),

            LargeButton(
              icon: Icons.touch_app,
              label: 'Contrôle Gestuel',
              onPressed: () => Navigator.pushNamed(context, '/gesture_control'),
            ),

            LargeButton(
              icon: Icons.screen_share,
              label: 'Lecture d\'Écran',
              onPressed: () => Navigator.pushNamed(context, '/screen_reader'),
            ),

            LargeButton(
              icon: Icons.settings,
              label: 'Paramètres',
              onPressed: () => Navigator.pushNamed(context, '/settings'),
            ),
          ],
        ),
      ),
    );
  }
}
