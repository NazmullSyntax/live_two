import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:deshexplorer/data/mock_data.dart';

class BookingHistoryPage extends StatelessWidget {
  const BookingHistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.bookings.length,
        itemBuilder: (context, index) {
          final booking = MockData.bookings[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              title: Text(booking.title),
              subtitle: Text('${booking.type} • ${DateFormat('MMM dd, yyyy').format(booking.date)}'),
              trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('৳${booking.amount}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), margin: const EdgeInsets.only(top: 4), decoration: BoxDecoration(color: booking.status == 'Confirmed' ? Colors.green : Colors.orange, borderRadius: BorderRadius.circular(8)), child: Text(booking.status, style: const TextStyle(color: Colors.white, fontSize: 10))),
              ]),
            ),
          );
        },
      ),
    );
  }
}
