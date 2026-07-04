# Dicas

Aplicativo Flutter que lista itens de três categorias diferentes — **Beleza**,
**Carros** e **Receitas** — buscados em tempo real na API pública
[dummyjson.com](https://dummyjson.com), com ordenação por qualquer coluna e
histórico de **desfazer/refazer** para qualquer ação realizada no app.

## Objetivo

Este projeto foi feito para responder a uma atividade acadêmica cujo foco é
**polimorfismo** em Dart/OOP, aplicado a um cenário prático: uma mesma tela e
um mesmo `DataService`/Controller precisam funcionar com listas de tipos de
dados completamente diferentes (produtos de beleza, carros, receitas), sem
nenhum `if/else` espalhado pelo código para tratar cada tipo separadamente.

A segunda parte do exercício pede um recurso de **desfazer/refazer** (undo/redo)
para qualquer ação do app — trocar de categoria, ordenar por uma coluna,
ordenar alfabeticamente etc. Esse é um assunto clássico de padrões de projeto
(*design patterns*), chamado de **Memento Pattern** (Padrão Memento).

### O que é o Memento Pattern

A ideia do Memento é simples: em vez de tentar "desfazer" uma ação calculando
o que fazer ao contrário (o que seria complicado e diferente para cada tipo de
ação), o programa simplesmente **guarda fotografias completas do estado**
antes de cada mudança. Desfazer é só "voltar para a foto anterior"; refazer é
"avançar para a foto seguinte". É por isso que, no código, existem duas pilhas
(`_pilhaDesfazer` e `_pilhaRefazer`) guardando cópias inteiras do estado da
tela (`TableState`), e não uma lista de "comandos" ou instruções.

> Existe também um padrão parecido e frequentemente citado junto, o **Command
> Pattern**, que guarda *ações* (com um método `executar()` e um `desfazer()`
> próprios) em vez de *fotografias de estado*. Os dois resolvem o mesmo
> problema de formas diferentes; este projeto usa o Memento por ser mais
> direto quando o estado inteiro da tela é pequeno e imutável, como é o caso
> aqui.

## Como o polimorfismo é usado

Em vez de a tela e o `DataService` (aqui, o `TableController`) saberem os
detalhes de cada tipo de item, existe uma classe abstrata `ItemModel`
implementada por três classes concretas: `Beauty`, `Car` e `Recipe`.

```dart
abstract class ItemModel {
  List<String> get columnNames;
  List<String> get propertyNames;
  dynamic getValue(String propriedade);
}
```

Cada subclasse sabe, sozinha:

- como se construir a partir do JSON da API (`fromJson`);
- quais são suas colunas e propriedades;
- como devolver o valor de qualquer propriedade sua (`getValue`), usado tanto
  para **exibir** a célula da tabela quanto para **ordenar** (comparando
  número com número, texto com texto).

Com isso, tanto o `TableController` quanto o `DataTableWidget` (a tabela da
tela) trabalham só com `List<ItemModel>` — nenhum dos dois precisa perguntar
"isso é uma Beauty, um Car ou uma Recipe?" em nenhum momento. Quem decide isso
é um enum "esperto" (`ItemType`), que devolve o parser certo, a URL certa e as
colunas certas para cada categoria:

```dart
ItemModel Function(Map<String, dynamic>) get parser {
  switch (this) {
    case ItemType.beleza:   return Beauty.fromJson;
    case ItemType.carros:   return Car.fromJson;
    case ItemType.receitas: return Recipe.fromJson;
  }
}
```

## Funcionalidades

- **Três categorias** carregadas do dummyjson: Beleza (`/products/category/beauty`),
  Carros (`/products/category/vehicle`) e Receitas (`/recipes`).
- **Ordenação por qualquer coluna** da tabela, tocando no cabeçalho (inverte
  crescente/decrescente ao tocar de novo na mesma coluna).
- **Botão de ordenação alfabética** que ordena sempre pelo nome/título do item,
  qualquer que seja a categoria selecionada.
- **Desfazer / Refazer** universal: funciona tanto para trocas de categoria
  quanto para qualquer ordenação, sempre na ordem em que as ações realmente
  aconteceram.
- **Gerência de estado e rotas com GetX** (`GetxController` + `GetMaterialApp`
  / `GetPage`), com o estado da tabela em si exposto por um
  `ValueNotifier<TableState>`.

## Estrutura do projeto

| Arquivo               | Responsabilidade |
|------------------------|-------------------|
| `models.dart`          | `ItemModel` abstrato e as classes concretas `Beauty`, `Car`, `Recipe` (polimorfismo) |
| `item_type.dart`       | Enum `ItemType`: sabe título, URL, parser e colunas de cada categoria |
| `table_state.dart`     | `TableState`: foto imutável do estado da tela (status, itens, ordenação) |
| `table_controller.dart`| `TableController` (GetX): busca na API, ordena, e mantém as pilhas de desfazer/refazer (Memento) |
| `home_page.dart`       | Tela principal, barra de ações (ordenar A-Z, desfazer, refazer) e navegação entre categorias |
| `widgets.dart`         | `DataTableWidget` (tabela genérica) e `NewNavBar` (navegação inferior) |
| `app_routes.dart`      | Rotas do GetX |
| `main.dart`            | Ponto de entrada, injeção de dependência e tema do app |

## Como rodar

1. Adicione as dependências no `pubspec.yaml`:

   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     http: ^1.2.0
     get: ^4.6.6
   ```

2. Instale as dependências:

   ```bash
   flutter pub get
   ```

3. Rode o app:

   ```bash
   flutter run
   ```

## Créditos de dados

Todos os dados vêm da API pública e gratuita [dummyjson.com](https://dummyjson.com),
sem necessidade de chave de API.
