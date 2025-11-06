import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/pet.dart';

class DatabaseHandler {
  static const _dbName = 'example.db';
  static const _dbVersion = 1;

  static Database? _database;

  /// Retorna uma instância única do banco (singleton)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDB();
    return _database!;
  }

  /// Inicializa o banco de dados
  Future<Database> _initializeDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE pets(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            idade INTEGER NOT NULL,
            dono TEXT NOT NULL,
            especie TEXT,
            sexo TEXT
          )
        ''');
        print('✅ Tabela "pets" criada com sucesso.');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        print('⚙️ Atualizando banco: versão $oldVersion → $newVersion');
        // Aqui você pode adicionar migrações futuras, ex:
        // if (oldVersion < 2) {
        //   await db.execute('ALTER TABLE pets ADD COLUMN cor TEXT');
        // }
      },
    );
  }

  /// Insere vários pets de uma vez
  Future<int> insertPets(List<Pet> pets) async {
    final db = await database;
    int count = 0;
    for (var pet in pets) {
      await db.insert('pets', pet.toMap());
      count++;
    }
    print('💾 $count pets inseridos com sucesso.');
    return count;
  }

  /// Insere um único pet
  Future<int> insertPetSingle(Pet pet) async {
    final db = await database;
    final id = await db.insert('pets', pet.toMap());
    print('✅ Pet inserido com ID: $id');
    return id;
  }

  /// Recupera todos os pets
  Future<List<Pet>> retrievePets() async {
    try {
      final db = await database;
      final List<Map<String, Object?>> result = await db.query('pets');
      final pets = result.map((e) => Pet.fromMap(e)).toList();
      print('📦 ${pets.length} pets recuperados do banco.');
      return pets;
    } catch (e) {
      print('❌ Erro ao recuperar pets: $e');
      return [];
    }
  }

  /// Deleta um pet pelo ID
  Future<void> deletePet(int id) async {
    final db = await database;
    final deleted = await db.delete(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
    print('🗑️ $deleted registro(s) deletado(s) com ID $id.');
  }

  /// Limpa toda a tabela (útil para debug)
  Future<void> clearPets() async {
    final db = await database;
    final count = await db.delete('pets');
    print('⚠️ $count registros apagados da tabela "pets".');
  }
}
