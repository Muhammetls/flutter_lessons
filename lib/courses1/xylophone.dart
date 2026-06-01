import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key});

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  final AudioPlayer _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> playSound(int noteNumber) async {
    await _player.stop();
    await _player.play(AssetSource('sounds/note$noteNumber.wav'));
  }

  Expanded buildKey(Color color, int noteNumber) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(1),
          ),
        ),
        onPressed: () {
          playSound(noteNumber);
        },
        child: const SizedBox(width: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            buildKey(Colors.red, 1),
            buildKey(Colors.amber, 2),
            buildKey(Colors.green, 3),
            buildKey(Colors.blueAccent, 4),
            buildKey(Colors.purple, 5),
            buildKey(Colors.pink, 6),
            buildKey(Colors.orange, 7),
          ],
        ),
      ),
    );
  }
}