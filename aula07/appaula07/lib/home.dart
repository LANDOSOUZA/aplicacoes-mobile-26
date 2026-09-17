import 'package:flutter/material.dart';
import 'destino.dart';
import 'carrinho.dart';
import 'carrinho_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('S&M Hotel'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CarrinhoPage(),
                    ),
                  );
                  setState(() {});
                },
              ), // IconButton
              if (Carrinho.itens.isNotEmpty)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ), // BoxDecoration
                    child: Text(
                      '${Carrinho.itens.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ), // Text
                  ), // Container
                ), // Positioned
            ],
          ), // Stack
        ], // actions
      ), // AppBar
      body: ListView(
        children: const [
          Destino('Angra dos Reis', 'imagens/angra.jpg', 384, 70),
          Destino('Arraial do Cabo', 'imagens/arraial.jpg', 571, 65),
          Destino('Florianópolis', 'imagens/flori.jpg', 348, 85),
          Destino('Jericoacoara', 'imagens/jeri.jpg', 571, 75),
          Destino('Chile', 'imagens/chile.jpg', 446, 95),
          Destino('Madri', 'imagens/madri.jpg', 401, 85),
          Destino('Paris', 'imagens/paris.jpg', 546, 95),
          Destino('Roma', 'imagens/roma.jpg', 478, 85),
          Destino('Orlando', 'imagens/orlando.jpg', 616, 105),
          Destino('Las Vegas', 'imagens/lasvegas.jpg', 504, 110),
        ], // children
      ), // ListView
    ); // Scaffold
  }
}