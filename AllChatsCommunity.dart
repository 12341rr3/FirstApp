import 'package:flutter/material.dart';
import 'CommunityChat.dart';

class CommunityChat extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,



      body: ListView(
        children: [

          _communityTile(
            context,
            "Cycling Club",
            "Next ride on Sunday 🚴",
            "1.2K Members",
          ),

          _communityTile(
            context,
            "Tech Talk",
            "New AI trends discussion 🤖",
            "890 Members",
          ),

          _communityTile(
            context,
            "Book Lovers",
            "Top 5 books this month 📚",
            "760 Members",
          ),

          _communityTile(
            context,
            "Fitness Freaks",
            "Morning workout at 6 AM 💪",
            "540 Members",
          ),

          _communityTile(
            context,
            "Football Fans",
            "Match tonight ⚽🔥",
            "1.5K Members",
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 COMMUNITY TILE
  ////////////////////////////////////////////////////////////

  Widget _communityTile(
      BuildContext context,
      String name,
      String message,
      String members,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommunityChatPage(communityName: '',),
          ),
        );
      },
      child: Column(
        children: [

          ListTile(
            contentPadding:
            EdgeInsets.symmetric(horizontal: 16, vertical: 8),

            /// 👥 COMMUNITY IMAGE
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: Colors.deepPurple.withOpacity(0.1),
              child: Icon(Icons.groups, color: Colors.deepPurple),
            ),

            /// 📌 NAME
            title: Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            /// 💬 LAST MESSAGE
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 3),
                Text(
                  members,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            /// ➡️ ICON
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),

          Divider(
            height: 1,
            indent: 80,
            color: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }
}