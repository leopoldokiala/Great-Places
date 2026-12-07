import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:great_places/utils/db_utils.dart';

import '../models/place.dart';

/// Provider que gerencia a lista de lugares do app.
class GreatPlaces with ChangeNotifier {
  // Lista privada de lugares (só esta classe mexe diretamente nela)
  List<Place> _items = [];

  /// Busca os lugares salvos no banco e atualiza a lista.
  Future<void> loadPlaces() async {
    // Pega todos os registros da tabela 'places'
    final dataList = await DbUtils.getData('places');

    // Converte cada registro do banco em um objeto Place
    _items = dataList
        .map(
          (item) => Place(
            id: item['id'],
            title: item['title'],
            location: null,
            image: File(item['image']),
          ),
        )
        .toList();

    // Avisa a tela que os dados mudaram
    notifyListeners();
  }

  /// Retorna uma cópia da lista (evita alterações externas na original).
  List<Place> get items {
    return [..._items];
  }

  /// Retorna a quantidade de lugares salvos.
  int get itemsCount {
    return _items.length;
  }

  /// Retorna o lugar que está na posição [index].
  Place itemByIndex(int index) {
    return _items[index];
  }

  /// Cria um novo lugar, salva na lista e no banco de dados.
  void addPlace(String title, File image) {
    // Monta o novo lugar com um id aleatório
    final newPlace = Place(
      id: Random().nextDouble().toString(),
      title: title,
      location: null,
      image: image,
    );

    // Adiciona na lista em memória
    _items.add(newPlace);

    // Salva no banco (da imagem, guarda só o caminho do arquivo)
    DbUtils.insert('places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.image.path,
    });

    // Avisa a tela que os dados mudaram
    notifyListeners();
  }
}
