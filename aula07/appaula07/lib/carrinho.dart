import 'package:flutter/material.dart';
import 'carrinho_model.dart';
import 'checkout.dart';

class CarrinhoPage extends StatefulWidget {
  const CarrinhoPage({super.key});

  @override
  State<CarrinhoPage> createState() => _CarrinhoPageState();
}

class _CarrinhoPageState extends State<CarrinhoPage> {
  void removerItem(int index) {
    setState(() {
      Carrinho.remover(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final itens = Carrinho.itens;

    return Scaffold(
      appBar: AppBar(title: const Text('Meu Carrinho')),
      body: itens.isEmpty
          ? const Center(child: Text('Seu carrinho está vazio.'))
          : ListView.builder(
        itemCount: itens.length,
        itemBuilder: (context, index) {
          final item = itens[index];
          return ListTile(
            title: Text(item.nome),
            subtitle: Text(
              '${item.nDiarias} diária(s) - ${item.nPessoas} pessoa(s) - ${item.formaPagamento}',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('R\$ ${item.total}'),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => removerItem(index),
                ), // IconButton
              ],
            ), // Row
          ); // ListTile
        },
      ), // ListView.builder
      bottomNavigationBar: itens.isEmpty
          ? null
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: R\$ ${Carrinho.valorTotal}',
              style: const TextStyle(fontSize: 18),
            ), // Text
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Checkout(),
                  ),
                );
              },
              child: const Text('Finalizar Compra'),
            ), // ElevatedButton
          ],
        ), // Row
      ), // Padding
    ); // Scaffold
  }
}