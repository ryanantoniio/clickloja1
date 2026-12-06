import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import 'package:clickloja1/domain/produto.dart';
import 'package:clickloja1/database/carrinho_dao.dart';
import 'package:clickloja1/provider/carrinho_provider.dart';
import 'package:clickloja1/provider/favoritos_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Produto produto;

  const ProductDetailScreen({super.key, required this.produto});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Future<({LatLng loja, LatLng? usuario, double? distancia})>?
  _futureLocalizacao;

  @override
  void initState() {
    super.initState();
    if (widget.produto.loja != null) {
      _futureLocalizacao = _buscarCoordenadas(widget.produto.loja!);
    }
  }

  Future<Position> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<({LatLng loja, LatLng? usuario, double? distancia})>
  _buscarCoordenadas(String endereco) async {
    List<Location> locations = await locationFromAddress(endereco);
    final LatLng loja = LatLng(locations[0].latitude, locations[0].longitude);

    LatLng? usuario;
    double? distancia;
    try {
      final Position pos = await getCurrentPosition();
      usuario = LatLng(pos.latitude, pos.longitude);
      distancia =
          Geolocator.distanceBetween(
            usuario.latitude,
            usuario.longitude,
            loja.latitude,
            loja.longitude,
          ) /
          1000;
    } catch (_) {
      usuario = null;
      distancia = null;
    }

    return (loja: loja, usuario: usuario, distancia: distancia);
  }

  @override
  Widget build(BuildContext context) {
    final produto = widget.produto;
    final bool isFavorito = context.watch<FavoritosProvider>().isFavorito(
      produto,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalhes do Produto"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              isFavorito ? Icons.favorite : Icons.favorite_border,
              color: isFavorito ? Colors.pink : null,
            ),
            onPressed: () {
              context.read<FavoritosProvider>().toggleFavorito(produto);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 250,
                width: double.infinity,
                color: Colors.grey[300],
                child: Image.network(
                  produto.url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image, size: 100, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 20),

              Text(
                produto.titulo,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  SizedBox(width: 10),
                  Text("4.8", style: TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 10),

              Text(
                'R\$ ${produto.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text("Cor", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 20),
              ),

              const SizedBox(height: 20),

              const Text(
                "Tamanho",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text("M", style: TextStyle(color: Colors.white)),
                ),
              ),

              if (produto.loja != null) ...[
                const SizedBox(height: 20),
                const Text(
                  "Onde retirar",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(produto.loja!),
                const SizedBox(height: 10),
                FutureBuilder<
                  ({LatLng loja, LatLng? usuario, double? distancia})
                >(
                  future: _futureLocalizacao,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Text("Não foi possível carregar o mapa");
                    }

                    final dados = snapshot.data!;
                    final LatLng loja = dados.loja;
                    final LatLng? usuario = dados.usuario;
                    final double? distancia = dados.distancia;
                    final String? snippetDistancia = distancia != null
                        ? 'Distância: ${distancia.toStringAsFixed(1)} km'
                        : null;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (distancia != null) ...[
                          Text(
                            'Você está a ${distancia.toStringAsFixed(1)} km da loja',
                          ),
                          const SizedBox(height: 8),
                        ],
                        SizedBox(
                          height: 220,
                          child: GoogleMap(
                            initialCameraPosition: CameraPosition(
                              target: loja,
                              zoom: 15,
                            ),
                            gestureRecognizers: {
                              Factory<OneSequenceGestureRecognizer>(
                                () => EagerGestureRecognizer(),
                              ),
                            },
                            onMapCreated:
                                (GoogleMapController controller) async {
                                  if (usuario == null) return;
                                  try {
                                    await Future.delayed(
                                      const Duration(milliseconds: 300),
                                    );
                                    if (!mounted) return;
                                    final bounds = LatLngBounds(
                                      southwest: LatLng(
                                        usuario.latitude < loja.latitude
                                            ? usuario.latitude
                                            : loja.latitude,
                                        usuario.longitude < loja.longitude
                                            ? usuario.longitude
                                            : loja.longitude,
                                      ),
                                      northeast: LatLng(
                                        usuario.latitude > loja.latitude
                                            ? usuario.latitude
                                            : loja.latitude,
                                        usuario.longitude > loja.longitude
                                            ? usuario.longitude
                                            : loja.longitude,
                                      ),
                                    );
                                    await controller.animateCamera(
                                      CameraUpdate.newLatLngBounds(bounds, 60),
                                    );
                                  } catch (_) {
                                    // Mantém o zoom na loja
                                  }
                                },
                            markers: {
                              Marker(
                                markerId: const MarkerId('loja'),
                                position: loja,
                                infoWindow: InfoWindow(
                                  title: 'Loja',
                                  snippet: snippetDistancia ?? produto.loja,
                                ),
                              ),
                              if (usuario != null)
                                Marker(
                                  markerId: const MarkerId('usuario'),
                                  position: usuario,
                                  infoWindow: InfoWindow(
                                    title: 'Você está aqui!',
                                    snippet: snippetDistancia,
                                  ),
                                ),
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () async {
                    await CarrinhoDao().adicionarProdutoCarrinho(produto);
                    if (!mounted) return;
                    context.read<CarrinhoProvider>().incrementar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Produto adicionado ao carrinho!'),
                        duration: Duration(milliseconds: 1500),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(shape: const StadiumBorder()),
                  child: const Text("Adicionar ao Carrinho"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
