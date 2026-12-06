import 'package:dio/dio.dart';
import '../domain/banco.dart';
import 'fake_api_config.dart';

// Responsável por buscar bancos simulados da Fake API local
class BanksFakeApi {
  // Instância do Dio para realizar requisições HTTP
  final Dio _dio = Dio();

  // URL base do endpoint de bancos da Fake API
  static const String _url = '$fakeApiBase/produtos_banks';

  // Busca todos os bancos e converte para uma lista de objetos Banco
  Future<List<Banco>> listar() async {
    final Response response = await _dio.get(_url);

    if (response.statusCode == 200) {
      final List<dynamic> data = extrairLista(response.data, 'produtos_banks');
      return data
          .map((json) => Banco.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'Falha ao carregar bancos. Status: ${response.statusCode}',
    );
  }
}
