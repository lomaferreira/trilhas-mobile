export 'src/categoria.dart';
export 'src/transacao.dart';
export 'src/conta.dart';

String formatarReal(double valor)=> 'R\$ ${valor.toStringAsFixed(2)}';

double registrarGasto(double saldo, double valor) => saldo - valor;

