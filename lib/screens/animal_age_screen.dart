import 'package:flutter/material.dart';

class AnimalAgeScreen extends StatefulWidget {
  const AnimalAgeScreen({super.key});

  @override
  State<AnimalAgeScreen> createState() => _AnimalAgeScreenState();
}

class _AnimalAgeScreenState extends State<AnimalAgeScreen> {
  final _ageController = TextEditingController();
  String? _resultado;

  void _calcular() {
    final idade = int.tryParse(_ageController.text);
    if (idade == null || idade < 0) {
      setState(() {
        _resultado = 'Por favor, insira uma idade válida.';
      });
      return;
    }

    // Exemplo simples: idade animal * 7 (para cachorro)
    final idadeHumana = idade * 7;

    setState(() {
      _resultado = 'Idade equivalente humana: $idadeHumana anos';
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Idade')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _ageController,
              decoration: const InputDecoration(
                labelText: 'Idade do animal (anos)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _calcular, child: const Text('Calcular')),
            const SizedBox(height: 20),
            if (_resultado != null)
              Text(
                _resultado!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              )
          ],
        ),
      ),
    );
  }
}
