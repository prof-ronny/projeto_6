import 'package:flutter/material.dart';

class DisplayContador extends StatelessWidget {
  final int valor;

  const DisplayContador({super.key, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Valor atual:', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 8),
        Text(
          '$valor',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
