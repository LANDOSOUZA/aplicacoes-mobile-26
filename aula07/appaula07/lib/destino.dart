import 'package:flutter/material.dart';
import 'carrinho_model.dart';

class Destino extends StatefulWidget {
  final String nome;
  final String img;
  final int valord;
  final int valorp;

  const Destino(this.nome, this.img, this.valord, this.valorp, {super.key});

  @override
  State<Destino> createState() => _DestinoState();
}

class _DestinoState extends State<Destino> {
  int n_diarias = 0;  

  void dias() {
    setState(() {
      n_diarias++;
    });
  }

  int n_pessoas = 0;

  void n_pessoas_inc() {
    setState(() {
      n_pessoas++;
    });
  }

  int total = 0;

  void calcular() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Forma de pagamento'),
          content: const Text('Escolha como deseja pagar:'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                aplicarCalculo('pix');
              },
              child: const Text('Pix (10% de desconto)'),
            ), // TextButton
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                aplicarCalculo('outro');
              },
              child: const Text('Cartão / Dinheiro'),
            ), // TextButton
          ], // actions
        ); // AlertDialog
      },
    ); // showDialog
  }

  void aplicarCalculo(String formaPagamento) {
    int subtotal = (n_diarias * widget.valord) + (n_pessoas * widget.valorp);
    int totalCalculado;
    if (formaPagamento == 'pix') {
      totalCalculado = (subtotal * 0.9).round();
    } else {
      totalCalculado = subtotal;
    }

    setState(() {
      total = totalCalculado;
    });

    Carrinho.adicionar(
      ItemCarrinho(
        nome: widget.nome,
        nDiarias: n_diarias,
        nPessoas: n_pessoas,
        total: totalCalculado,
        formaPagamento: formaPagamento == 'pix' ? 'Pix' : 'Cartão/Dinheiro',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Adicionado ao carrinho!')),
    );
  }

  void limpar() {
    setState(() {
      n_diarias = 0;
      n_pessoas = 0;
      total = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            color: Colors.grey,
            width: 393,
            height: 250,
            child: Image.asset(widget.img, fit: BoxFit.fill),
          ), // Container
          Text(
            widget.nome,
            style: const TextStyle(fontSize: 30),
          ), // Text
          Text(
            'R\$ ${widget.valord}/dia - R\$ ${widget.valorp} /pessoa',
            style: const TextStyle(fontSize: 16, color: Colors.red),
          ), // Text
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Quantidade de dias: $n_diarias'),
              IconButton(
                onPressed: dias,
                icon: const Icon(Icons.add),
              ), // IconButton
            ],            
          ), // Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Quantidade de pessoas: $n_pessoas'),
              IconButton(
                onPressed: n_pessoas_inc,
                icon: const Icon(Icons.add),
              ), // IconButton
            ],
          ), // Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Valor total: R\$ $total'),
            ],
          ), // Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: calcular,
                child: const Text('Calcular'),
              ), // ElevatedButton
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: limpar,
                child: const Text('Limpar'),
              ), // ElevatedButton
            ],
          ), // Row
        ],
      ),
    );
  }
}