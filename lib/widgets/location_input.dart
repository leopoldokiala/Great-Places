import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:great_places/screens/map_screen.dart';
import 'package:great_places/widgets/location_preview.dart';
import 'package:latlong2/latlong.dart';

class LocationInput extends StatefulWidget {
  final void Function(LatLng position) onSelectPosition;
  const LocationInput(this.onSelectPosition, {super.key});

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
      _updatePosition(LatLng(pos.latitude, pos.longitude));
    } catch (e) {
      debugPrint('Erro ao obter localização: $e');
      _showMessage('Não foi possível obter a localização.');
    }
  }

  Future<void> _selectOnMap() async {
    final LatLng? selectedPosition = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => const MapScreen(),
      ),
    );

    if (selectedPosition == null) return;
    if (!mounted) return;

    _updatePosition(selectedPosition);
  }

  void _updatePosition(LatLng position) {
    setState(() => _position = position); // atualiza o preview
    widget.onSelectPosition(position); // avisa o formulário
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
              : LocationPreview(
                  key: ValueKey(_position),
                  latitude: _position!.latitude,
                  longitude: _position!.longitude,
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
              onPressed: _selectOnMap,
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
