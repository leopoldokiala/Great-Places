import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key});

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  LatLng? _position;

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _getCurrentUserLocation() async {
    try {
      // 1. O GPS do aparelho está ligado?
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showMessage('Ative a localização do aparelho.');
        return;
      }

      // 2. O app tem permissão?
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showMessage('Permissão de localização negada.');
        return;
      }

      // 3. Pega a posição
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 15),
        ),
      );

      if (!mounted) return;
      setState(() => _position = LatLng(pos.latitude, pos.longitude));
    } catch (e) {
      debugPrint('Erro ao obter localização: $e');
      _showMessage('Não foi possível obter a localização.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 170,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: const Color(0xff9b9595)),
          ),
          child: _position == null
              ? const Text('Localização não informada')
              : FlutterMap(
                  // Chave do widget: quando _position muda, o Flutter recria o mapa.
                  // Sem ela, o mapa não recentraliza, pois initialCenter só vale na criação.
                  key: ValueKey(_position),

                  // Configurações gerais do mapa
                  options: MapOptions(
                    // Ponto onde o mapa abre centrado (latitude e longitude)
                    initialCenter: _position == null
                        ? LatLng(-8.834350, 13.295474)
                        : _position!,

                    // Nível de zoom inicial: 0 = mundo inteiro, 18 = ruas e prédios.
                    // 15 mostra bem um bairro.
                    initialZoom: 15,

                    // Define quais gestos o usuário pode fazer no mapa
                    interactionOptions: const InteractionOptions(
                      // InteractiveFlag.all  -> arrastar, zoom, rotacionar... tudo liberado
                      // InteractiveFlag.none -> mapa travado, só visualização
                      flags: InteractiveFlag.all,
                    ),
                  ),

                  // Camadas do mapa, desenhadas de baixo para cima
                  children: [
                    // 1ª camada: o desenho do mapa em si (ruas, rios, etc.)
                    TileLayer(
                      // Endereço de onde baixar os "azulejos" (pedaços do mapa).
                      // {z} = zoom, {x} e {y} = posição do pedaço
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      // Identifica o seu app para o OpenStreetMap (exigência deles).
                      // Devo usar o mesmo applicationId do build.gradle.
                      userAgentPackageName: 'com.example.great_places',
                    ),

                    // 2ª camada: marcadores desenhados por cima do mapa
                    MarkerLayer(
                      markers: [
                        Marker(
                          // Coordenada onde o marcador fica fixado
                          point: _position!,

                          // Widget exibido no ponto (aqui, um ícone de pin vermelho)
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                    //Ordem das camadas: a lista children é desenhada na ordem. Se o MarkerLayer viesse antes do TileLayer, o pin ficaria escondido atrás do mapa.
                  ],
                ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton.icon(
              onPressed: _getCurrentUserLocation,
              icon: const Icon(Icons.location_on),
              label: Text(
                'Localização atual',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.map),
              label: Text(
                'Selecione no mapa',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
