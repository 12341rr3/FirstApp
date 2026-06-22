import 'package:firstapp/AllChatsCommunity.dart';
import 'package:firstapp/CommunityCard.dart';
import 'package:flutter/material.dart';
import 'AllChats.dart';

class ChatScreen extends StatefulWidget {
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> stories = [
    "Your Story",
    "Alice",
    "Jacob",
    "Group Chat",
    "Emma"
  ];

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Chat",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.edit_outlined)
                ],
              ),
            ),

            /// 🔍 SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 42,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFF1F2F6), // light grey like image
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      "Search chats...",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    )
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),

            /// 🔥 STORIES (Horizontal avatars)
            Container(
              height: 85,
              padding: EdgeInsets.only(left: 12),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?img=${index + 3}",
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          stories[index],
                          style: TextStyle(fontSize: 11),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),

            /// 🔥 TABS
            TabBar(
              controller: _tabController,
              labelColor: Colors.deepPurple,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.deepPurple,
              indicatorWeight: 2,
              tabs: [
                Tab(text: "All"),
                Tab(text: "Direct"),
                Tab(text: "Groups"),
                Tab(text: "Communities"),
              ],
            ),

            /// 🔥 CHAT LIST
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  CommunityPage(),
                  Center(child: Text("Direct Chats")),
                  Center(child: Text("Groups")),
                  CommunityChat(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}