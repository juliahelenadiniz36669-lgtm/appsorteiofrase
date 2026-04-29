import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      // tira a tag de debug da aplicação no browser
      debugShowCheckedModeBanner: false,
      // identidade visual do nosso app
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 99, 167, 255),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 99, 167, 255)),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color.fromARGB(255, 99, 167, 255),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // Lista de frases motivacionais fixa (não aparece na tela inicial)
  final List<String> _frases = [
    "Não podemos resolver problemas com o tipo de pensamento que utilizámos quando os criámos.",
    "Aprende como se fosses viver para sempre, vive como se fosses morrer amanhã.",
    "Afasta-te das pessoas que tentam menosprezar as tuas ambições. Grandes mentes dar-te-ão a sensação de que também podes tornar-te grande.",
    "Quando dás alegria a outras pessoas, recebes mais alegria em troca.",
    "Quando mudas os teus pensamentos, lembra-te também de mudar o teu mundo.",
    "É apenas quando arriscamos que as nossas vidas melhoram.",
    "O pessimista vê dificuldade em cada oportunidade. O otimista vê oportunidade em cada dificuldade.",
    "Não deixes que o ontem ocupe demasiado do teu hoje.",
    "Aprendes mais com a falha do que com o sucesso. Não deixes que isso te pare.",
    "O sucesso é o resultado direto da auto-satisfação em saber que fizeste o esforço para te tornares o melhor."
  ];

  final Random _random = Random();

  // Cores do modelo original
  static const Color _azul = Color.fromARGB(255, 99, 167, 255);
  static const Color _azulClaro = Color.fromARGB(255, 205, 226, 255);
  static const Color _azulMedio = Color.fromARGB(255, 184, 233, 255);
  static const Color _cinza = Color(0xFF888888);

  // Função para sortear e exibir no Dialog
  void _sortear() {
    final int indice = _random.nextInt(_frases.length);
    final String sorteado = _frases[indice];
    _mostrarResultado(sorteado);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _azulClaro,
      appBar: AppBar(
        title: const Text('✨ Frases Motivacionais'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Imagem Decorativa
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  'https://hoteisquintadosol.com/wp-content/uploads/2021/04/praias-mais-bonitas-litoral-baiano.jpg',
                  height: 320,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: _azulMedio,
                    child: const Center(child: Text('✨', style: TextStyle(fontSize: 64))),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              
              const Text(
                "Precisa de uma dose de inspiração?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _azul,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30),

              // Botão Principal (Único elemento de interação agora)
              ElevatedButton.icon(
                onPressed: _sortear,
                icon: const Icon(Icons.auto_awesome, size: 24),
                label: const Text(
                  'GERAR MINHA FRASE',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _azul,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  elevation: 6,
                  shadowColor: _azul.withOpacity(0.4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  void _mostrarResultado(String resultado) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: _azulMedio,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('💡', style: TextStyle(fontSize: 40)),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Sua inspiração de hoje:',
                style: TextStyle(fontSize: 14, color: _cinza),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '"$resultado"',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: _azul,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Future.delayed(const Duration(milliseconds: 200), _sortear);
              },
              child: const Text('Sortear outra', style: TextStyle(color: _cinza)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: ElevatedButton.styleFrom(
                backgroundColor: _azul,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Amém!'),
            ),
          ],
        );
      },
    );
  }
}