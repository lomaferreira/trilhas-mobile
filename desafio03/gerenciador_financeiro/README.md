# Gerenciador Financeiro

**Integrantes:** Paloma Ferreira    
**Trilha:** Mobile      
**Projeto:** Meu Bolso em Dia – Gerenciador Financeiro

## Sobre o projeto

O gerenciador financeiro foi desenvolvido em Dart. Com ele, o usuário registra receitas e despesas, consulta as movimentações e acompanha o saldo disponível.

Ao iniciar, o programa exibe uma mensagem de boas-vindas e um menu interativo. O usuário pode cadastrar, consultar, filtrar e remover movimentações e consultar o resumo financeiro, até escolher sair. Cada movimentação possui identificador único, descrição, valor, tipo (receita ou despesa) e categoria.

O resumo financeiro mostra o total de receitas, o total de despesas, o saldo (que pode ser negativo) e os gastos por categoria. Os valores são exibidos em reais, com duas casas decimais. As movimentações ficam guardadas apenas em memória, então os dados são perdidos ao fechar o programa.

### Funcionalidades

- Cadastrar receitas e despesas
- Listar todas as movimentações com seus identificadores
- Filtrar por tipo (receita ou despesa) ou por categoria
- Remover uma movimentação pelo identificador
- Consultar o resumo financeiro, com mensagem de carregamento
- Validar as entradas sem encerrar o programa

### Exemplo de uso

**Cadastro de uma despesa:**

- Tipo: 2 (despesa)
- Descrição: Mercado
- Valor: 320,50
- Categoria: Alimentação

**Resultado na listagem:** `[1] despesa | Mercado | Alimentação | R$ 320,50`

### Validações

- O valor precisa ser numérico, positivo e finito.
- Descrição e categoria não podem ficar vazias.
- Opções inválidas e identificadores inexistentes mostram uma mensagem de erro e o menu continua funcionando.

## Estrutura do projeto

- `bin/gerenciador_financeiro.dart`: função `main`, menu e telas
- `lib/movimentacao.dart`: classe `Movimentacao`
- `lib/servico_financeiro.dart`: classe `ServicoFinanceiro`, com as regras financeiras

## Tecnologias utilizadas

Foi utilizada a linguagem **Dart**, com os seguintes conceitos: classes e objetos, `List`, `Map`, `Future`, `async`, `await`, `Future.delayed` e tratamento de erros com `try/catch`.

## Uso de inteligência artificial

Utilizado IA para tirar dúvidas sobre funções nativas do Dart e como auxílio na criação desta documentação.

O resultado foi verificado executando o programa várias vezes com dados fictícios e entradas inválidas (letras, valores negativos, campos vazios e identificadores inexistentes).

## Como executar

1. Baixe ou clone o projeto.
2. Abra a pasta do projeto no terminal: `cd gerenciador_financeiro`.
3. Execute o comando para rodar o gerenciador:

```bash
dart run
```