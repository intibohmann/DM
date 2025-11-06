import 'package:flutter/material.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final _yearController = TextEditingController();
  String? _resultado;

  void _calcular() {
    final ano = int.tryParse(_yearController.text);
    if (ano == null || ano < 0) {
      setState(() {
        _resultado = 'Por favor, insira o ano em que seu animal nasceu';
      });
      return;
    }

    // Exemplo: calcular quantos anos se passaram desde o ano informado
    final anoAtual = DateTime.now().year;
    final diff = anoAtual - ano;

    setState(() {
      _resultado = 'ele tem $diff anos, nascido em $ano.';
    });
  }

  @override
  void dispose() {
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('calcular quantos anos o seu pet tem')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _yearController,
              decoration: const InputDecoration(
                labelText: 'Informe um ano',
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
