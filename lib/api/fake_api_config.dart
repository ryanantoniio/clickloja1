import 'dart:convert';

const String fakeApiBase =
    'https://fake-db-pi.vercel.app/dbfake/@7crHbmhrX5al/ryanantoniio/clickloja-fake-api';

List<dynamic> extrairLista(dynamic data, String chave) {
  final dynamic decoded = data is String ? jsonDecode(data) : data;
  if (decoded is List) {
    return decoded;
  }
  if (decoded is Map && decoded[chave] is List) {
    return decoded[chave] as List<dynamic>;
  }
  throw Exception('Resposta inesperada da API');
}
