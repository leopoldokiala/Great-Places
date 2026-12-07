import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Mostra um mapa pequeno e travado (sem gestos) com um pin no local.
class LocationPreview extends StatelessWidget {
  final double latitude;
  final double longitude;

  const LocationPreview({
    required this.latitude,
    required this.longitude,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Junta latitude e longitude num único objeto LatLng
    final position = LatLng(latitude, longitude);

    return SizedBox(
      height: 170,
      width: double.infinity,
      child: FlutterMap(
        options: MapOptions(
          // Centro inicial do mapa
          initialCenter: position,
          initialZoom: 15,
          // Desliga arrastar, zoom etc. (o mapa vira uma "imagem")
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.none,
          ),
        ),
        children: [
          // 1ª camada: o desenho do mapa (OpenStreetMap)
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.great_places',
          ),
          // 2ª camada: o pin vermelho por cima do mapa
          MarkerLayer(
            markers: [
              Marker(
                point: position,
                width: 40,
                height: 40,
                child: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
