import 'package:flutter/material.dart';

class CarrinhoProvider extends ChangeNotifier {
  int _quantidade = 0;

  int get quantidade => _quantidade;

  void definir(int n) {
    _quantidade = n;
    notifyListeners();
  }

  void incrementar() {
    _quantidade++;
    notifyListeners();
  }
}
