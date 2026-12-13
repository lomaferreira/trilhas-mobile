import 'package:meu_app_financas/meu_app_financas.dart';
import 'package:meu_app_financas/src/banco_simulado.dart';
import 'package:test/test.dart';

void main() {
  test('formatar valor em real', () {
    expect(formatarReal(1410.1), 'R\$ 1410.10');
  });

  test('deconta o gasto do saldo', () {
    expect(registrarGasto(1500, 100), 1400);
  });

  test('calcula o saldo da conta', () {
    final conta = Conta('Ana');
    conta.adicionar(Transacao.receita('Salário', 1000));
    conta.adicionar(Transacao.despesa('Uber', 30, Categoria.lazer));

    expect(conta.saldo, 970);
  });

  test('busca as transações do cartão', () async {
    final banco = BancoSimulado(atrasoCartao: Duration.zero);
    final cartao = await banco.buscarCartao();
    expect(cartao.length, 2);
  });
}
