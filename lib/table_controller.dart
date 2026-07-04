import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'item_type.dart';
import 'models.dart';
import 'table_state.dart';

class TableController extends GetxController {
  static const _tamanhoPadrao = 20;

  final ValueNotifier<TableState> tableStateNotifier =
      ValueNotifier(TableState.inicial());

  final List<TableState> _pilhaDesfazer = [];
  final List<TableState> _pilhaRefazer = [];

  bool _carregando = false;

  @override
  void onInit() {
    super.onInit();
    carregarPorTipo(ItemType.beleza);
  }

  bool temRequisicaoEmCurso() => _carregando;

  Future<void> carregarPorTipo(ItemType tipo) async {
    if (_carregando) return;
    _carregando = true;

    final estadoAtual = tableStateNotifier.value;
    final mudouTipo = estadoAtual.itemType != tipo;

    if (mudouTipo) {
      tableStateNotifier.value = estadoAtual.copyWith(
        status: TableStatus.loading,
        itemType: tipo,
        items: <ItemModel>[],
      );
    }

    try {
      final uri = tipo.montarUri(_tamanhoPadrao);
      final jsonString = await http.read(uri);
      final decodificado = jsonDecode(jsonString);

      final List<dynamic> lista = decodificado[tipo.chaveLista];

      final itens =
          lista.map((e) => tipo.parser(Map<String, dynamic>.from(e))).toList();

      _emitir(
        TableState(
          status: TableStatus.ready,
          itemType: tipo,
          items: itens,
          sortProperty: '',
          ascending: true,
        ),
        estadoAnterior: estadoAtual,
      );
    } catch (_) {
      _emitir(
        estadoAtual.copyWith(
          status: TableStatus.error,
          itemType: tipo,
          items: <ItemModel>[],
        ),
        registrarHistorico: false,
        estadoAnterior: estadoAtual,
      );
    } finally {
      _carregando = false;
    }
  }

  void ordenarPor(String propriedade) {
    final estadoAtual = tableStateNotifier.value;
    if (estadoAtual.items.isEmpty) return;

    bool crescente = true;
    if (estadoAtual.sortProperty == propriedade) {
      crescente = !estadoAtual.ascending;
    }

    final itensOrdenados = List<ItemModel>.from(estadoAtual.items)
      ..sort((a, b) {
        final va = a.getValue(propriedade);
        final vb = b.getValue(propriedade);
        int comparacao;
        if (va is num && vb is num) {
          comparacao = va.compareTo(vb);
        } else {
          comparacao = va.toString().compareTo(vb.toString());
        }
        return crescente ? comparacao : -comparacao;
      });

    _emitir(
      estadoAtual.copyWith(
        items: itensOrdenados,
        sortProperty: propriedade,
        ascending: crescente,
      ),
      estadoAnterior: estadoAtual,
    );
  }

  void desfazer() {
    if (_pilhaDesfazer.isEmpty) return;
    _pilhaRefazer.add(tableStateNotifier.value);
    final anterior = _pilhaDesfazer.removeLast();
    tableStateNotifier.value = anterior.copyWith(
      podeDesfazer: _pilhaDesfazer.isNotEmpty,
      podeRefazer: _pilhaRefazer.isNotEmpty,
    );
  }

  void refazer() {
    if (_pilhaRefazer.isEmpty) return;
    _pilhaDesfazer.add(tableStateNotifier.value);
    final proximo = _pilhaRefazer.removeLast();
    tableStateNotifier.value = proximo.copyWith(
      podeDesfazer: _pilhaDesfazer.isNotEmpty,
      podeRefazer: _pilhaRefazer.isNotEmpty,
    );
  }

  void _emitir(
    TableState novoEstado, {
    bool registrarHistorico = true,
    required TableState estadoAnterior,
  }) {
    final devoRegistrar =
        registrarHistorico && estadoAnterior.status == TableStatus.ready;

    if (devoRegistrar) {
      _pilhaDesfazer.add(estadoAnterior);
      _pilhaRefazer.clear();
    }

    tableStateNotifier.value = novoEstado.copyWith(
      podeDesfazer: _pilhaDesfazer.isNotEmpty,
      podeRefazer: _pilhaRefazer.isNotEmpty,
    );
  }
}
