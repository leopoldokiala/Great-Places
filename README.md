# great_places (Meus Lugares)

App Flutter para registar lugares com título, fotografia e localização, e consultá-los depois com morada e mapa. Projecto de aprendizagem.

## Funcionalidades
- Adicionar um lugar com fotografia tirada pela câmara
- Usar a localização actual (GPS) ou escolher um ponto no mapa
- Listar os lugares e ver os detalhes
- Guardar os dados no próprio dispositivo

## Tecnologias
- Flutter e Dart
- Provider (gestão de estado)
- sqflite (base de dados local)
- flutter_map com OpenStreetMap, e Nominatim para moradas (sem chave de API)
- image_picker e geolocator

## Como executar
Requer Flutter 3.47.0 ou superior. Plataformas alvo: Android e iOS.

flutter pub get
flutter run

## Próximos(futuros) passos
- Editar e apagar lugares
- Escolher fotografia da galeria
- Pesquisar por título
- Adicionar testes