import 'package:flutter/material.dart';
import 'ChatCard.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [

        ChatCard(
          name: "Alice Johnson",
          message: "Hey! Are we still on for...",
          time: "9:30 AM",
          unreadCount: 2,

        ),

        ChatCard(
          name: "Football Team",
          message: "Practice at 6 PM today",
          time: "9:15 AM",
          unreadCount: 5,
        ),

        ChatCard(
          name: "Study Group",
          message: "Mike: Notes are uploaded",
          time: "Yesterday",
          unreadCount: 3,
        ),

        ChatCard(
          name: "Emma Watson",
          message: "Thanks! 😊",
          time: "Yesterday",
          unreadCount: 0,
        ),

        ChatCard(
          name: "Cycling Club",
          message: "Next ride on Sunday",
          time: "May 20",
          unreadCount: 0,
        ),

        ChatCard(
          name: "James Smith",
          message: "See you there!",
          time: "May 20",
          unreadCount: 0,
        ),
      ],
    );
  }
}