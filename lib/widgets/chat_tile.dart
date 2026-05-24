import 'package:flutter/material.dart';

class ChatTile extends StatelessWidget {

  final String name;
  final String message;
  final String time;
  final String image;
  final bool unread;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.image,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),

      leading: CircleAvatar(
        radius: 28,
        backgroundColor: Color.fromARGB(255, 238, 86, 137),
      ),

      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),

      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 8),

          if (unread)
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 238, 86, 137),
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}