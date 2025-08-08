import 'package:flutter/material.dart';

class VoiceControlScreen extends StatefulWidget {
  const VoiceControlScreen({Key? key}) : super(key: key);

  @override
  State<VoiceControlScreen> createState() => _VoiceControlScreenState();
}

class _VoiceControlScreenState extends State<VoiceControlScreen> {
  bool _isListening = false;
  String _lastCommand = '';

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
      if (!_isListening) {
        _lastCommand = 'Commande arrêtée';
      } else {
        _lastCommand = 'Écoute en cours...';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contrôle Vocal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Statut : $_lastCommand',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
              label: Text(_isListening ? 'Arrêter' : 'Écouter'),
              onPressed: _toggleListening,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(60),
                textStyle: const TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}