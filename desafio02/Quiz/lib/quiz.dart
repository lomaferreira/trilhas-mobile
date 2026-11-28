final List< String> perguntas = [
  'Qual é o nome da protagonista do livro?',
  'Em qual distrito a protagonista mora?',
  'Por que a protagonista se voluntaria para os Jogos Vorazes?',
  'Qual é a habilidade mais conhecida da protagonista?',
  'Qual é o nome do parceiro de distrito da protagonista nos primeiros Jogos?',
  'Qual é o nome do presidente de Panem durante a maior parte da trilogia?'];
  
final Map<int, List<String>> alternativas = {
  0: ['Katniss Everdeen', 'Primrose Mellark', 'Katniss Hawthorne','Johanna Everdeen' ],
  1: ['District 12', 'District 13', 'District 14', 'District 11'],
  2: ['Para ganhar dinheiro', 'Para se tornar famosa', 'Para salvar sua irmã', 'Para se vingar do Presidente'],
  3: ['Espada','Arco e flecha', 'Magia', 'Força física'],
  4: ['Gale Hawthorne', 'Haymitch Abernathy','Peeta Mellark', 'Effie Trinket'],
  5: [ 'President Coin', 'President Plutarch', 'President Seneca', 'President Snow']
};

final Map<int, String> respostas = {
  0: 'Katniss Everdeen',
  1: 'District 12',
  2: 'Para salvar sua irmã',
  3: 'Arco e flecha',
  4: 'Peeta Mellark',
  5: 'President Snow'
};

bool verificarRespostas( String resp, int idPegunta) {
  if (resp.isEmpty){
    return false;
  }

  return  respostas[idPegunta] == resp;
}

int qtPerguntas(){
  return perguntas.length;
}

String mostrarPerguntas(int id){
  return perguntas[id];
}

List<String> mostrarAlternativas(int id){
  if(alternativas[id] == null){
    return [];
  }else{
    return alternativas[id]!;
  }
}

String mostrarResposta(int id){
  if(respostas[id] == null){
    return '';
  }else{
    return respostas[id]!;
  }
}





