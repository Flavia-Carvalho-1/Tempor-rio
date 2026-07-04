import 'models.dart';
enum ItemType {
  beleza,
  carros,
  receitas;

  String get titulo {
    switch (this) {
      case ItemType.beleza:
        return 'Beleza';
      case ItemType.carros:
        return 'Carros';
      case ItemType.receitas:
        return 'Receitas';
    }
  }


  String get chaveLista {
    switch (this) {
      case ItemType.beleza:
      case ItemType.carros:
        return 'products';
      case ItemType.receitas:
        return 'recipes';
    }
  }


  List<String> get columnNames {
    switch (this) {
      case ItemType.beleza:
        return const ['Produto', 'Marca', 'Preço (US\$)'];
      case ItemType.carros:
        return const ['Modelo', 'Marca', 'Preço (US\$)'];
      case ItemType.receitas:
        return const ['Receita', 'Culinária', 'Dificuldade', 'Avaliação'];
    }
  }

  List<String> get propertyNames {
    switch (this) {
      case ItemType.beleza:
      case ItemType.carros:
        return const ['title', 'brand', 'price'];
      case ItemType.receitas:
        return const ['name', 'cuisine', 'difficulty', 'rating'];
    }
  }

  ItemModel Function(Map<String, dynamic>) get parser {
    switch (this) {
      case ItemType.beleza:
        return Beauty.fromJson;
      case ItemType.carros:
        return Car.fromJson;
      case ItemType.receitas:
        return Recipe.fromJson;
    }
  }

  Uri montarUri(int tamanho) {
    switch (this) {
      case ItemType.beleza:
        return Uri.https('dummyjson.com', 'products/category/beauty',
            {'limit': '$tamanho'});
      case ItemType.carros:
        return Uri.https('dummyjson.com', 'products/category/vehicle',
            {'limit': '$tamanho'});
      case ItemType.receitas:
        return Uri.https('dummyjson.com', 'recipes', {'limit': '$tamanho'});
    }
  }
}
