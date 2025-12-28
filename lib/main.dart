import 'package:flutter/material.dart';
import 'display_contador.dart';
import 'contador_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Projeto Widgets',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ContadorPageStatic(),
    );
  }
}

class ContadorPageStatic extends StatefulWidget {
  const ContadorPageStatic({super.key});

  @override
  State<ContadorPageStatic> createState() => _ContadorPageStaticState();
}

class _ContadorPageStaticState extends State<ContadorPageStatic> {
  final _controller = ContadorController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador (Stateful)')),
      body: Center(child: DisplayContador(valor: _controller.valor)),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _controller.incrementar(); // altera o estado
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
