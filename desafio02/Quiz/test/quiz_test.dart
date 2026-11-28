import 'package:quiz/quiz.dart';
import 'package:test/test.dart';

void main() {
  test('verifica resposta correta', () {
    expect(verificarRespostas('Katniss Everdeen', 0), true);
  });
}
