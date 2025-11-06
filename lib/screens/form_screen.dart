import 'package:flutter/material.dart';
import '../models/pet.dart';
import '../data/database.dart';
import '../data/endpoint.dart';
import 'home_screen.dart'; // 👈 necessário para navegar de volta

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();
  final TextEditingController _donoController = TextEditingController();
  final TextEditingController _especieController = TextEditingController();
  final TextEditingController _sexoController = TextEditingController();

  List<String> _suggestions = [];
  bool _loadingSuggestions = false;

  Future<void> _buscarEspecies(String query) async {
    if (query.length < 2) return;
    setState(() => _loadingSuggestions = true);
    final results = await fetchAnimalNames(query);
    setState(() {
      _suggestions = results.take(10).toList();
      _loadingSuggestions = false;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _donoController.dispose();
    _especieController.dispose();
    _sexoController.dispose();
    super.dispose();
  }

  Future<void> _cadastrarPet() async {
    if (_formKey.currentState!.validate()) {
      final pet = Pet(
        nome: _nomeController.text,
        idade: int.parse(_idadeController.text),
        dono: _donoController.text,
        especie: _especieController.text.isEmpty ? null : _especieController.text,
        sexo: _sexoController.text.isEmpty ? null : _sexoController.text,
      );

      await DatabaseHandler().insertPetSingle(pet);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('🐶 Pet cadastrado com sucesso!')),
      );

      // 👇 Volta direto para a Home após o cadastro
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Pet')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o nome' : null,
              ),
              TextFormField(
                controller: _idadeController,
                decoration: const InputDecoration(labelText: 'Idade'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Informe a idade';
                  if (int.tryParse(value) == null) return 'Idade inválida';
                  return null;
                },
              ),
              TextFormField(
                controller: _donoController,
                decoration: const InputDecoration(labelText: 'Dono'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o dono' : null,
              ),

              const SizedBox(height: 16),
              TextFormField(
                controller: _especieController,
                decoration: InputDecoration(
                  labelText: 'Espécie (busca automática)',
                  suffixIcon: _loadingSuggestions
                      ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.pets),
                ),
                onChanged: _buscarEspecies,
              ),

              if (_suggestions.isNotEmpty)
                ..._suggestions.map(
                  (s) => ListTile(
                    title: Text(s),
                    onTap: () {
                      setState(() {
                        _especieController.text = s;
                        _suggestions = [];
                      });
                    },
                  ),
                ),

              const SizedBox(height: 10),
              TextFormField(
                controller: _sexoController,
                decoration: const InputDecoration(labelText: 'Sexo'),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _cadastrarPet,
                child: const Text('Cadastrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
