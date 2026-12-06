import 'package:dio/dio.dart';
import '../domain/produto.dart';
import 'fake_api_config.dart';

// Responsável por buscar a lista de produtos na Fake API
class ProdutosApi {
  // Instância do Dio para realizar requisições HTTP
  final Dio _dio = Dio();

  // URL base do endpoint de produtos da Fake API
  static const String _url = '$fakeApiBase/produtos';

  // Busca todos os produtos e converte para uma lista de objetos Produto
  Future<List<Produto>> listar() async {
    final Response response = await _dio.get(_url);

    if (response.statusCode == 200) {
      final List<dynamic> data = extrairLista(response.data, 'produtos');
      return data
          .map((json) => Produto.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'Falha ao carregar produtos. Status: ${response.statusCode}',
    );
  }
}
