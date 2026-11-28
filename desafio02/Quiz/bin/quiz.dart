import 'package:quiz/quiz.dart' as quiz;

import 'dart:io';

void main(List<String> arguments) {
  print('#--------------------------------------# \n');
  print('BEM-VINDO AO QUIZ DE HUNGER GAMES!\n');
  print(
    'Vamos ver se você conhece bem a trilogia!\n Responda as perguntas abaixo com a alternativa correta.\n',
  );
  print('#--------------------------------------# \n');
  
  print('Qual é o seu nome?');
  final String? nome = stdin.readLineSync();
  print('Olá, $nome!');

  for (var i = 0; i <= quiz.qtPerguntas() - 1; i++) {
    print('Pergunta $i: ${quiz.mostrarPerguntas(i)}');
    List<String> alternativas = quiz.mostrarAlternativas(i);
    List<String> opcao = ['A', 'B', 'C', 'D'];
    
    for (var j = 0; j <= alternativas.length - 1; j++) {
      print('${opcao[j]} : ${alternativas[j]}');
    }

    
  }
}
