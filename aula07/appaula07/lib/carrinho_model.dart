class ItemCarrinho {
  final String nome;
  final int nDiarias;
  final int nPessoas;
  final int total;
  final String formaPagamento;

  ItemCarrinho({
    required this.nome,
    required this.nDiarias,
    required this.nPessoas,
    required this.total,
    required this.formaPagamento,
  });
}

class Carrinho {
  static final List<ItemCarrinho> itens = [];

  static void adicionar(ItemCarrinho item) {
    itens.add(item);
  }

  static void remover(int index) {
    itens.removeAt(index);
  }

  static void limpar() {
    itens.clear();
  }

  static int get valorTotal {
    int soma = 0;
    for (var item in itens) {
      soma += item.total;
    }
    return soma;
  }
}