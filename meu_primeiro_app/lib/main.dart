import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TelaInterativa(),
    );
  }
}

class TelaInterativa extends StatefulWidget {
  const TelaInterativa({super.key});

  @override
  State<TelaInterativa> createState() => _TelaInterativaState();
}

class _TelaInterativaState extends State<TelaInterativa> {
  int _contador = 0;
  Color _corDeFundo = Colors.white;

  // Lista de cores de fundo suaves para alternar a cada clique
  final List<Color> _cores = [
    Colors.white,
    Colors.lightBlue.shade50,
    Colors.amber.shade50,
    Colors.green.shade50,
    Colors.purple.shade50,
    Colors.orange.shade50,
    Colors.pink.shade50,
  ];

  // Incrementa o contador e altera a cor de fundo
  void _incrementarContador() {
    setState(() {
      _contador++;
      _corDeFundo = _cores[_contador % _cores.length];
    });
  }

  // Reseta o contador e volta a cor de fundo original
  void _zerarContador() {
    setState(() {
      _contador = 0;
      _corDeFundo = Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _corDeFundo, // Cor de fundo dinâmica
      appBar: AppBar(
        title: const Text('Meu App Interativo'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.palette,
              size: 80,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 20),
            const Text(
              'Você clicou no botão:',
              style: TextStyle(fontSize: 20),
            ),
            Text(
              '$_contador vezes',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 30),

            // Fileira (Row) com os dois botões lado a lado
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _incrementarContador,
                  icon: const Icon(Icons.add),
                  label: const Text('Somar (+1)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(width: 15),
                ElevatedButton.icon(
                  onPressed: _zerarContador,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Zerar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}