import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'table_controller.dart';
import 'table_state.dart';
import 'widgets.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TableController controller = Get.find<TableController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas'),
      ),
      body: ValueListenableBuilder<TableState>(
        valueListenable: controller.tableStateNotifier,
        builder: (context, estado, __) {
          return Column(
            children: [
              _BarraDeAcoes(estado: estado, controller: controller),
              Expanded(child: _Conteudo(estado: estado)),
            ],
          );
        },
      ),
      bottomNavigationBar: ValueListenableBuilder<TableState>(
        valueListenable: controller.tableStateNotifier,
        builder: (context, estado, __) {
          return NewNavBar(
            tipoSelecionado: estado.itemType,
            onTipoSelecionado: controller.carregarPorTipo,
          );
        },
      ),
    );
  }
}

class _BarraDeAcoes extends StatelessWidget {
  final TableState estado;
  final TableController controller;

  const _BarraDeAcoes({required this.estado, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final propriedadeAlfabetica = estado.itemType.propertyNames.first;
    final ordenandoAlfabeticamente =
        estado.sortProperty == propriedadeAlfabetica;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
      child: Row(
        children: [
          Chip(
            label: Text(estado.itemType.titulo),
            avatar: Icon(
              Icons.category_outlined,
              size: 18,
              color: colorScheme.onSecondaryContainer,
            ),
            backgroundColor: colorScheme.secondaryContainer,
            side: BorderSide.none,
          ),
          const Spacer(),
          IconButton(
            tooltip: 'Ordenar A-Z',
            isSelected: ordenandoAlfabeticamente,
            selectedIcon: Icon(
              estado.ascending
                  ? Icons.sort_by_alpha
                  : Icons.sort_by_alpha_outlined,
              color: colorScheme.primary,
            ),
            icon: const Icon(Icons.sort_by_alpha_outlined),
            onPressed: estado.items.isEmpty
                ? null
                : () => controller.ordenarPor(propriedadeAlfabetica),
          ),
          IconButton(
            tooltip: 'Desfazer',
            icon: const Icon(Icons.undo),
            onPressed: estado.podeDesfazer ? controller.desfazer : null,
          ),
          IconButton(
            tooltip: 'Refazer',
            icon: const Icon(Icons.redo),
            onPressed: estado.podeRefazer ? controller.refazer : null,
          ),
        ],
      ),
    );
  }
}

class _Conteudo extends StatelessWidget {
  final TableState estado;

  const _Conteudo({required this.estado});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (estado.status) {
      case TableStatus.idle:
      case TableStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case TableStatus.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                size: 48,
                color: colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                'Não foi possível carregar os dados.',
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        );
      case TableStatus.ready:
        final controller = Get.find<TableController>();
        return DataTableWidget(
          items: estado.items,
          columnNames: estado.itemType.columnNames,
          propertyNames: estado.itemType.propertyNames,
          sortProperty: estado.sortProperty,
          ascending: estado.ascending,
          onColumnTap: controller.ordenarPor,
        );
    }
  }
}
