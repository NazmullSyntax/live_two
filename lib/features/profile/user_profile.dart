import 'package:flutter/material.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/features/auth/auth_pages.dart';
import 'package:deshexplorer/features/dashboard/favorites_page.dart';
import 'package:deshexplorer/features/place/place_details.dart';
import 'package:deshexplorer/features/profile/booking_history_page.dart';
import 'package:deshexplorer/features/travel/travel_pages.dart';
import 'package:deshexplorer/features/emergency/emergency_info.dart';
import 'package:deshexplorer/features/profile/settings_page.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)])),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                CircleAvatar(radius: 50, backgroundColor: Colors.white, child: Text(user.name[0].toUpperCase(), style: const TextStyle(fontSize: 40))),
                const SizedBox(height: 12),
                Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 4),
                Text(user.email, style: const TextStyle(color: Colors.white70)),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              Row(children: [
                Expanded(child: _statCard('Trips', '12', Icons.travel_explore, Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _statCard('Bookings', '8', Icons.book_online, Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _statCard('Favorites', '24', Icons.favorite, Colors.red)),
              ]),
              const SizedBox(height: 24),
              const Text('Account Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _menuItem(Icons.bookmark_border, 'My Bookings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingHistoryPage()))),
              _menuItem(Icons.favorite_border, 'Favorites', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesPage()))),
              _menuItem(Icons.book, 'Travel Journal', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TravelJournal()))),
              _menuItem(Icons.article, 'Travel Blog', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TravelBlogPage()))),
              _menuItem(Icons.emergency, 'Emergency Info', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyInfo()))),
              _menuItem(Icons.hotel, 'Hotel Booking', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HotelBookingPage()))),
              _menuItem(Icons.settings, 'Settings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()))),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false), style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Logout')),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) => Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [Icon(icon, color: color, size: 32), const SizedBox(height: 8), Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey))])));

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) => ListTile(leading: Icon(icon), title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: onTap);
}
