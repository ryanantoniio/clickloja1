import 'package:dio/dio.dart';
import '../domain/produto_dummy.dart';

// Responsável por buscar produtos da DummyJSON API
class DummyProductsApi {
  // Instância do Dio para realizar requisições HTTP
  final Dio _dio = Dio();

  // URL base do endpoint de produtos da DummyJSON
  static const String _url = 'https://dummyjson.com/products';

  // Busca todos os produtos e converte para uma lista de objetos ProdutoDummy
  Future<List<ProdutoDummy>> listar() async {
    final Response response = await _dio.get(_url);

    if (response.statusCode == 200) {
      // Extrai a lista de produtos do campo 'products' da resposta
      final List<dynamic> data =
          response.data['products'] as List<dynamic>;
      return data
          .map((json) => ProdutoDummy.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'Falha ao carregar produtos. Status: ${response.statusCode}',
    );
  }
}
