import 'package:gerenciador_financeiro/movimentacao.dart';

String formatarReais(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

class ServicoFinanceiro {
  List<Movimentacao> lista = []; // todas as movimentações
  int proximoId = 1; 

  // Valida os dados e cadastra
  void adicionar(String descricao, String valorTexto, String tipo, String categoria) {
    if (descricao.trim().isEmpty) {
      throw FormatException('A descrição não pode ser vazia.');
    }
    if (categoria.trim().isEmpty) {
      throw FormatException('A categoria não pode ser vazia.');
    }

    // tryParse devolve null se não for número
    double? valor = double.tryParse(valorTexto.trim().replaceAll(',', '.'));
    if (valor == null) {
      throw FormatException('Digite apenas números no valor.');
    }
    // tryParse aceita "NaN" e "Infinity"
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw FormatException('O valor precisa ser positivo e finito.');
    }

    lista.add(Movimentacao(proximoId, descricao.trim(), valor, tipo, categoria.trim()));
    proximoId++;
  }

  
  List<Movimentacao> filtrarPorTipo(String tipo) {
    return lista.where((m) => m.tipo == tipo).toList();
  }

  
  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return lista
        .where((m) => m.categoria.toLowerCase() == categoria.trim().toLowerCase())
        .toList();
  }

  // Remove pelo id. indexWhere devolve -1 se não achar
  void remover(int id) {
    int posicao = lista.indexWhere((m) => m.id == id);
    if (posicao == -1) {
      throw FormatException('Não existe movimentação com o id $id.');
    }
    lista.removeAt(posicao);
  }

  double totalReceitas() {
    double total = 0;
    for (Movimentacao m in lista) {
      if (m.tipo == 'receita') total += m.valor;
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (Movimentacao m in lista) {
      if (m.tipo == 'despesa') total += m.valor;
    }
    return total;
  }

  
  double saldo() {
    return totalReceitas() - totalDespesas();
  }

  // chave = categoria, valor = total gasto nela
  Map<String, double> gastosPorCategoria() {
    Map<String, double> gastos = {};
    for (Movimentacao m in lista) {
      if (m.tipo == 'despesa') {
        // se a categoria ainda não existe no Map, começa com 0
        gastos[m.categoria] = (gastos[m.categoria] ?? 0) + m.valor;
      }
    }
    return gastos;
  }

  // Simula um carregamento de 2 segundos antes de devolver o resumo
  Future<Map<String, double>> carregarResumo() async {
    await Future.delayed(Duration(seconds: 2));
    return gastosPorCategoria();
  }
}