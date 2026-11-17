import 'package:meu_app_financas/meu_app_financas.dart';
import 'package:test/test.dart';

void main() {
  test('formatar valor em real', () {
    expect(formatarReal(1410.1), 'R\$ 1410.10');
  });

  test('deconta o gasto do saldo', () {
    expect(registrarGasto(1500, 100), 1400);
  });
}
