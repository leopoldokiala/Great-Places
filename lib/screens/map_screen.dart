import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/place.dart';

class MapScreen extends StatefulWidget {
  final PlaceLocation initialLocation;
  final bool isReadOnly;
  const MapScreen({
    this.initialLocation = const PlaceLocation(
      latitude: -8.834350,
      longitude: 13.295474,
    ),
    this.isReadOnly = false,
    super.key,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? _pickedPosition;

  void _selectPosition(LatLng position) {
    setState(() {
      _pickedPosition = position;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Selecione...'),
        actions: [
          if (!widget.isReadOnly && _pickedPosition != null)
            IconButton(
              icon: const Icon(Icons.check),
              // Devolve o ponto escolhido para a tela anterior
              onPressed: _pickedPosition == null
                  ? null
                  : () => Navigator.of(context).pop(_pickedPosition),
            ),
        ],
      ),
      body: FlutterMap(
        options: MapOptions(
          // Centro inicial do mapa (latitude e longitude)
          initialCenter: LatLng(
            widget.initialLocation.latitude,
            widget.initialLocation.longitude,
          ),
          //Nivel do zoom inicial (Quando maior, mais perto)
          initialZoom: 15,
          onTap: widget.isReadOnly
              ? null
              : (tapPosition, point) => _selectPosition(point),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.great_places',
          ),
          if (_pickedPosition != null)
            MarkerLayer(
              markers: [
                Marker(
                  point: _pickedPosition!,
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
