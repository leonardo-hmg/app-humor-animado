import 'package:flutter/material.dart';

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MoodScreen(),
    );
  }
}

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  Color corAtual = Colors.grey;
  IconData iconeAtual = Icons.sentiment_neutral;
  String humor = '';
  String mensagem = 'Escolha um humor';

  double tamanho = 180;
  double borda = 20;
  double opacidade = 0;

  void selecionarHumor(String novoHumor) {
    setState(() {
      humor = novoHumor;
      opacidade = 1;

      switch (novoHumor) {
        case 'Feliz':
          corAtual = Colors.yellow;
          iconeAtual = Icons.sentiment_very_satisfied;
          mensagem = 'Hoje estou feliz!';
          tamanho = 250;
          borda = 60;
          break;

        case 'Triste':
          corAtual = Colors.blueGrey;
          iconeAtual = Icons.sentiment_very_dissatisfied;
          mensagem = 'Hoje estou um pouco triste.';
          tamanho = 180;
          borda = 30;
          break;

        case 'Animado':
          corAtual = Colors.orange;
          iconeAtual = Icons.flash_on;
          mensagem = 'Energia total!';
          tamanho = 280;
          borda = 10;
          break;

        case 'Calmo':
          corAtual = Colors.lightBlue;
          iconeAtual = Icons.cloud;
          mensagem = 'Momento de tranquilidade.';
          tamanho = 220;
          borda = 100;
          break;

        case 'Bravo':
          corAtual = Colors.red;
          iconeAtual = Icons.mood_bad;
          mensagem = 'Estou bravo agora.';
          tamanho = 260;
          borda = 5;
          break;

        case 'Surpreso':
          corAtual = Colors.purple;
          iconeAtual = Icons.sentiment_satisfied_alt;
          mensagem = 'Que surpresa incrível!';
          tamanho = 240;
          borda = 80;
          break;
      }
    });
  }

  Widget botaoHumor(String texto) {
    return ElevatedButton(
      onPressed: () => selecionarHumor(texto),
      child: Text(texto),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood App'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Text(
                  'Mood App',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Escolha o humor que representa seu momento.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 30),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  width: tamanho,
                  height: tamanho,
                  decoration: BoxDecoration(
                    color: corAtual,
                    borderRadius: BorderRadius.circular(borda),
                  ),
                  child: Center(
                    child: Icon(
                      iconeAtual,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    botaoHumor('Feliz'),
                    botaoHumor('Triste'),
                    botaoHumor('Animado'),
                    botaoHumor('Calmo'),
                    botaoHumor('Bravo'),
                    botaoHumor('Surpreso'),
                  ],
                ),

                const SizedBox(height: 30),

                AnimatedOpacity(
                  duration: const Duration(seconds: 1),
                  opacity: opacidade,
                  child: Column(
                    children: [
                      Text(
                        'Você escolheu: $humor',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        mensagem,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
