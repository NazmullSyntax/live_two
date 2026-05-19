import 'package:flutter/material.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/features/place/place_details.dart';
import 'package:deshexplorer/shared/place_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favorites = MockData.touristPlaces.where((p) => MockData.currentUser.favorites.contains(p.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites'), backgroundColor: Colors.transparent),
      body: favorites.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: favorites.length,
              itemBuilder: (context, index) => PlaceCard(
                place: favorites[index],
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: favorites[index].id))),
              ),
            ),
    );
  }
}
