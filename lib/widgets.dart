import 'package:flutter/material.dart';
import 'item_type.dart';
import 'models.dart';

class DataTableWidget extends StatelessWidget {
  final List<ItemModel> items;
  final List<String> columnNames;
  final List<String> propertyNames;
  final String sortProperty;
  final bool ascending;
  final void Function(String propriedade) onColumnTap;

  const DataTableWidget({
    super.key,
    required this.items,
    required this.columnNames,
    required this.propertyNames,
    required this.sortProperty,
    required this.ascending,
    required this.onColumnTap,
  });

  @override
  Widget build(BuildContext context) {
    final indiceOrdenado = propertyNames.indexOf(sortProperty);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          sortColumnIndex: indiceOrdenado == -1 ? null : indiceOrdenado,
          sortAscending: ascending,
          headingRowColor: WidgetStatePropertyAll(
            colorScheme.surfaceContainerHigh,
          ),
          columns: List.generate(columnNames.length, (i) {
            return DataColumn(
              label: Text(columnNames[i]),
              onSort: (_, __) => onColumnTap(propertyNames[i]),
            );
          }),
          rows: items.map((item) {
            return DataRow(
              cells: propertyNames
                  .map((prop) => DataCell(Text(item.getValue(prop).toString())))
                  .toList(),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class NewNavBar extends StatelessWidget {
  final ItemType tipoSelecionado;
  final void Function(ItemType tipo) onTipoSelecionado;

  const NewNavBar({
    super.key,
    required this.tipoSelecionado,
    required this.onTipoSelecionado,
  });

  static const _tipos = [ItemType.beleza, ItemType.carros, ItemType.receitas];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: _tipos.indexOf(tipoSelecionado),
      onDestinationSelected: (index) => onTipoSelecionado(_tipos[index]),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.face_retouching_natural_outlined),
          selectedIcon: Icon(Icons.face_retouching_natural),
          label: 'Beleza',
        ),
        NavigationDestination(
          icon: Icon(Icons.directions_car_outlined),
          selectedIcon: Icon(Icons.directions_car),
          label: 'Carros',
        ),
        NavigationDestination(
          icon: Icon(Icons.restaurant_menu_outlined),
          selectedIcon: Icon(Icons.restaurant_menu),
          label: 'Receitas',
        ),
      ],
    );
  }
}
