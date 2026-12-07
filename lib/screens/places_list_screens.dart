import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/great_places.dart';
import '../utils/app_routes.dart';

class PlacesListScreens extends StatelessWidget {
  const PlacesListScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meus Lugares'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.placeForm);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: FutureBuilder(
        future: Provider.of<GreatPlaces>(context, listen: false).loadPlaces(),
        builder: (context, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting
            ? Center(
                child: CircularProgressIndicator(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
              )
            : Consumer<GreatPlaces>(
                child: Center(child: Text('Nenhum local cadastrado!')),
                builder: (context, greatPlaces, ch) =>
                    greatPlaces.itemsCount == 0
                    ? ch!
                    : ListView.builder(
                        itemCount: greatPlaces.itemsCount,
                        itemBuilder: (context, index) {
                          final place = greatPlaces.itemByIndex(index);
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: FileImage(place.image),
                            ),
                            title: Text(place.title),
                            subtitle: Text(
                              place.location?.address ?? 'Sem endereço',
                            ),
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.placeDetail,
                                arguments: greatPlaces.itemByIndex(index),
                              );
                            },
                          );
                        },
                      ),
              ),
      ),
    );
  }
}
