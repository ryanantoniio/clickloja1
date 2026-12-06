import 'package:clickloja1/telas/home_screen.dart';
import 'package:clickloja1/telas/maps_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/carrinho_provider.dart';
import 'provider/favoritos_provider.dart';
import 'telas/splash_page.dart';

void main() {
  runApp(const clickloja1());
}

class clickloja1 extends StatelessWidget {
  const clickloja1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritosProvider()),
        ChangeNotifierProvider(create: (_) => CarrinhoProvider()),
      ],
      child: MaterialApp(
        title: 'ClickLoja',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.grey[200],
        ),
        home: const SplashPage(),
      ),
    );
  }
}
