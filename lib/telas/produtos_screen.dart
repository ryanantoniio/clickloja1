import 'package:flutter/material.dart';
import '../api/produtos_api.dart';
import '../domain/produto.dart';

// Tela que exibe a lista de produtos obtida da Fake API
class ProdutosScreen extends StatefulWidget {
  const ProdutosScreen({super.key});

  @override
  State<ProdutosScreen> createState() => _ProdutosScreenState();
}

class _ProdutosScreenState extends State<ProdutosScreen> {
  // Future que armazena a chamada assíncrona de produtos
  late Future<List<Produto>> _futureProdutos;

  // Instância da API de produtos
  final ProdutosApi _api = ProdutosApi();

  @override
  void initState() {
    super.initState();
    // Inicia a busca de produtos ao carregar a tela
    _futureProdutos = _api.listar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos - Fake API'),
      ),
      // Aguarda o resultado do Future e exibe a lista ou loading
      body: FutureBuilder<List<Produto>>(
        future: _futureProdutos,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar dados'));
          }
          if (snapshot.hasData) {
            final produtos = snapshot.data!;
            // Renderiza cada produto como um card com imagem e preço
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: produtos.length,
              itemBuilder: (context, index) {
                final produto = produtos[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      // Imagem do produto com fallback para ícone
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(12),
                        ),
                        child: Image.network(
                          produto.url,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox(
                            width: 100,
                            height: 100,
                            child: Center(child: Icon(Icons.image, color: Colors.grey)),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Título do produto com limite de 2 linhas
                              Text(
                                produto.titulo,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              // Preço formatado em reais
                              Text(
                                'R\$ ${produto.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          // Exibe indicador de carregamento enquanto aguarda resposta
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
