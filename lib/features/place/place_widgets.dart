import 'package:flutter/material.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/models/app_models.dart';
import 'package:deshexplorer/features/place/place_details.dart';
import 'package:deshexplorer/shared/payment_success_dialog.dart';

class PlaceSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) => [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];

  @override
  Widget buildLeading(BuildContext context) => IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, ''));

  @override
  Widget buildResults(BuildContext context) => _buildResults();

  @override
  Widget buildSuggestions(BuildContext context) => _buildResults();

  Widget _buildResults() {
    final results = MockData.touristPlaces.where((place) => place.name.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) => ListTile(
        leading: CircleAvatar(backgroundColor: results[index].color, child: const Icon(Icons.place, color: Colors.white)),
        title: Text(results[index].name),
        subtitle: Text(results[index].district),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: results[index].id))),
      ),
    );
  }
}

class DivisionCard extends StatelessWidget {
  final String division;
  const DivisionCard({Key? key, required this.division}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DivisionPage(division: division))),
        borderRadius: BorderRadius.circular(16),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(_getDivisionIcon(division), size: 48, color: Theme.of(context).primaryColor),
          const SizedBox(height: 12),
          Text(division, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        ]),
      ),
    );
  }

  IconData _getDivisionIcon(String division) {
    switch (division) {
      case 'Dhaka':
        return Icons.location_city;
      case 'Chittagong':
        return Icons.terrain;
      case 'Sylhet':
        return Icons.forest;
      case 'Rajshahi':
        return Icons.agriculture;
      case 'Khulna':
        return Icons.park;
      case 'Barisal':
        return Icons.water;
      default:
        return Icons.place;
    }
  }
}

class TransportCard extends StatelessWidget {
  final Map<String, dynamic> transport;
  const TransportCard({Key? key, required this.transport}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: transport['color'].withOpacity(0.2), child: Icon(transport['icon'], color: transport['color'])),
        title: Text('${transport['from']} → ${transport['to']}'),
        subtitle: Text('${transport['type']} • ${transport['duration']} • ${transport['company']}'),
        trailing: Text('৳${transport['price']}', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
        onTap: () => _showBookingDialog(context, transport),
      ),
    );
  }

  void _showBookingDialog(BuildContext context, Map<String, dynamic> transport) {
    int passengers = 1;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: Text('Book ${transport['type']} Ticket'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${transport['from']} to ${transport['to']}'),
              const SizedBox(height: 16),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Passengers:'),
                Row(children: [
                  IconButton(onPressed: () => setState(() { if (passengers > 1) passengers--; }), icon: const Icon(Icons.remove)),
                  Text('$passengers', style: const TextStyle(fontSize: 18)),
                  IconButton(onPressed: () => setState(() => passengers++), icon: const Icon(Icons.add)),
                ]),
              ]),
              const SizedBox(height: 16),
              Text('Total: ৳${transport['price'] * passengers}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(onPressed: () {
              Navigator.pop(context);
              showDialog(context: context, builder: (_) => const PaymentSuccessDialog());
            }, child: const Text('Confirm')),
          ],
        );
      }),
    );
  }
}
