import 'dart:async';
import 'dart:io';

import 'package:meu_app_financas/meu_app_financas.dart';
import 'package:meu_app_financas/src/banco_simulado.dart';

/*
========== GLOSSÁRIO DART ==========

print()     -> Exibe informações no console.
toString()  -> Converte um objeto em texto.

map()       -> Transforma os elementos de uma lista.
where()     -> Filtra elementos por uma condição.
toList()    -> Converte para uma lista.
fold()      -> Percorre e acumula valores.
reduce()    -> Reduz a lista a um único resultado.
any()       -> Verifica se algum elemento atende à condição.
forEach()   -> Percorre todos os elementos.
toSet()     -> Remove elementos duplicados.
abs()       -> Retorna o valor absoluto (positivo).

isEmpty     -> Verifica se está vazio.
isNotEmpty  -> Verifica se não está vazio.
trim()      -> Remove espaços do início e do final.

List        -> Lista de elementos.
Map         -> Dados em chave e valor.
Set         -> Conjunto sem duplicatas.
String      -> Texto.
dynamic     -> Aceita diferentes tipos de valores.

final       -> Variável que recebe uma atribuição.
const       -> Valor constante.
required    -> Parâmetro obrigatório.
this        -> Referencia a instância atual.
@override   -> Sobrescreve um método herdado.
as          -> Converte/verifica o tipo.
=>          -> Função de expressão única.
??          -> Usa um valor alternativo se for null.
enum        -> Conjunto de opções predefinidas.

====================================
*/

// class Transacao {
//   final String descricao;
//   final double valor; // _valor é privado, só pode ser acessado dentro da classe
//   final String categoria;

//   Transacao({
//     required this.descricao,
//     required this.valor,
//     this.categoria = "Outros",
//   }); //construtor

//   Transacao.receita({required this.descricao, required this.valor})
//     : categoria = "renda"; //construtor nomeado, dentro o que vai mudar e fora o qque não vai mduar

//   bool ehDespesa() => valor < 0; //método

//   @override
//   String toString() => '$descricao ($categoria): $valor';
// }

