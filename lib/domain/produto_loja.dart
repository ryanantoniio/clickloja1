// Modelo de domínio que representa um produto da loja externa (Fake Store API)
class ProdutoLoja {
  late int id;         // Identificador único do produto
  late String title;   // Título/nome do produto
  late double price;   // Preço do produto
  late String category; // Categoria do produto
  late String image;   // URL da imagem do produto

  // Construtor principal com todos os campos obrigatórios
  ProdutoLoja({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
  });

  // Converte um mapa JSON em objeto ProdutoLoja
  ProdutoLoja.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = (json['price'] as num).toDouble();
    category = json['category'];
    image = json['image'];
  }
}
