import 'item_type.dart';
import 'models.dart';

enum TableStatus { idle, loading, ready, error }

class TableState {
  final TableStatus status;
  final ItemType itemType;
  final List<ItemModel> items;
  final String sortProperty;
  final bool ascending;
  final bool podeDesfazer;
  final bool podeRefazer;

  const TableState({
    required this.status,
    required this.itemType,
    required this.items,
    required this.sortProperty,
    required this.ascending,
    this.podeDesfazer = false,
    this.podeRefazer = false,
  });

  factory TableState.inicial() => const TableState(
        status: TableStatus.idle,
        itemType: ItemType.beleza,
        items: [],
        sortProperty: '',
        ascending: true,
      );

  TableState copyWith({
    TableStatus? status,
    ItemType? itemType,
    List<ItemModel>? items,
    String? sortProperty,
    bool? ascending,
    bool? podeDesfazer,
    bool? podeRefazer,
  }) {
    return TableState(
      status: status ?? this.status,
      itemType: itemType ?? this.itemType,
      items: items ?? this.items,
      sortProperty: sortProperty ?? this.sortProperty,
      ascending: ascending ?? this.ascending,
      podeDesfazer: podeDesfazer ?? this.podeDesfazer,
      podeRefazer: podeRefazer ?? this.podeRefazer,
    );
  }
}
