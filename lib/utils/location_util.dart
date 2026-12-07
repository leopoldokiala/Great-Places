import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class LocationUtil {
  static Future<String> getAddressFrom(LatLng position) async {
    final url = Uri.https('nominatim.openstreetmap.org', '/reverse', {
      'format': 'jsonv2',
      'lat': '${position.latitude}',
      'lon': '${position.longitude}',
    });

    final response = await http.get(
      url,
      // O Nominatim exige um User-Agent que identifique o app
      headers: {'User-Agent': 'com.example.great_places'},
    );

    if (response.statusCode != 200) return 'Endereço não encontrado';

    final data = json.decode(response.body);
    // display_name é o endereço completo em texto
    return data['display_name']?.toString() ?? 'Endereço não encontrado';
  }
}
