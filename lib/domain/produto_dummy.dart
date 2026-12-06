// Modelo de domínio que representa um produto da DummyJSON API
class ProdutoDummy {
  late int id;          // Identificador único do produto
  late String title;    // Título/nome do produto
  late double price;    // Preço do produto
  String? brand;        // Marca do produto (opcional)
  late String thumbnail; // URL da imagem miniatura do produto

  // Construtor principal com campos obrigatórios e opcionais
  ProdutoDummy({
    required this.id,
    required this.title,
    required this.price,
    this.brand,
    required this.thumbnail,
  });

  // Converte um mapa JSON em objeto ProdutoDummy
  ProdutoDummy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = (json['price'] as num).toDouble();
    brand = json['brand'];
    thumbnail = json['thumbnail'];
  }
}
