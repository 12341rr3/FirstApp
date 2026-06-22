import 'package:flutter/material.dart';

class ChatDetailPage extends StatefulWidget {
  final String name;

  const ChatDetailPage({super.key, required this.name});

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {

  TextEditingController messageController = TextEditingController();

  List<Map<String, dynamic>> messages = [
    {"text": "Hey!", "isMe": false},
    {"text": "Hello 👋", "isMe": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ IMPORTANT

      backgroundColor: Colors.grey[100],

      /// 🔥 HEADER
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: BackButton(color: Colors.black),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage:
              NetworkImage("https://i.pravatar.cc/150?img=3"),
            ),
            SizedBox(width: 10),
            Text(
              widget.name,
              style: TextStyle(color: Colors.black),
            )
          ],
        ),
      ),

      /// 🔥 BODY
      body: SafeArea(
        child: Column(
          children: [

            /// 🔥 MESSAGE LIST
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];

                  return Align(
                    alignment: msg["isMe"]
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      padding: EdgeInsets.all(10),
                      constraints: BoxConstraints(maxWidth: 250),
                      decoration: BoxDecoration(
                        color: msg["isMe"]
                            ? Colors.deepPurple
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg["text"],
                        style: TextStyle(
                          color: msg["isMe"]
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            /// 🔥 INPUT FIELD (KEYBOARD SAFE)
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                color: Colors.white,
                child: Row(
                  children: [

                    /// TEXT FIELD
                    Expanded(
                      child: TextField(
                        controller: messageController,
                        decoration: InputDecoration(
                          hintText: "Type a message",
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    /// SEND BUTTON
                    IconButton(
                      icon: Icon(Icons.send, color: Colors.deepPurple),
                      onPressed: () {
                        if (messageController.text.trim().isEmpty) return;

                        setState(() {
                          messages.add({
                            "text": messageController.text,
                            "isMe": true,
                          });
                        });

                        messageController.clear();
                      },
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}