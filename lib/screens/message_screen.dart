import 'package:flutter/material.dart';
import '../widgets/chat_tile.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

     appBar: AppBar(
  elevation: 0,
  backgroundColor: Colors.white,
  centerTitle: true,

  leading: Padding(
    padding: const EdgeInsets.only(left: 18),
    child: Center(
      child: Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(
          color: Colors.green,
          shape: BoxShape.circle,
        ),
      ),
    ),
  ),

  title: const Text(
    "Messages",
    style: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: 28,
    ),
  ),

  actions: [
    IconButton(
      onPressed: () {},
      icon: const Icon(
        Icons.edit,
        color: Colors.black,
      ),
    ),
  ],
),
      body: Column(
        children: [

        

      
    
          const SizedBox(height: 10),

          // Chats
          const Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  ChatTile(
                    name: "Sex check-in",
                    message: "This is now a better time to chat?, Lets pick-up from where we left off👉",
                    time: "2m",
                    image:
                    "https://i.pravokoklklo[ioatar.cc/150?=1",
                    unread: true,
                  ),

                
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StoryAvatar extends StatelessWidget {
  final String image;
  final String name;

  const StoryAvatar({
    super.key,
    required this.image,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(image),
          ),

          const SizedBox(height: 6),

          Text(
            name,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}