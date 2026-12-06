import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clickloja1/database/carrinho_dao.dart';
import 'package:clickloja1/provider/carrinho_provider.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'cart_screen.dart';
import 'apis_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _carregarContagemCarrinho();
  }

  Future<void> _carregarContagemCarrinho() async {
    final int total = await CarrinhoDao().contarItens();
    if (!mounted) return;
    context.read<CarrinhoProvider>().definir(total);
  }

  final List<Widget> _telas = [
    const HomeScreen(),
    const TelaPesquisa(),
    const CartScreen(),
    const ApisScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final int quantidade = context.watch<CarrinhoProvider>().quantidade;

    return Scaffold(
      body: _telas[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          const BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Pesquisar'),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: quantidade > 0,
              label: Text('$quantidade'),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Carrinho',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.computer), label: 'APIs'),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
