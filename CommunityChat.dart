import 'package:flutter/material.dart';

class CommunityChatPage extends StatefulWidget {
  final String communityName;

  const CommunityChatPage({super.key, required this.communityName});

  @override
  State<CommunityChatPage> createState() => _CommunityChatPageState();
}

class _CommunityChatPageState extends State<CommunityChatPage> {
  TextEditingController messageController = TextEditingController();

  /// 👥 MEMBERS LIST
  List<String> members = [
    "Mike",
    "Sarah",
    "David",
    "Alex",
    "Emma"
  ];

  /// 💬 MESSAGES
  List<Map<String, dynamic>> messages = [
    {
      "name": "Mike",
      "text": "Good morning everyone! ☀️",
      "time": "9:30 AM",
      "isMe": false,
      "likes": 4
    },
    {
      "name": "Me",
      "text": "Hey Mike! Ready for the Sunday ride? 🚴",
      "time": "9:31 AM",
      "isMe": true,
    },
    {
      "name": "Sarah",
      "text": "Absolutely! Can't wait 🙌",
      "time": "9:32 AM",
      "isMe": false,
      "likes": 2
    },
    {
      "name": "David",
      "text": "What's the plan for the route?",
      "time": "9:33 AM",
      "isMe": false,
    },
    {
      "name": "Me",
      "text": "We’ll start from Central Park at 7 AM.",
      "time": "9:34 AM",
      "isMe": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// 🔥 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: BackButton(color: Colors.black),
        title: Text(
          "Community Chat",
          style: TextStyle(color: Colors.black),
        ),
        actions: [

          /// 👥 VIEW MEMBERS
          IconButton(
            icon: Icon(Icons.group, color: Colors.black),
            onPressed: _showMembers,
          ),

          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 10)
        ],
      ),

      body: Column(
        children: [

          /// 🔥 TOP COMMUNITY STORIES
          Container(
            height: 90,
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _communityCircle("Cycling Club"),
                _communityCircle("Tech Talk"),
                _communityCircle("Book Lovers"),
                _communityCircle("Nature Lovers"),
              ],
            ),
          ),

          /// 🔥 CHAT MESSAGES
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                return Column(
                  crossAxisAlignment: msg["isMe"]
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [

                    /// 👤 NAME (only for others)
                    if (!msg["isMe"])
                      Padding(
                        padding: const EdgeInsets.only(left: 8, bottom: 2),
                        child: Text(
                          msg["name"],
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                      ),

                    /// 💬 MESSAGE BUBBLE
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 4),
                      padding: EdgeInsets.all(10),
                      constraints: BoxConstraints(maxWidth: 250),
                      decoration: BoxDecoration(
                        color: msg["isMe"]
                            ? Colors.deepPurple
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          Text(
                            msg["text"],
                            style: TextStyle(
                              color: msg["isMe"]
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            msg["time"],
                            style: TextStyle(
                              fontSize: 10,
                              color: msg["isMe"]
                                  ? Colors.white70
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// ❤️ REACTIONS
                    if (msg["likes"] != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 8, bottom: 6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.favorite,
                                color: Colors.red, size: 14),
                            SizedBox(width: 4),
                            Text(msg["likes"].toString()),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),

          /// 🔥 INPUT FIELD
          Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              color: Colors.white,
              child: Row(
                children: [

                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: "Type a message...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  IconButton(
                    icon: Icon(Icons.send, color: Colors.deepPurple),
                    onPressed: () {
                      if (messageController.text.isEmpty) return;

                      setState(() {
                        messages.add({
                          "name": "Me",
                          "text": messageController.text,
                          "time": "Now",
                          "isMe": true,
                        });
                      });

                      messageController.clear();
                    },
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 COMMUNITY CIRCLE
  ////////////////////////////////////////////////////////////

  Widget _communityCircle(String name) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.deepPurple,
            child: Icon(Icons.groups, color: Colors.white),
          ),
          SizedBox(height: 5),
          Text(name, style: TextStyle(fontSize: 10))
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 👥 SHOW MEMBERS
  ////////////////////////////////////////////////////////////

  void _showMembers() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Community Members",
                style:
                TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),

              ...members.map((m) => ListTile(
                leading: CircleAvatar(),
                title: Text(m),
              ))
            ],
          ),
        );
      },
    );
  }
}