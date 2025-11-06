import 'package:flutter/material.dart';
import '../data/endpoint.dart';
import '../models/animal_api.dart';

class RescueAnimalsScreen extends StatefulWidget {
  const RescueAnimalsScreen({super.key});

  @override
  State<RescueAnimalsScreen> createState() => _RescueAnimalsScreenState();
}

class _RescueAnimalsScreenState extends State<RescueAnimalsScreen> {
  late Future<List<AnimalAPI>> _animalsFuture;
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _animalsFuture = fetchAnimals(); // padrão: dog
  }

  Future<void> _buscar(String query) async {
    setState(() {
      _animalsFuture = fetchAnimals(query: query);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animais – API Ninjas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Buscar animal',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _buscar(_controller.text.trim()),
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<AnimalAPI>>(
                future: _animalsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Erro: ${snapshot.error}'));
                  }
                  final animals = snapshot.data ?? [];
                  if (animals.isEmpty) {
                    return const Center(child: Text('Nenhum animal encontrado.'));
                  }
                  return ListView.builder(
                    itemCount: animals.length,
                    itemBuilder: (context, index) {
                      final animal = animals[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          title: Text(animal.name ?? 'Sem nome'),
                          subtitle: Text(
                            'Reino: ${animal.kingdom ?? "Desconhecido"}\n'
                            'Locais: ${animal.locations?.join(", ") ?? "Sem dados"}',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
