import 'package:meu_app_financas/meu_app_financas.dart';

class BancoSimulado {
  final Duration atrasoConta;
  final Duration atrasoCartao;

  BancoSimulado({
    this.atrasoConta = const Duration(seconds: 2),
    this.atrasoCartao = const Duration(seconds: 1),
  });

  Future<List<Transacao>> buscarConta() async {
    await Future.delayed(atrasoConta);
    return [
      Transacao.receita('Salário', 4000),
      Transacao.despesa('Supermercado', 420.50, Categoria.mercado),
      Transacao.despesa('Feira', 85.00, Categoria.mercado)
    ];
  }

   Future<List<Transacao>> buscarCartao() async {
    await Future.delayed(atrasoCartao);
    return [
      Transacao.despesa('Cinema', 60.00, Categoria.lazer),
      Transacao.despesa('Uber', 32.90, Categoria.transporte)
    ];
  }
}
