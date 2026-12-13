//Programação assíncrona com Future em Dart
//Future -> a senha: um valor que aind avai chegar
//async -> marca a função que espera e faz ela devolver um future. Indica que a função é assíncrona, ou seja, ela vai demorar para retornar um valor
//await -> Diz continua daqui quando chamarema a minha senha .Espera o resultado de uma função assíncrona, só pode ser usado dentro de uma função marcada com async
import 'dart:async';
Future<double> buscarSaldo() async{
  await Future.delayed(const Duration(seconds: 2));
  return 2901.60;
} // pode ter o valor esperando, concluido com sucesso ou concluido cm erro

Future<void> main() async {
  print('Buscando saldo...');
 try{ double saldo = await buscarSaldo();
 print('Saldo R\$: ${saldo.toStringAsFixed(2)}');
 }
 catch(e){
  print('Erro ao buscar saldo: $e');
 }
  //para usar o await precisa ter o async na main, indica que esta esperando a resposta da função, e um async sempre vai retornar um future
  //await pausa só essa função, não o programa inteiro
  // um await só começa depois que o outro await termina

//EXEMPLO DO PDF
//   print('1');
// Future.delayed(Duration.zero, () => print('2'));
// scheduleMicrotask(() => print('3'));
// Future(() => print('4'));
// print('5');
}