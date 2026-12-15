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
      home: const PrimeiraTela(),
    );
  }
}

// ==================== PRIMEIRA TELA ====================
class PrimeiraTela extends StatefulWidget {
  const PrimeiraTela({super.key});

  @override
  State<PrimeiraTela> createState() => _PrimeiraTelaState();
}

class _PrimeiraTelaState extends State<PrimeiraTela> {
  int _contador = 0;
  Color _corDeFundo = Colors.white;

  // 1. Instanciando o controlador do campo de texto
  final TextEditingController _nomeController = TextEditingController();

  final List<Color> _cores = [
    Colors.white,
    Colors.lightBlue.shade50,
    Colors.amber.shade50,
    Colors.green.shade50,
    Colors.purple.shade50,
    Colors.orange.shade50,
    Colors.pink.shade50,
  ];

  void _incrementarContador() {
    setState(() {
      _contador++;
      _corDeFundo = _cores[_contador % _cores.length];
    });
  }

  void _zerarContador() {
    setState(() {
      _contador = 0;
      _corDeFundo = Colors.white;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose(); // Boa prática: libera memória ao fechar a tela
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _corDeFundo,
      appBar: AppBar(
        title: const Text('Primeira Tela'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.palette,
                size: 60,
                color: Colors.blueAccent,
              ),
              const SizedBox(height: 10),
              const Text(
                'Contador atual:',
                style: TextStyle(fontSize: 18),
              ),
              Text(
                '$_contador',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 15),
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
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 2. O Widget TextField estilizado
              TextField(
                controller: _nomeController,
                decoration: InputDecoration(
                  labelText: 'Digite seu nome',
                  hintText: 'Ex: Rodrigo',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              // 3. Enviando o texto digitado e o contador para a Segunda Tela
              ElevatedButton.icon(
                onPressed: () {
                  String nome = _nomeController.text.trim();
                  if (nome.isEmpty) {
                    nome = 'Dev'; // Nome padrão caso o usuário não digite nada
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SegundaTela(
                        nomeUsuario: nome,
                        valorContador: _contador,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.send),
                label: const Text('Enviar Dados para Segunda Tela'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== SEGUNDA TELA ====================
class SegundaTela extends StatelessWidget {
  final String nomeUsuario;
  final int valorContador;

  const SegundaTela({
    super.key,
    required this.nomeUsuario,
    required this.valorContador,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Tela'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.badge,
              size: 80,
              color: Colors.green,
            ),
            const SizedBox(height: 20),

            // Exibindo a saudação com o nome digitado
            Text(
              'Olá, $nomeUsuario! 👋',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Seu contador atual é:',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: Text(
                '$valorContador',
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Voltar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade800,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}