import 'package:meu_app_financas/src/categoria.dart';
import 'package:meu_app_financas/src/transacao.dart';

class Conta {
  final String titular;
  final List<Transacao> _transacoes = []; //privado pelo _

  Conta(this.titular);

  void adicionar(Transacao transacao) {
    _transacoes.add(transacao);
  }

  double get saldo =>
      _transacoes.fold(0.0, (soma, transacao) => soma + transacao.valor);

  List<Transacao> get despesas =>
      _transacoes.where((t) => t.ehDespesa).toList();

  double get totalDespesas =>
      despesas.fold(0.0, (soma, transacao) => soma + transacao.valor);

  Map<Categoria, double> get gastosPorCategoria {
    final totais = <Categoria, double>{};
  
    for (final d in despesas){
      totais[d.categoria] = (totais[d.categoria] ?? 0.0) + d.valor.abs();
    }
    return totais;
  }

  Transacao get maiorGasto => despesas.reduce((a, b) => a.valor < b.valor ? a : b);
}
