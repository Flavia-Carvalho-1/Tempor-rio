
abstract class ItemModel {
  List<String> get columnNames;
  List<String> get propertyNames;

  dynamic getValue(String propriedade);
}

class Beauty extends ItemModel {
  final String title;
  final String brand;
  final num price;

  Beauty({required this.title, required this.brand, required this.price});

  factory Beauty.fromJson(Map<String, dynamic> json) => Beauty(
        title: json['title']?.toString() ?? '',
        brand: json['brand']?.toString() ?? '-',
        price: (json['price'] is num)
            ? json['price'] as num
            : num.tryParse('${json['price']}') ?? 0,
      );

  @override
  List<String> get columnNames => const ['Produto', 'Marca', 'Preço (US\$)'];

  @override
  List<String> get propertyNames => const ['title', 'brand', 'price'];

  @override
  dynamic getValue(String propriedade) {
    switch (propriedade) {
      case 'title':
        return title;
      case 'brand':
        return brand;
      case 'price':
        return price;
      default:
        return null;
    }
  }
}

class Car extends ItemModel {
  final String title;
  final String brand;
  final num price;

  Car({required this.title, required this.brand, required this.price});

  factory Car.fromJson(Map<String, dynamic> json) => Car(
        title: json['title']?.toString() ?? '',
        brand: json['brand']?.toString() ?? '-',
        price: (json['price'] is num)
            ? json['price'] as num
            : num.tryParse('${json['price']}') ?? 0,
      );

  @override
  List<String> get columnNames => const ['Modelo', 'Marca', 'Preço (US\$)'];

  @override
  List<String> get propertyNames => const ['title', 'brand', 'price'];

  @override
  dynamic getValue(String propriedade) {
    switch (propriedade) {
      case 'title':
        return title;
      case 'brand':
        return brand;
      case 'price':
        return price;
      default:
        return null;
    }
  }
}

class Recipe extends ItemModel {
  final String name;
  final String cuisine;
  final String difficulty;
  final num rating;

  Recipe({
    required this.name,
    required this.cuisine,
    required this.difficulty,
    required this.rating,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
        name: json['name']?.toString() ?? '',
        cuisine: json['cuisine']?.toString() ?? '-',
        difficulty: json['difficulty']?.toString() ?? '-',
        rating: (json['rating'] is num)
            ? json['rating'] as num
            : num.tryParse('${json['rating']}') ?? 0,
      );

  @override
  List<String> get columnNames =>
      const ['Receita', 'Culinária', 'Dificuldade', 'Avaliação'];

  @override
  List<String> get propertyNames =>
      const ['name', 'cuisine', 'difficulty', 'rating'];

  @override
  dynamic getValue(String propriedade) {
    switch (propriedade) {
      case 'name':
        return name;
      case 'cuisine':
        return cuisine;
      case 'difficulty':
        return difficulty;
      case 'rating':
        return rating;
      default:
        return null;
    }
  }
}
