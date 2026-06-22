import 'package:flutter/material.dart';

import 'Screen2.dart';
import 'Screen3.dart';
import 'Screen4.dart';
import 'Screen5.dart';

class Homescreen extends StatefulWidget {
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomePageUI(),   // 0
    SessionPage1(),  // 1
    SessionPage2(),  // 2 (center button)
    Screen4(),      // 3
    ProfilePage(),      // 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      bottomNavigationBar: CustomBottomBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🔥 HOME PAGE UI
////////////////////////////////////////////////////////////

class HomePageUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [

            /// 🔥 HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.menu, color: Colors.black),

                Text(
                  "Home",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  children: [
                    Icon(Icons.notifications_none, color: Colors.black),
                    SizedBox(width: 10),
                    CircleAvatar(
                      radius: 16,
                      backgroundImage:
                      NetworkImage("https://i.pravatar.cc/150?img=3"),
                    ),
                  ],
                )
              ],
            ),

            SizedBox(height: 15),

            /// 🔍 SEARCH BAR
            Container(
              height: 45,
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText:
                        "Search people, sessions, communities...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            /// 👇 SAMPLE CONTENT
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// 🔥 GREETING
                    Text(
                      "Good Morning, Alex 👋",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Let’s make today amazing!",
                      style: TextStyle(color: Colors.grey),
                    ),

                    SizedBox(height: 20),

                    /// 🔥 UPCOMING SESSION
                    _sectionHeader("Upcoming Sessions"),

                    SizedBox(height: 10),

                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 6)
                        ],
                      ),
                      child: Row(
                        children: [

                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              "assests/images/img.png",
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(width: 10),

                          /// DETAILS
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Container(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "Football",
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  "Evening Football Match",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),

                                Text("Today • 6:00 PM"),
                                Text("Central Park, 1.2 km away",
                                    style: TextStyle(color: Colors.grey)),

                                SizedBox(height: 5),

                                Row(
                                  children: [
                                    CircleAvatar(radius: 10),
                                    SizedBox(width: 5),
                                    CircleAvatar(radius: 10),
                                    SizedBox(width: 5),
                                    Text("+8"),

                                    Spacer(),

                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurple,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        "Join",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    /// 🔥 COMMUNITIES
                    _sectionHeader("Nearby Communities"),

                    SizedBox(height: 10),

                    SizedBox(
                      height: 120,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [

                          _communityCard("Cycling Club", "1.2K Members"),
                          _communityCard("Tech Talk", "890 Members"),
                          _communityCard("Book Lovers", "760 Members"),

                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    /// 🔥 PEOPLE
                    _sectionHeader("People You May Know"),

                    SizedBox(height: 10),

                    _personTile("Sarah Johnson", "12 mutual friends"),

                    SizedBox(height: 80),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
Widget _sectionHeader(String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      Text(
        "See All",
        style: TextStyle(color: Colors.deepPurple),
      )
    ],
  );
}
Widget _communityCard(String title, String members) {
  return Container(
    width: 140,
    margin: EdgeInsets.only(right: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
    ),
    child: Column(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              "assests/images/img.png",
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(members, style: TextStyle(fontSize: 12)),
            ],
          ),
        )
      ],
    ),
  );
}
Widget _personTile(String name, String mutual) {
  return ListTile(
    leading: CircleAvatar(),
    title: Text(name),
    subtitle: Text(mutual),
    trailing: Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.deepPurple),
      ),
      child: Text(
        "Add",
        style: TextStyle(color: Colors.deepPurple),
      ),
    ),
  );
}
////////////////////////////////////////////////////////////
/// 🔥 CUSTOM BOTTOM NAV BAR
////////////////////////////////////////////////////////////

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [

          /// 🔥 BACKGROUND BAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  _buildItem(Icons.home, "Home", 0),
                  _buildItem(Icons.map_outlined, "Map", 1),

                  SizedBox(width: 50),

                  _buildItem(Icons.chat_bubble_outline, "Chat", 3),
                  _buildItem(Icons.person_outline, "Profile", 4),
                ],
              ),
            ),
          ),

          /// 🔥 CENTER FLOATING BUTTON
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.blue],
                  ),
                ),
                child: Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String label, int index) {
    bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.deepPurple : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.deepPurple : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}