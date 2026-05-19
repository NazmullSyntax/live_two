import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:deshexplorer/data/mock_data.dart';

class EmergencyInfo extends StatelessWidget {
  const EmergencyInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Support'), backgroundColor: Colors.red),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              const Row(children: [Icon(Icons.emergency, color: Colors.red), SizedBox(width: 8), Text('Emergency Contacts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
              ...MockData.emergencyContacts.entries.map((entry) => ListTile(
                leading: CircleAvatar(backgroundColor: Colors.red, child: Text(entry.key[0])),
                title: Text(entry.key),
                subtitle: Text(entry.value),
                trailing: IconButton(icon: const Icon(Icons.call, color: Colors.green), onPressed: () => launchUrl(Uri(scheme: 'tel', path: entry.value))),
              )),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              const Text('Safety Tips', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ...['Travel in groups', 'Keep emergency cash', 'Keep phone charged', 'Share location with family', 'Carry first aid kit'].map((tip) => Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [const Icon(Icons.check_circle, color: Colors.green), const SizedBox(width: 12), Expanded(child: Text(tip))]))),
            ]),
          ),
        ),
      ]),
    );
  }
}
