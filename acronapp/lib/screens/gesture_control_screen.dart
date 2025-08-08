import 'package:flutter/material.dart';

class GestureControlScreen extends StatelessWidget {
  const GestureControlScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contrôle Gestuel'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Commandes Gestuelles Disponibles',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.swipe_up),
                    title: Text('Balayer vers le haut'),
                    subtitle: Text('Faire défiler vers le haut.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.swipe_down),
                    title: Text('Balayer vers le bas'),
                    subtitle: Text('Faire défiler vers le bas.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.swipe_left),
                    title: Text('Balayer vers la gauche'),
                    subtitle: Text('Revenir à l\'écran précédent.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.swipe_right),
                    title: Text('Balayer vers la droite'),
                    subtitle: Text('Avancer à l\'écran suivant.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.tap_and_play), // Remplacement de double_tap
                    title: Text('Double Tap'),
                    subtitle: Text('Activer/désactiver une fonctionnalité.'),
                  ),
                  ListTile(
                    leading: Icon(Icons.pinch), // Alternative pour le pincement
                    title: Text('Pincer pour zoomer'),
                    subtitle: Text('Agrandir ou réduire le contenu.'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}