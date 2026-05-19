import 'package:flutter/material.dart';
import 'package:deshexplorer/models/app_models.dart';

class PlaceCard extends StatelessWidget {
  final TouristPlace place;
  final VoidCallback onTap;
  const PlaceCard({Key? key, required this.place, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(color: place.color, borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
              child: Center(child: Icon(Icons.place, size: 50, color: Colors.white.withOpacity(0.5))),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(place.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), maxLines: 1),
                const SizedBox(height: 4),
                Row(children: [const Icon(Icons.star, size: 12, color: Colors.amber), const SizedBox(width: 4), Text('${place.rating}', style: const TextStyle(fontSize: 12)), const SizedBox(width: 8), Icon(Icons.location_on, size: 12, color: Colors.grey), const SizedBox(width: 4), Text(place.district, style: const TextStyle(fontSize: 12, color: Colors.grey))]),
                const SizedBox(height: 4),
                Text('Entry: ৳${place.entryFee}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
