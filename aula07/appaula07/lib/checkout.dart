import 'package:flutter/material.dart';
import 'carrinho_model.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    final itens = Carrinho.itens;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmação de Pedido')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: itens.length,
                itemBuilder: (context, index) {
                  final item = itens[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.nome, style: const TextStyle(fontSize: 20)),
                        Text('Diárias: ${item.nDiarias}  -  Pessoas: ${item.nPessoas}'),
                        Text('Pagamento: ${item.formaPagamento}'),
                        Text(
                          'Subtotal: R\$ ${item.total}',
                          style: const TextStyle(color: Colors.green),
                        ), // Text
                        const Divider(),
                      ],
                    ), // Column
                  ); // Padding
                },
              ), // ListView.builder
            ), // Expanded
            Text(
              'Valor total: R\$ ${Carrinho.valorTotal}',
              style: const TextStyle(fontSize: 24, color: Colors.green),
            ), // Text
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Carrinho.limpar();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Confirmar pedido e voltar ao início'),
            ), // ElevatedButton
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}