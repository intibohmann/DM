/// Modelo local de Pet (armazenado em SQLite)
class Pet {
  final int? id;
  final String nome;
  final int idade;
  final String dono;
  final String? especie;
  final String? sexo;

  Pet({
    this.id,
    required this.nome,
    required this.idade,
    required this.dono,
    this.especie,
    this.sexo,
  });

  /// Construtor a partir de um Map (SQLite → Objeto)
  Pet.fromMap(Map<String, dynamic> res)
      : id = res["id"],
        nome = res["nome"],
        idade = res["idade"],
        dono = res["dono"],
        especie = res["especie"],
        sexo = res["sexo"];

  /// Converte o Pet para Map (Objeto → SQLite)
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nome': nome,
      'idade': idade,
      'dono': dono,
      'especie': especie,
      'sexo': sexo,
    };
  }

  /// Converte para JSON (para debug ou API futura)
  Map<String, dynamic> toJson() => {
        "id": id,
        "nome": nome,
        "idade": idade,
        "dono": dono,
        "especie": especie,
        "sexo": sexo,
      };

  /// Construtor a partir de JSON (opcional)
  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json["id"],
      nome: json["nome"],
      idade: json["idade"],
      dono: json["dono"],
      especie: json["especie"],
      sexo: json["sexo"],
    );
  }
}
