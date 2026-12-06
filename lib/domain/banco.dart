// Modelo de domínio que representa um banco
class Banco {
  int? id;           // Identificador interno (opcional)
  late String nome;  // Nome abreviado do banco
  late String codigo; // Código do banco (ex: "001")
  String? nomeCompleto; // Nome completo/razão social (opcional)
  String? ispb;      // Código ISPB do banco (opcional)

  // Construtor principal com campos obrigatórios e opcionais
  Banco({
    this.id,
    required this.nome,
    required this.codigo,
    this.nomeCompleto,
    this.ispb,
  });

  // Pega map e transforma em objeto Dart (fake API: id, nome, codigo)
  Banco.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nome = json['nome'];
    codigo = json['codigo'];
  }

  // Pega map e transforma em objeto Dart (BrasilAPI: name, code, fullName, ispb)
  Banco.fromBrasilApi(Map<String, dynamic> json) {
    ispb = json['ispb'];
    nome = json['name'] ?? '';
    codigo = json['code']?.toString() ?? '';
    nomeCompleto = json['fullName'];
  }
}