void main(List<String> arguments) async {
  //---PRIMEIRA PARTE DO CÓDIGO---//////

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

  //-------SEGUNDA PARTE DO CÓDIGO---//////

  // final transacoes = <Map<String, dynamic>>[
  //   //dynamic é um tipo de dado que pode receber qualquer tipo de valor
  //   {'descricao': 'Salário', 'valor': 3500.00, 'categoria': 'renda'},
  //   {'descricao': 'Supermercado', 'valor': -420.50, 'categoria': 'mercado'},
  //   {'descricao': 'Uber', 'valor': -32.90, 'categoria': 'transporte'},
  //   {'descricao': 'Cinema', 'valor': -60.00, 'categoria': 'lazer'},
  //   {'descricao': 'Feira', 'valor': -85.00, 'categoria': 'mercado'},
  // ];
  // final descricoes = transacoes
  //     .map((t) => t['descricao'])
  //     .toList(); //transforma os itens de descricao em uma lista
  // print(descricoes);

  // final despesas = transacoes
  //     .where((t) => t['valor'] as double < 0)
  //     .toList(); //usando para interar pelos itens  com uma regra
  // print(despesas);

  // //acumulador, fold é um método que recebe dois parâmetros, o primeiro é o valor inicial e o segundo é uma função que recebe dois parâmetros, o acumulador e o item atual, e retorna o novo valor do acumulador
  // final saldo = transacoes.fold(
  //   0.0,
  //   (soma, t) => soma + (t['valor'] as double),
  // );
  // final totalDespesas = despesas.fold(
  //   0.0,
  //   (soma, t) => soma + (t['valor'] as double),
  // );
  // print(saldo);
  // print(totalDespesas);

  // final porCategoria = <String, double>{};

  // for (final d in despesas) {
  //   final categoria = d['categoria'] as String;
  //   final valor = (d['valor'] as double)
  //       .abs(); //abs é modulo, transforma o valor em positivo
  //   porCategoria[categoria] = (porCategoria[categoria] ?? 0) + valor; //é tipo i=i+1, se a categoria não existir, retorna 0, se existir, retorna o valor atual da categoria e soma com o valor atual
  // }
  // print('Gastos por categoria');
  // porCategoria.forEach((categoria, valor) {
  //   print('$categoria: ${formatarReal(valor)}');
  // });

  // final maior = despesas.reduce(
  //   (a, b) => (a['valor'] as double) < (b['valor'] as double) ? a : b,
  // );

  // print(maior);

  // final temLazer = despesas.any((d) => d['categoria'] == 'lazer');
  // print(temLazer);

  // final categorias = despesas
  //     .map((d) => d['categoria'] as String)
  //     .toSet(); //set é um conjunto, não permite valores duplicados
  // print(categorias);

  // print('Saldo: $saldo');
  // print('Total de despesas: ${totalDespesas.abs()}');
  // print('Gastos por categoria: \n');
  // porCategoria.forEach((categoria, valor) {
  //   print(' $categoria: $valor');
  // });
  // print(
  //   'Maior gasto: ${maior['descricao']} ${formatarReal((maior['valor'] as double).abs())}',
  // );

  //-------TERCEIRA PARTE DO CÓDIGO---//////

  // final uber = Transacao(valor: -45, categoria: 'transporte', descricao: 'Uber');
  // final restaurante = Transacao(
  //   descricao: 'Restaurante',
  //   valor: 120,
  //   categoria: 'alimentação',
  // );

  // final salario = Transacao.receita(descricao: 'Salário', valor: 3500);
  // print(uber.valor);
  // print(salario.categoria);

  // print(uber.ehDespesa());
  // print(uber);
  // print(salario.ehDespesa());
  // print(salario);

  //-------QUARTA PARTE DO CÓDIGO---//////
  // final conta = Conta('Ana');
  // conta.adicionar(Transacao.receita('Salário', 4000));

  // conta.adicionar(
  //   Transacao.despesa('Supermercado', 420.50, Categoria.mercado),
  // );
  // conta.adicionar(Transacao.despesa('Cinema', 60.00, Categoria.lazer));
  // conta.adicionar(
  //   Transacao.despesa('Uber', 32.90, Categoria.transporte),
  // );
  // conta.adicionar(
  //   Transacao.despesa('Feira', 85.00, Categoria.mercado),
  // );

  // print('Olá, ${conta.titular}');
  // print('Saldo atual: ${formatarReal(conta.saldo)}');
  // print('Total de despesas: ${formatarReal(conta.totalDespesas)}');
  // print('Gastos por categoria:');
  // conta.gastosPorCategoria.forEach((categoria, valor) {
  //   print(' ${categoria.rotulo}: ${formatarReal(valor)}');
  // });
  // final maior =conta.maiorGasto;
  // print(
  //   'Maior gasto: ${maior.descricao} ${formatarReal(maior.valor)}',
  // );

  //-------QUINTA PARTE DO CÓDIGO---//////

  final banco = BancoSimulado();
  final relogio = Stopwatch();
  final conta =Conta('Ana');
  relogio.start();

  stdout.write('Buscando transações...');

  final pontos = Timer.periodic(
    const Duration(milliseconds: 300),
    (_) => stdout.write('.'),
  );
  try {
    //faz elas esperarem ao mesmo tempo, e não somar os tempo de espera uma da outra
    final listas = await Future.wait([
      banco.buscarConta(),
      banco.buscarCartao(),
    ]).timeout(const Duration(seconds: 5));

    pontos.cancel(); //cancela a criação dos pontos

    print('\n${listas[0].length + listas[1].length} transações ');
    print('Tempo ${relogio.elapsed.inSeconds} s');

    for (final t in [...listas[0], ...listas[1]]) {
      conta.adicionar(t);
    }

    imprimirExtrato(conta);
  } catch (e) {
    pontos.cancel();
    print('\nErro ao buscar transações: $e');
  }
}

void imprimirExtrato(Conta conta) {
  print('Olá, ${conta.titular}');
  print('Saldo atual: ${formatarReal(conta.saldo)}');
  print('Total de despesas: ${formatarReal(conta.totalDespesas)}');
  print('Gastos por categoria:');
  conta.gastosPorCategoria.forEach((categoria, valor) {
    print(' ${categoria.rotulo}: ${formatarReal(valor)}');
  });
  final maior = conta.maiorGasto;
  print(
    'Maior gasto: ${maior.descricao} ${formatarReal(maior.valor)}',
  );
}
