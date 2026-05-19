import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/models/app_models.dart';
import 'package:deshexplorer/shared/place_card.dart';
import 'package:deshexplorer/shared/payment_success_dialog.dart';

class TouristPlaceDetails extends StatefulWidget {
  final String placeId;
  const TouristPlaceDetails({Key? key, required this.placeId}) : super(key: key);

  @override
  State<TouristPlaceDetails> createState() => _TouristPlaceDetailsState();
}

class _TouristPlaceDetailsState extends State<TouristPlaceDetails> {
  late final place = MockData.touristPlaces.firstWhere((p) => p.id == widget.placeId);
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    isFavorite = MockData.currentUser.favorites.contains(widget.placeId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: place.color, child: Center(child: Icon(Icons.place, size: 100, color: Colors.white.withOpacity(0.5)))),
              title: Text(place.name, style: const TextStyle(fontSize: 16)),
            ),
            actions: [
              IconButton(icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : Colors.white), onPressed: () => setState(() => isFavorite = !isFavorite)),
              IconButton(icon: const Icon(Icons.share), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text(place.division, style: TextStyle(color: Theme.of(context).primaryColor))),
                  const SizedBox(width: 8),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.amber.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text('${place.rating} ★', style: const TextStyle(color: Colors.amber))),
                ]),
                const SizedBox(height: 16),
                Text(place.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(children: [Icon(Icons.location_on, size: 16, color: Colors.grey), const SizedBox(width: 4), Text('${place.district}, ${place.division}', style: const TextStyle(color: Colors.grey))]),
                const SizedBox(height: 16),
                const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(place.description),
                const SizedBox(height: 16),
                const Text('History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(place.history),
                const SizedBox(height: 16),
                const Text('Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _infoRow('Entry Fee', '৳${place.entryFee}'),
                _infoRow('Opening Hours', place.openingHours),
                _infoRow('Best Time to Visit', 'October to March'),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _showBookingDialog(context), child: const Text('Book Ticket'))),
                const SizedBox(height: 16),
                SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HotelBookingPage())), child: const Text('Book Hotel'))),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)), Expanded(child: Text(value))]));

  void _showBookingDialog(BuildContext context) {
    int tickets = 1;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: Text('Book ${place.name}'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Number of tickets:'),
              Row(children: [
                IconButton(onPressed: () => setState(() { if (tickets > 1) tickets--; }), icon: const Icon(Icons.remove)),
                Text('$tickets', style: const TextStyle(fontSize: 18)),
                IconButton(onPressed: () => setState(() => tickets++), icon: const Icon(Icons.add)),
              ]),
            ]),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Total:'),
              Text('৳${place.entryFee * tickets}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ]),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(onPressed: () {
              Navigator.pop(context);
              showDialog(context: context, builder: (_) => const PaymentSuccessDialog());
            }, child: const Text('Confirm Booking')),
          ],
        );
      }),
    );
  }
}

class HotelBookingPage extends StatefulWidget {
  const HotelBookingPage({Key? key}) : super(key: key);

  @override
  State<HotelBookingPage> createState() => _HotelBookingPageState();
}

class _HotelBookingPageState extends State<HotelBookingPage> {
  Hotel? _selectedHotel;
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _rooms = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Hotel'), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: MockData.hotels.length,
              itemBuilder: (context, index) {
                final hotel = MockData.hotels[index];
                final isSelected = _selectedHotel?.id == hotel.id;
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: isSelected ? BorderSide(color: Theme.of(context).primaryColor, width: 2) : BorderSide.none),
                  child: RadioListTile<Hotel>(
                    value: hotel,
                    groupValue: _selectedHotel,
                    onChanged: (value) => setState(() => _selectedHotel = value),
                    title: Text(hotel.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${hotel.location} • ⭐ ${hotel.rating}'),
                      Text('৳${hotel.pricePerNight}/night', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                    ]),
                    secondary: Container(width: 60, height: 60, decoration: BoxDecoration(color: hotel.color, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.hotel, color: Colors.white)),
                  ),
                );
              },
            ),
          ),
          if (_selectedHotel != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)]),
              child: Column(children: [
                Row(children: [
                  Expanded(child: _buildDatePicker('Check-in', _checkIn, (date) => setState(() => _checkIn = date))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDatePicker('Check-out', _checkOut, (date) => setState(() => _checkOut = date))),
                ]),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Rooms:'),
                  Row(children: [
                    IconButton(onPressed: () { if (_rooms > 1) setState(() => _rooms--); }, icon: const Icon(Icons.remove)),
                    Text('$_rooms'),
                    IconButton(onPressed: () => setState(() => _rooms++), icon: const Icon(Icons.add)),
                  ]),
                ]),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Total Price:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('৳${_calculateTotalPrice()}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                ]),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _checkIn == null || _checkOut == null ? null : () {
                    showDialog(context: context, builder: (_) => const PaymentSuccessDialog());
                  },
                  child: const Text('Confirm Booking'),
                ),
              ]),
            ),
        ],
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? date, Function(DateTime) onSelected) {
    return GestureDetector(
      onTap: () async {
        final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
        if (d != null) onSelected(d);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
        child: Column(children: [Text(label), const SizedBox(height: 4), Text(date != null ? DateFormat('MMM dd').format(date) : 'Select', style: const TextStyle(fontWeight: FontWeight.bold))]),
      ),
    );
  }

  int _calculateTotalPrice() {
    if (_selectedHotel == null || _checkIn == null || _checkOut == null) return 0;
    final nights = _checkOut!.difference(_checkIn!).inDays;
    return _selectedHotel!.pricePerNight * nights * _rooms;
  }
}

class DivisionPage extends StatelessWidget {
  final String division;
  const DivisionPage({Key? key, required this.division}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final districts = MockData.districts[division] ?? [];
    return Scaffold(
      appBar: AppBar(title: Text(division), backgroundColor: Colors.transparent),
      body: Column(children: [
        Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])),
          child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(division, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 8), const Text('Discover amazing places', style: TextStyle(color: Colors.white70))])),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: districts.length,
            itemBuilder: (context, index) => Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                title: Text(districts[index]),
                subtitle: const Text('Tourist places available'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DistrictExplorer(district: districts[index]))),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class DistrictExplorer extends StatelessWidget {
  final String district;
  const DistrictExplorer({Key? key, required this.district}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final places = MockData.touristPlaces.where((p) => p.district == district).toList();
    return Scaffold(
      appBar: AppBar(title: Text(district)),
      body: places.isEmpty
          ? const Center(child: Text('No tourist places found'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: places.length,
              itemBuilder: (context, index) => PlaceCard(
                place: places[index],
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TouristPlaceDetails(placeId: places[index].id))),
              ),
            ),
    );
  }
}
