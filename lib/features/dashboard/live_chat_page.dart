import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/models/app_models.dart';

class LiveChatPage extends StatefulWidget {
  const LiveChatPage({Key? key}) : super(key: key);

  @override
  State<LiveChatPage> createState() => _LiveChatPageState();
}

class _LiveChatPageState extends State<LiveChatPage> {
  final TextEditingController _messageController = TextEditingController();
  List<Message> _messages = List.from(MockData.messages);
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(Message(
        id: DateTime.now().toString(),
        sender: 'Me',
        message: _messageController.text.trim(),
        time: DateTime.now(),
        isMe: true,
      ));
      _messageController.clear();
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _messages.add(Message(
          id: DateTime.now().toString(),
          sender: 'Support Team',
          message: 'Thank you for your message. Our team will respond shortly.',
          time: DateTime.now(),
          isMe: false,
        ));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Chat Support'), backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: msg.isMe ? Theme.of(context).primaryColor : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(msg.message, style: TextStyle(color: msg.isMe ? Colors.white : Colors.black)),
                      const SizedBox(height: 4),
                      Text(DateFormat('hh:mm a').format(msg.time), style: TextStyle(fontSize: 10, color: msg.isMe ? Colors.white70 : Colors.grey.shade600)),
                    ]),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)]),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(hintText: 'Type a message...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none), filled: true, fillColor: Colors.grey.shade100),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(backgroundColor: Theme.of(context).primaryColor, child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _sendMessage)),
            ]),
          ),
        ],
      ),
    );
  }
}
