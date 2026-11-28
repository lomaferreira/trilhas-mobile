import 'package:quiz/quiz.dart' as quiz;

import 'dart:io';

void main(List<String> arguments) {
  print('#--------------------------------------#');
  print('BEM-VINDO AO QUIZ DE HUNGER GAMES!\n');
  print(
    'Vamos ver se você conhece bem a trilogia!\nResponda as perguntas abaixo com a alternativa correta.\n',
  );
  print('#--------------------------------------# \n');

//obtém nome do usuário
  print('Qual é o seu nome?');
  final String nome = stdin.readLineSync() ?? '';
  print('Olá, $nome!');

  int cont = 0; //contador para calcular as respostas corretas
  int qtPerguntas = quiz.qtPerguntas();

  for (var i = 0; i <= qtPerguntas - 1; i++) {
    print('Pergunta $i: ${quiz.mostrarPerguntas(i)}');
    List<String> alternativas = quiz.mostrarAlternativas(i);
    List<String> opcao = ['A', 'B', 'C', 'D'];

//passa pela lista de alternativas e imprime cada uma na leta com as letras
    for (var j = 0; j <= alternativas.length - 1; j++) {
      print('${opcao[j]} : ${alternativas[j]}');
    }
    String resp = stdin.readLineSync() ?? '';

//verifica se a resposta é vazia ou se não pertence a lista de opcao
//caso seja, volta para a pergunta decrementando a variavel do loop
    if (resp.isEmpty || !opcao.contains(resp.toUpperCase())) {
      print('Alternativa inválida!\n');
      i--;
      continue;
    }

//busca a resposta pelo indice para manter o padrão na comparação com a lista original
    int indice = opcao.indexOf(resp.toUpperCase());
    String respostaUsuario = alternativas[indice];

    bool verificarResp = quiz.verificarRespostas(respostaUsuario, i);

    if (verificarResp) {
      print('Parabéns, você acertou!\n');
      cont++;
    } else {
      print('Resposta incorreta! Uma pena $nome :(');
      print('A resposta correta era: ${quiz.mostrarResposta(i)}\n');
    }
  }

  print('------------RESUMO FINAL DO JOGO------------\n');
  if (cont < qtPerguntas / 2) {
    print('Você é a decpção para o Tordo $nome!');
  } else if (cont == qtPerguntas / 2) {
    print('Você está no caminho soldado $nome');
  } else {
    print('Nossa heroína teria orgulho de você soldado $nome!');
  }
  print('Acertos: $cont/$qtPerguntas perguntas ');
}
