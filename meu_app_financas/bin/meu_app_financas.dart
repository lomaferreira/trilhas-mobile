import 'package:meu_app_financas/meu_app_financas.dart';

void main(List<String> arguments) {
  // const nomeUsuario = 'Ana';
  // const saldoInicial = 1500.0;
  // const descricao = 'Supermercado';
  // const gasto = 89.90;

  // final saldoAtual = registrarGasto(saldoInicial, gasto);

  // print('Olá, $nomeUsuario');
  // print('Saldo inicial: ${formatarReal(saldoInicial)}');
  // print('Gasto: $descricao ${formatarReal(gasto)}');
  // print('Saldo atual: ${formatarReal(saldoAtual)}');

  // if (saldoAtual < 200) {
  //   print('ATENÇÃO SALDO BAIXO!');
  // }
  final transacoes = <Map<String, dynamic>>[
    //dynamic é um tipo de dado que pode receber qualquer tipo de valor
    {'descricao': 'Salário', 'valor': 3500.00, 'categoria': 'renda'},
    {'descricao': 'Supermercado', 'valor': -420.50, 'categoria': 'mercado'},
    {'descricao': 'Uber', 'valor': -32.90, 'categoria': 'transporte'},
    {'descricao': 'Cinema', 'valor': -60.00, 'categoria': 'lazer'},
    {'descricao': 'Feira', 'valor': -85.00, 'categoria': 'mercado'},
  ];
  final descricoes = transacoes
      .map((t) => t['descricao'])
      .toList(); //transforma os itens de descricao em uma lista
  print(descricoes);

  final despesas = transacoes
      .where((t) => t['valor'] as double < 0)
      .toList(); //usando para interar pelos itens  com uma regra
  print(despesas);

  //acumulador, fold é um método que recebe dois parâmetros, o primeiro é o valor inicial e o segundo é uma função que recebe dois parâmetros, o acumulador e o item atual, e retorna o novo valor do acumulador
  final saldo = transacoes.fold(
    0.0,
    (soma, t) => soma + (t['valor'] as double),
  );
  final totalDespesas = despesas.fold(
    0.0,
    (soma, t) => soma + (t['valor'] as double),
  );
  print(saldo);
  print(totalDespesas);

  final porCategoria = <String, double>{};

  for (final d in despesas) {
    final categoria = d['categoria'] as String;
    final valor = (d['valor'] as double)
        .abs(); //abs é modulo, transforma o valor em positivo
    porCategoria[categoria] = (porCategoria[categoria] ?? 0) + valor; //é tipo i=i+1, se a categoria não existir, retorna 0, se existir, retorna o valor atual da categoria e soma com o valor atual
  }
  print('Gastos por categoria');
  porCategoria.forEach((categoria, valor) {
    print('$categoria: ${formatarReal(valor)}');
  });

  final maior = despesas.reduce(
    (a, b) => (a['valor'] as double) < (b['valor'] as double) ? a : b,
  );

  print(maior);

  final temLazer = despesas.any((d) => d['categoria'] == 'lazer');
  print(temLazer);

  final categorias = despesas
      .map((d) => d['categoria'] as String)
      .toSet(); //set é um conjunto, não permite valores duplicados
  print(categorias);

  print('Saldo: $saldo');
  print('Total de despesas: ${totalDespesas.abs()}');
  print('Gastos por categoria: \n');
  porCategoria.forEach((categoria, valor) {
    print(' $categoria: $valor');
  });
  print(
    'Maior gasto: ${maior['descricao']} ${formatarReal((maior['valor'] as double).abs())}',
  );
}
