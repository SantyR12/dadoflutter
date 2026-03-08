import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const DadoApp());

class DadoApp extends StatelessWidget {
  const DadoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DadoPage(),
    );
  }
}

class DadoPage extends StatefulWidget {
  const DadoPage({super.key});

  @override
  State<DadoPage> createState() => _DadoPageState();
}

class _DadoPageState extends State<DadoPage> {
  int _valor = 1;
  final _random = Random();

  void _lanzar() {
    setState(() {
      _valor = _random.nextInt(6) + 1;
    });
  }
  
  static const _posiciones = {
    1: [[1, 1]],
    2: [[0, 2], [2, 0]],
    3: [[0, 2], [1, 1], [2, 0]],
    4: [[0, 0], [0, 2], [2, 0], [2, 2]],
    5: [[0, 0], [0, 2], [1, 1], [2, 0], [2, 2]],
    6: [[0, 0], [0, 2], [1, 0], [1, 2], [2, 0], [2, 2]],
  };

  Widget _buildDado() {
    final puntos = _posiciones[_valor]!;

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          itemCount: 9,
          itemBuilder: (context, index) {
            final fila = index ~/ 3;
            final col = index % 3;
            final tienePunto = puntos.any((p) => p[0] == fila && p[1] == col);
            return Center(
              child: tienePunto
                  ? Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                    )
                  : const SizedBox(),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dado')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildDado(),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _lanzar,
              child: const Text('Lanzar dado', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}