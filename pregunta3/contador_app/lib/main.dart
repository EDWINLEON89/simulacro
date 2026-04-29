import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador App',
      home: ContadorPage(),
    );
  }
}

// Pantalla principal con estado
class ContadorPage extends StatefulWidget {
  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int _contador = 0; // estado inicial

  // Incrementa el contador
  void _incrementar() {
    setState(() {
      _contador++;
    });
  }

  // Decrementa pero nunca baja de 0
  void _decrementar() {
    setState(() {
      if (_contador > 0) {
        _contador--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Número grande centrado
            Text(
              '$_contador',
              style: const TextStyle(fontSize: 85),
            ),
            const SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botón menos
                ElevatedButton(
                  onPressed: _decrementar,
                  child: const Text('−', style: TextStyle(fontSize: 35)),
                ),
                const SizedBox(width: 25),
                // Botón más
                ElevatedButton(
                  onPressed: _incrementar,
                  child: const Text('+', style: TextStyle(fontSize: 35)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}