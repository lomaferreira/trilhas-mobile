import 'dart:io';
import 'package:gerenciador_financeiro/movimentacao.dart';
import 'package:gerenciador_financeiro/servico_financeiro.dart';


String ler(String mensagem) {
  stdout.write(mensagem);
  return stdin.readLineSync() ?? '';
}

// Mostra uma lista de movimentações
void mostrarLista(List<Movimentacao> lista) {
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
  }
  for (Movimentacao m in lista) {
    print('[${m.id}] ${m.tipo} | ${m.descricao} | ${m.categoria} | ${formatarReais(m.valor)}');
  }
}

// Converte "1"/"2" em "receita"/"despesa"
String lerTipo() {
  String opcao = ler('Escolha um tipo:\n1 - receita\n2 - despesa\n').trim();
  if (opcao == '1') return 'receita';
  if (opcao == '2') return 'despesa';
  throw FormatException('Tipo inválido. Digite 1 ou 2.');
}

Future<void> main() async {
  ServicoFinanceiro servico = ServicoFinanceiro();

  print('---------- GERENCIADOR FINANCEIRO ---------');
  print('Bem-vindo ao seu Gerenciador Financeiro!!!');

  bool rodando = true;
  while (rodando) {
    print('\n1 - Cadastrar\n2 - Consultar\n3 - Filtrar\n4 - Remover\n5 - Resumo\n0 - Sair');
    String opcao = ler('Selecione uma opção: ').trim();

    try {
      switch (opcao) {
        case '1':
          String tipo = lerTipo();
          String descricao = ler('Descrição: ');
          String valor = ler('Valor: ');
          String categoria = ler('Categoria: ');
          servico.adicionar(descricao, valor, tipo, categoria);
          print('Cadastrado com sucesso!');
          break;

        case '2':
          mostrarLista(servico.lista);
          break;

        case '3':
          String forma = ler('Filtrar por:\n1 - tipo\n2 - categoria\n').trim();
          if (forma == '1') {
            mostrarLista(servico.filtrarPorTipo(lerTipo()));
          } else if (forma == '2') {
            mostrarLista(servico.filtrarPorCategoria(ler('Categoria: ')));
          } else {
            print('Opção de filtro inválida.');
          }
          break;

        case '4':
          mostrarLista(servico.lista);
          int id = int.parse(ler('Id para remover: ').trim());
          servico.remover(id);
          print('Removido! Os totais foram atualizados.');
          break;

        case '5':
          print('Carregando resumo...');
          // await espera os 2 segundos terminarem antes de continuar
          Map<String, double> gastos = await servico.carregarResumo();
          print('Receitas: ${formatarReais(servico.totalReceitas())}');
          print('Despesas: ${formatarReais(servico.totalDespesas())}');
          print('Saldo:    ${formatarReais(servico.saldo())}');
          print('Gastos por categoria:');
          if (gastos.isEmpty) print('  (nenhuma despesa)');
          gastos.forEach((categoria, total) {
            print('  $categoria: ${formatarReais(total)}');
          });
          break;

        case '0':
          print('Volte Sempre! Vamos Juntos Mudar Seu Futuro Financeiro!');
          rodando = false;
          break;

        default:
          print('Opção inválida!');
      }
    } on FormatException catch (e) {
      print('Erro: ${e.message}');
    } catch (e) {
      print('Erro inesperado: $e');
    }
  }
}