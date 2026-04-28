import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  int _score = 0;
  bool _isPlaying = false;
  double _top = 100;
  double _left = 100;
  Timer? _timer;

  void _startGame() {
    setState(() {
      _score = 0;
      _isPlaying = true;
    });
    _moveButton();
  }

  void _moveButton() {
    if (!_isPlaying) return;

    // Mengacak posisi tombol di dalam layar
    final random = Random();
    setState(() {
      _top = random.nextDouble() * 400 + 50;
      _left = random.nextDouble() * 250 + 20;
    });

    _timer?.cancel();
    _timer = Timer(
      Duration(milliseconds: 1000),
      _moveButton,
    ); // Tombol pindah tiap 1 detik
  }

  void _hitButton() {
    if (_isPlaying) {
      setState(() {
        _score++;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Safety Reflex Game"),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Skor: $_score",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                if (!_isPlaying)
                  ElevatedButton(
                    onPressed: _startGame,
                    child: Text("Mulai Latihan Refleks"),
                  ),
              ],
            ),
          ),
          if (_isPlaying)
            Positioned(
              top: _top,
              left: _left,
              child: GestureDetector(
                onTap: _hitButton,
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.touch_app, color: Colors.white, size: 30),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
