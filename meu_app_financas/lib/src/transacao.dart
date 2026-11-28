import 'package:meu_app_financas/src/categoria.dart';

class Transacao {
  final String descricao;
  final double valor;
  final Categoria categoria;

  Transacao({
    required this.descricao,
    required this.valor,
    this.categoria = Categoria.renda,
  }); //construtor

  Transacao.receita( this.descricao, this.valor)
      : categoria = Categoria.renda; //construtor nomeado, dentro o que vai mudar e fora o qque não vai mduar

  Transacao.despesa( this.descricao, double valor,  this.categoria)
      : valor = -valor; //construtor nomeado, dentro o que vai mudar e fora o qque não vai mduar

  bool get ehDespesa => valor < 0;
}