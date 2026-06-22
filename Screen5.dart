import 'package:flutter/material.dart';
import 'HomeScreen.dart';
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔥 COVER IMAGE + PROFILE PIC
            Stack(
              clipBehavior: Clip.none,
              children: [

                /// COVER
                Container(
                  height: 180,
                  width: double.infinity,
                  child: Image.asset(
                    "assests/images/img.png",
                    fit: BoxFit.cover,
                  ),
                ),

                /// PROFILE IMAGE
                Positioned(
                  bottom: -40,
                  left: 20,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=3",
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 50),

            /// 🔥 NAME + USERNAME
            Column(
              children: [
                Text(
                  "Alex Martin",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "@alexmartin",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),

            SizedBox(height: 10),

            /// 🔥 STATS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat("128", "Posts"),
                _buildStat("342", "Followers"),
                _buildStat("256", "Following"),
              ],
            ),

            SizedBox(height: 10),

            /// 🔥 BIO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Passionate about sports, adventures and meeting new people. Let's connect!",
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 5),

            Text(
              "📍 New York, USA",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 15),

            /// 🔥 BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.purple, Colors.blue],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Follow",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text("Message"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            /// 🔥 TABS (ONLY POSTS & TAGGED)
            DefaultTabController(
              length: 2,
              child: Column(
                children: [

                  TabBar(
                    labelColor: Colors.deepPurple,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.deepPurple,
                    tabs: [
                      Tab(text: "Posts"),
                      Tab(text: "Tagged"),
                    ],
                  ),

                  SizedBox(
                    height: 400,
                    child: TabBarView(
                      children: [
                        _buildGrid(),
                        _buildGrid(),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 STAT WIDGET
  ////////////////////////////////////////////////////////////

  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(label, style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 GRID (POSTS / TAGGED)
  ////////////////////////////////////////////////////////////

  Widget _buildGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      physics: NeverScrollableScrollPhysics(),
      itemCount: 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            "assests/images/img.png",
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}