import 'package:flutter/material.dart';
import 'package:clickloja1/domain/produto.dart';

class FavoritosProvider extends ChangeNotifier {
  final List<Produto> _favoritos = [];

  List<Produto> get favoritos => _favoritos;

  bool isFavorito(Produto produto) {
    return _favoritos.any(
      (p) => produto.id != null ? p.id == produto.id : p == produto,
    );
  }

  void toggleFavorito(Produto produto) {
    if (isFavorito(produto)) {
      _favoritos.removeWhere(
        (p) => produto.id != null ? p.id == produto.id : p == produto,
      );
    } else {
      _favoritos.add(produto);
    }
    notifyListeners();
  }
}
