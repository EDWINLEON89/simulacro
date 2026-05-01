import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MiContador(),
  ));
}

class MiContador extends StatefulWidget {
  @override
  State<MiContador> createState() => _MiContadorState();
}

class _MiContadorState extends State<MiContador> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Contador'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style: TextStyle(fontSize: 80),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (contador > 0) contador = contador - 1;
                    });
                  },
                  child: Text('−', style: TextStyle(fontSize: 24)),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      contador = contador + 1;
                    });
                  },
                  child: Text('+1', style: TextStyle(fontSize: 24)),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      contador = contador + 5;
                    });
                  },
                  child: Text('+5', style: TextStyle(fontSize: 24)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
