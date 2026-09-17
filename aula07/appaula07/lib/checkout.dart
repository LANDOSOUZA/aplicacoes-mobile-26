import 'package:flutter/material.dart';

class Checkout extends StatelessWidget {
  final String nome;
  final int n_diarias;
  final int n_pessoas;
  final int total;
  final String formaPagamento;

  const Checkout({
    super.key,
    required this.nome,
    required this.n_diarias,
    required this.n_pessoas,
    required this.total,
    required this.formaPagamento,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmação de Pedido')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Destino: $nome', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 12),
            Text('Quantidade de diárias: $n_diarias'),
            Text('Quantidade de pessoas: $n_pessoas'),
            const SizedBox(height: 12),
            Text('Forma de pagamento: $formaPagamento'),
            const SizedBox(height: 12),
            Text(
              'Valor total: R\$ $total',
              style: const TextStyle(fontSize: 24, color: Colors.green),
            ), // Text
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Voltar para o início'),
            ), // ElevatedButton
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}