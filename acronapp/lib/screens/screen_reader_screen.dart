import 'package:flutter/material.dart';

class ScreenReaderScreen extends StatelessWidget {
  const ScreenReaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lecteur d\'Écran'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mode Lecteur d\'Écran',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cette fonctionnalité permet de lire à haute voix les éléments affichés à l\'écran. Elle est utile pour les utilisateurs malvoyants ou aveugles.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Instructions :',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              '- Touchez un élément pour l\'entendre.\n'
                  '- Balayez vers la droite ou la gauche pour passer d\'un élément à un autre.\n'
                  '- Appuyez deux fois rapidement pour activer un élément.',
              style: TextStyle(fontSize: 16),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Lecture activée.'),
                    ),
                  );
                },
                icon: const Icon(Icons.volume_up),
                label: const Text('Activer la lecture d\'écran'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}