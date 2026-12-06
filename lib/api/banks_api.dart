import 'package:dio/dio.dart';
import '../domain/banco.dart';

// Responsável por buscar a lista de bancos na BrasilAPI
class BanksApi {
  // Instância do Dio para realizar requisições HTTP
  final Dio _dio = Dio();

  // URL base do endpoint de bancos da BrasilAPI
  static const String _url = 'https://brasilapi.com.br/api/banks/v1';

  // Busca todos os bancos e converte para uma lista de objetos Banco
  Future<List<Banco>> listar() async {
    final Response response = await _dio.get(_url);

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data as List<dynamic>;
      return data
          .map((json) => Banco.fromBrasilApi(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'Falha ao carregar bancos. Status: ${response.statusCode}',
    );
  }
}
