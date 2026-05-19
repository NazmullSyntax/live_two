import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _offlineMode = true;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(children: [
        _section('Appearance', [SwitchListTile(title: const Text('Dark Mode'), value: false, onChanged: (v) {}, secondary: const Icon(Icons.dark_mode))]),
        _section('Language', [
          ListTile(
            title: const Text('App Language'),
            subtitle: Text(_language),
            leading: const Icon(Icons.language),
            trailing: DropdownButton<String>(
              value: _language,
              items: const [
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'Bangla', child: Text('বাংলা')),
              ],
              onChanged: (v) => setState(() => _language = v!),
            ),
          ),
        ]),
        _section('Preferences', [
          SwitchListTile(title: const Text('Push Notifications'), value: _notifications, onChanged: (v) => setState(() => _notifications = v), secondary: const Icon(Icons.notifications)),
          SwitchListTile(title: const Text('Offline Mode'), value: _offlineMode, onChanged: (v) => setState(() => _offlineMode = v), secondary: const Icon(Icons.offline_bolt)),
        ]),
        _section('About', [
          ListTile(title: const Text('Privacy Policy'), leading: const Icon(Icons.privacy_tip), onTap: () => _showDialog('Privacy Policy', 'Your privacy is important to us. We collect necessary information to provide our services.')),
          ListTile(title: const Text('Terms of Service'), leading: const Icon(Icons.description), onTap: () => _showDialog('Terms of Service', 'By using DeshExplorer, you agree to our terms of service.')),
          const ListTile(title: Text('Version'), subtitle: Text('1.0.0'), leading: Icon(Icons.info)),
        ]),
      ]),
    );
  }

  Widget _section(String title, List<Widget> children) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey))),
    Card(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: Column(children: children)),
  ]);

  void _showDialog(String title, String content) {
    showDialog(context: context, builder: (context) => AlertDialog(title: Text(title), content: Text(content), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))]));
  }
}
