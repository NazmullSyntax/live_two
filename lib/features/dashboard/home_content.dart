import 'package:flutter/material.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/features/place/place_details.dart';
import 'package:deshexplorer/features/place/place_widgets.dart';
import 'package:deshexplorer/shared/place_card.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          floating: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('DeshExplorer'),
            background: Container(
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])),
              child: const Center(child: Icon(Icons.explore, size: 80, color: Colors.white)),
            ),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.search), onPressed: () => showSearch(context: context, delegate: PlaceSearchDelegate())),
            IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hello, Traveler!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Where would you like to go today?', style: TextStyle(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () => showSearch(context: context, delegate: PlaceSearchDelegate()),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [Icon(Icons.search, color: Colors.grey.shade600), const SizedBox(width: 12), Text('Search tourist places...', style: TextStyle(color: Colors.grey.shade600))]),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Historical', 'Beach', 'Hill', 'Forest', 'Island', 'Cultural'].map((cat) => Container(
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: [
                          Container(width: 60, height: 60, decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(30)), child: Icon(_getCategoryIcon(cat), color: Theme.of(context).primaryColor)),
                          const SizedBox(height: 8),
                          Text(cat, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    )).toList(),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Featured Destinations', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.touristPlaces.length,
                    itemBuilder: (context, index) => Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: MockData.touristPlaces[index].color),
                      child: Stack(
                        children: [
                          Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.7)]))),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(MockData.touristPlaces[index].name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(MockData.touristPlaces[index].district, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                const SizedBox(height: 4),
                                Row(children: [const Icon(Icons.star, size: 12, color: Colors.amber), const SizedBox(width: 4), Text('${MockData.touristPlaces[index].rating}', style: const TextStyle(color: Colors.white70, fontSize: 12))]),
                              ]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Popular Places', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12),
                  itemCount: 6,
                  itemBuilder: (context, index) => PlaceCard(
                    place: MockData.touristPlaces[index],
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: MockData.touristPlaces[index].id))),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Historical':
        return Icons.history;
      case 'Beach':
        return Icons.beach_access;
      case 'Hill':
        return Icons.terrain;
      case 'Forest':
        return Icons.park;
      case 'Island':
        return Icons.landscape;
      default:
        return Icons.museum;
    }
  }
}
