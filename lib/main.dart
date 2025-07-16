import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemplo de Widgets',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: TextStyle(fontSize: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tela Inicial'),
        actions: [
          IconButton(
            icon: Icon(Icons.info),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Exemplo de Widgets',
                applicationVersion: '1.0.0',
                children: [
                  Text('Este é um exemplo de aplicativo Flutter com formulários.'),
                ],
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.pets),
              label: Text('Ir para o Cadastro de animais'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FormScreen()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.cake),
              label: Text('Calcular Idade Animal'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AnimalAgeScreen()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.bar_chart),
              label: Text('Calcular Idade pelo Ano'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StatisticsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FormScreen extends StatefulWidget {
  @override
  _FormScreenState createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _nome = '';
  bool _aceitaTermos = false;
  String _genero = 'Masculino';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulário de Cadastro de Animais'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Informe o nome do animal'),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Nome',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira seu nome';
                  }
                  return null;
                },
                onSaved: (value) {
                  _nome = value ?? '';
                },
              ),
              SizedBox(height: 16),
              Text('Selecione o gênero correspondente ao animal'),
              Row(
                children: [
                  Radio<String>(
                    value: 'Masculino',
                    groupValue: _genero,
                    onChanged: (value) {
                      setState(() {
                        _genero = value!;
                      });
                    },
                  ),
                  Text('Masculino'),
                  Radio<String>(
                    value: 'Feminino',
                    groupValue: _genero,
                    onChanged: (value) {
                      setState(() {
                        _genero = value!;
                      });
                    },
                  ),
                  Text('Feminino'),
                ],
              ),
              CheckboxListTile(
                title: Text('Aceito os termos'),
                value: _aceitaTermos,
                onChanged: (value) {
                  setState(() {
                    _aceitaTermos = value ?? false;
                  });
                },
              ),
              SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  child: Text('Enviar'),
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _aceitaTermos) {
                      _formKey.currentState!.save();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            nome: _nome,
                            genero: _genero,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final String nome;
  final String genero;

  ResultScreen({required this.nome, required this.genero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Resultado'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nome: $nome', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Gênero: $genero', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Voltar'),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// NOVA TELA 1: Tela de Cálculo de Idade Animal (com escolha entre gato ou cachorro e animação)
class AnimalAgeScreen extends StatefulWidget {
  @override
  _AnimalAgeScreenState createState() => _AnimalAgeScreenState();
}

class _AnimalAgeScreenState extends State<AnimalAgeScreen> {
  final _controller = TextEditingController();
  double _animalAge = 0;
  double _result = 0;
  bool _showResult = false;
  String _animalType = 'Cachorro';

  void _calculateAge() {
    setState(() {
      _animalAge = double.tryParse(_controller.text) ?? 0;
      if (_animalType == 'Cachorro') {
        // Idade humana para cachorro: idade * 7 (exemplo simples)
        _result = _animalAge * 7;
      } else {
        // Idade humana para gato: regra comum (primeiro ano = 15, segundo = 9, depois +4 por ano)
        if (_animalAge <= 0) {
          _result = 0;
        } else if (_animalAge == 1) {
          _result = 15;
        } else if (_animalAge == 2) {
          _result = 15 + 9;
        } else {
          _result = 15 + 9 + ((_animalAge - 2) * 4);
        }
      }
      _showResult = true;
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
      appBar: AppBar(
        title: Text('Cálculo de Idade Animal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              'Escolha o tipo de animal:',
              style: TextStyle(fontSize: 18),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Radio<String>(
                  value: 'Cachorro',
                  groupValue: _animalType,
                  onChanged: (value) {
                    setState(() {
                      _animalType = value!;
                      _showResult = false;
                    });
                  },
                ),
                Text('Cachorro'),
                Radio<String>(
                  value: 'Gato',
                  groupValue: _animalType,
                  onChanged: (value) {
                    setState(() {
                      _animalType = value!;
                      _showResult = false;
                    });
                  },
                ),
                Text('Gato'),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Informe a idade do animal (em anos):',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Idade do animal',
              ),
              onChanged: (_) {
                setState(() {
                  _showResult = false;
                });
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text('Calcular idade humana'),
              onPressed: _calculateAge,
            ),
            SizedBox(height: 32),
            AnimatedContainer(
              duration: Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              height: _showResult ? 100 : 0,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: _showResult
                  ? Center(
                      child: Text(
                        'Idade humana aproximada: ${_result.toStringAsFixed(1)} anos',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[900]),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
// NOVA TELA 2: animação e calculadora de idade pelo ano de nascimento
class StatisticsScreen extends StatefulWidget {
  @override
  _StatisticsScreenState createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  final _yearController = TextEditingController();
  int? _animalAge;
  bool _showResult = false;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: 24).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _yearController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _calculateAge() {
    final now = DateTime.now();
    final year = int.tryParse(_yearController.text);
    if (year != null && year > 1900 && year <= now.year) {
      setState(() {
        _animalAge = now.year - year;
        _showResult = true;
      });
    } else {
      setState(() {
        _animalAge = null;
        _showResult = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculadora de Idade pelo Ano'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              'Descubra a idade do seu animal!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal[800]),
            ),
            SizedBox(height: 24),
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _animation.value),
                  child: Icon(
                    Icons.pets,
                    size: 80,
                    color: Colors.teal,
                  ),
                );
              },
            ),
            SizedBox(height: 32),
            Text(
              'Informe o ano de nascimento do animal:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _yearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ano de nascimento (ex: 2018)',
              ),
              onChanged: (_) {
                setState(() {
                  _showResult = false;
                });
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text('Calcular idade'),
              onPressed: _calculateAge,
            ),
            SizedBox(height: 32),
            AnimatedContainer(
              duration: Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              height: _showResult ? 80 : 0,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: _showResult && _animalAge != null
                  ? Center(
                      child: Text(
                        'Idade aproximada: $_animalAge anos',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[900]),
                      ),
                    )
                  : null,
            ),
            Spacer(),
            ElevatedButton.icon(
              icon: Icon(Icons.home),
              label: Text('Voltar ao início'),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}
