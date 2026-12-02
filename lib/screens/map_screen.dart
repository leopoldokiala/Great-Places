import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/place.dart';

class MapScreen extends StatefulWidget {
  final PlaceLocation initialLocation;
  const MapScreen({
    this.initialLocation = const PlaceLocation(
      latitude: -8.834350,
      longitude: 13.295474,
    ),
    super.key,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Selecione...')),
      body: FlutterMap(
        options: MapOptions(
          // Centro inicial do mapa (latitude e longitude)
          initialCenter: LatLng(
            widget.initialLocation.latitude,
            widget.initialLocation.longitude,
          ),
          //Nivel do zoom inicial (Quando maior, mais perto)
          initialZoom: 15,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.great_places',
          ),
        ],
      ),
    );
  }
}
