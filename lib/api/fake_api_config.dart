import 'dart:convert';

const String fakeApiBase =
    'https://fake-db-pi.vercel.app/dbfake/@7crHbmhrX5al/ryanantoniio/clickloja-fake-api';

List<dynamic> extrairLista(dynamic data, String chave) {
  final dynamic decoded = data is String ? jsonDecode(data) : data;
  if (decoded is List) {
    return decoded;
  }
  if (decoded is Map) {
    return decoded[chave] as List<dynamic>;
  }
  throw Exception('Formato inesperado de resposta da API');
}
