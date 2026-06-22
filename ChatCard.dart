import 'package:flutter/material.dart';
import 'ChatDetailPage.dart';

class ChatCard extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final bool isOnline;

  const ChatCard({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.unreadCount,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(

      /// 🔥 NAVIGATE TO CHAT SCREEN
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailPage(name: name),
          ),
        );
      },

      child: Column(
        children: [

          /// 🔥 CHAT TILE
          ListTile(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

            /// 👤 AVATAR + ONLINE DOT
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundImage:
                  NetworkImage("https://i.pravatar.cc/150?img=3"),
                ),

                if (isOnline)
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),

            /// 🧑 NAME
            title: Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),

            /// 💬 MESSAGE
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                message,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            /// ⏰ TIME + BADGE
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),

                const SizedBox(height: 6),

                if (unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Color(0xFF6C63FF),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          /// 🔥 DIVIDER
          Divider(
            height: 1,
            color: Colors.grey.shade300,
            indent: 80,
          ),
        ],
      ),
    );
  }
}