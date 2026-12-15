import 'package:flutter/material.dart';
import '../api/banks_api.dart';
import '../domain/banco.dart';

// Tela que exibe a lista de bancos obtida da BrasilAPI
class BanksScreen extends StatefulWidget {
  const BanksScreen({super.key});

  @override
  State<BanksScreen> createState() => _BanksScreenState();
}

class _BanksScreenState extends State<BanksScreen> {
  // Future que armazena a chamada assíncrona de bancos
  late Future<List<Banco>> _futureBancos;

  // Instância da API de bancos
  final BanksApi _api = BanksApi();

  @override
  void initState() {
    super.initState();
    // Inicia a busca de bancos ao carregar a tela
    _futureBancos = _api.listar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bancos - BrasilAPI')),
      // Aguarda o resultado do Future e exibe a lista ou loading
      body: FutureBuilder<List<Banco>>(
        future: _futureBancos,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final bancos = snapshot.data!;
            // Renderiza cada banco como um item de lista
            return ListView.builder(
              itemCount: bancos.length,
              itemBuilder: (context, index) {
                final banco = bancos[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(banco.codigo.isEmpty ? '?' : banco.codigo),
                  ),
                  title: Text(banco.nome),
                  subtitle: banco.nomeCompleto != null
                      ? Text(banco.nomeCompleto!)
                      : null,
                  trailing: banco.ispb != null
                      ? Text(
                          banco.ispb!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        )
                      : null,
                );
              },
            );
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar dados'));
          }
          // Exibe indicador de carregamento enquanto aguarda resposta
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
