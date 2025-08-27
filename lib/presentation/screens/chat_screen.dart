import 'package:flutter/material.dart';
import 'package:flutter_telegram/presentation/screens/profile_detail_screen.dart';

class ChatScreen extends StatefulWidget {
  final String name;
  final String profilePic;

  const ChatScreen({
    super.key,
    required this.name,
    required this.profilePic,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  bool isMuted = false;

  // Yeh alag-alag chats ka data h
  final Map<String, List<Map<String, String>>> allChats = {
    "Alice": [
      {"sender": "Alice", "text": "Hey! How are you?"},
      {"sender": "Me", "text": "I'm good, thanks!"},
      {"sender": "Alice", "image": "assets/sample_image.jpg"}, // 👈 Alice ne image bheji
    ],
    "Bob": [
      {"sender": "Brother", "text": "Oye, kahan ho?"},
      {"sender": "Me", "text": "Ghar pe hoon."},
    ],
    "Charlie": [
      {"sender": "Mom", "text": "Beta khana kha liya?"},
      {"sender": "Me", "text": "Haan maa ❤️"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    // Jis user ka chat open kiya uske messages lo
    List<Map<String, String>> messages = allChats[widget.name] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                // 👇 yaha navigate karega ProfileDetailPage pe
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileDetailPage(
                      name: widget.name,
                      profilePic: widget.profilePic,
                    ),
                  ),
                );
              },
              child: CircleAvatar(
                backgroundImage: AssetImage(widget.profilePic),
              ),
            ),
            const SizedBox(width: 10),
            Text(widget.name),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isMe = msg['sender'] == 'Me';

                // Agar message me "image" key h toh image dikhado
                if (msg.containsKey("image")) {
                  return Align(
                    alignment:
                        isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      child: Image.asset(
                        msg['image']!,
                        width: 200,
                      ),
                    ),
                  );
                }

                // Normal text message
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Card(
                    color: isMe ? Colors.blue : Colors.grey[300],
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        msg['text']!,
                        style: TextStyle(
                            color: isMe ? Colors.white : Colors.black),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
