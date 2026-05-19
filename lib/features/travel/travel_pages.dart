import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:deshexplorer/data/mock_data.dart';

class TravelBlogPage extends StatelessWidget {
  const TravelBlogPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Blog')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.blogPosts.length,
        itemBuilder: (context, index) {
          final blog = MockData.blogPosts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(color: blog['color'], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
                child: Center(child: Icon(Icons.article, size: 60, color: Colors.white.withOpacity(0.5))),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(blog['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('By ${blog['author']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(blog['content'], maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.favorite_border, size: 16),
                    const SizedBox(width: 4),
                    Text('${blog['likes']}'),
                    const SizedBox(width: 16),
                    const Icon(Icons.comment, size: 16),
                    const SizedBox(width: 4),
                    Text('${blog['comments']}'),
                  ]),
                ]),
              ),
            ]),
          );
        },
      ),
    );
  }
}

class TravelJournal extends StatefulWidget {
  const TravelJournal({Key? key}) : super(key: key);

  @override
  State<TravelJournal> createState() => _TravelJournalState();
}

class _TravelJournalState extends State<TravelJournal> {
  List<Map<String, dynamic>> _entries = List.from(MockData.journalEntries);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Journal')),
      body: _entries.isEmpty
          ? const Center(child: Text('No journal entries yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final entry = _entries[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Column(children: [
                    Container(
                      height: 120,
                      width: double.infinity,
                      decoration: BoxDecoration(color: entry['color'], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
                      child: Center(child: Icon(Icons.book, size: 50, color: Colors.white.withOpacity(0.5))),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(entry['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(DateFormat('MMM dd, yyyy').format(entry['date']), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 8),
                        Text(entry['content']),
                      ]),
                    ),
                  ]),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewEntry,
        child: const Icon(Icons.add),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  void _addNewEntry() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Journal Entry'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title'), autofocus: true),
          const SizedBox(height: 12),
          TextField(controller: contentController, decoration: const InputDecoration(labelText: 'Content'), maxLines: 3),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () {
            setState(() {
              _entries.insert(0, {
                'title': titleController.text.isEmpty ? 'New Trip' : titleController.text,
                'content': contentController.text.isEmpty ? 'Amazing experience!' : contentController.text,
                'color': MockData.placeColors[DateTime.now().day % MockData.placeColors.length],
                'date': DateTime.now(),
              });
            });
            Navigator.pop(context);
          }, child: const Text('Save')),
        ],
      ),
    );
  }
}
