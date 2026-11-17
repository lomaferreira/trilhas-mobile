void main() {
  final gasto = <double>[89.0, 32.50, 120.00, 45.00, 60.00];
  //final é como um cadeado na etiqueta, não aponta para outra lista, mas a caixa continua aberta
  //const cadeado na caixa, nada entra, nada sai, nada muda
  print(gasto[0]);
  print(gasto.length);
  print(gasto.first);
  print(gasto.last);
  gasto.add(55.55);
  gasto.addAll([33.00, 44.00, 55.00, 67.00, 13.00, 27.12]);
  gasto.insert(1, 34.00); // Adiciona um elemento na posição 1
  print(gasto);
  gasto[1] = 12.00;
  print(gasto);
  gasto.remove(
    45.00,
  ); //remove pelo item, se dupplicado remove apenas o primeiro que encontrar
  gasto.removeAt(2); //remove pelo índice
  print(gasto);
  gasto.removeWhere(
    (valor) => valor > 50.00,
  ); //remove todos os elementos que atendem a condição
  print(gasto);
  print(gasto.contains(40)); //verifica se contém o elemento
  print(
    gasto.indexOf(32.50),
  ); //verifica o índice do elemento, se não encontrar retorna -1
  print(gasto.isEmpty); //verifica se a lista está vazia

  var total = 0.0;
  for (var valor in gasto) {
    total += valor;
  }
  print(total);

  gasto.sort(); //ordena a lista crescente
  print(gasto);
  gasto.sort(
    (a, b) => b.compareTo(a),
  ); //ordena a lista decrescente(o contrario  fica crecente)
  print(gasto);

  final doisMaiores = gasto.sublist(0, 2);//pega os dois primeiros elementos da lista
  print(doisMaiores);
}
