import 'dart:async';
import 'package:flutter/material.dart';
import 'HomeScreen.dart';
class SessionPage1 extends StatefulWidget {
  @override
  State<SessionPage1> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage1> {

  List<Map<String, dynamic>> sessions = [
    {
      "title": "Basketball in 15 mins",
      "location": "Central Court • 0.8km away",
      "time": DateTime.now().add(Duration(minutes: 15)),
      "color": Colors.teal,
      "joined": 3,
      "max": 6
    },
    {
      "title": "Urban Trail Meetup",
      "location": "Skyline Park • 1.2km away",
      "time": DateTime.now().add(Duration(minutes: 2)),
      "color": Colors.purple,
      "joined": 12,
      "max": 20
    },
    {
      "title": "Neon Night Photo Session",
      "location": "District 7 • 2.5km away",
      "time": DateTime.now().add(Duration(minutes: 20)),
      "color": Colors.green,
      "joined": 1,
      "max": 4
    },
  ];

  @override
  void initState() {
    super.initState();

    // Timer to update countdown every second
    Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {});
    });
  }

  String getTimeLeft(DateTime time) {
    final diff = time.difference(DateTime.now());

    if (diff.isNegative) return "STARTED";

    int minutes = diff.inMinutes;
    int seconds = diff.inSeconds % 60;

    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

  void joinSession(int index) {
    if (sessions[index]["joined"] < sessions[index]["max"]) {
      setState(() {
        sessions[index]["joined"]++;
      });
    }
  }

  void createSession() {
    setState(() {
      sessions.add({
        "title": "New Session",
        "location": "Your Location",
        "time": DateTime.now().add(Duration(minutes: 10)),
        "color": Colors.cyan,
        "joined": 1,
        "max": 5
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// 🔥 FLOATING BUTTON (CREATE SESSION)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,
        onPressed: createSession,
        child: Icon(Icons.add, color: Colors.black),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔥 HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundImage:
                    NetworkImage("https://i.pravatar.cc/150?img=5"),
                  ),
                  Text(
                    "HAPPENING",
                    style: TextStyle(
                      color: Colors.cyan,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.notifications_none, color: Colors.white),
                ],
              ),

              SizedBox(height: 20),

              /// 🔥 TITLE
              Text(
                "Nearby Activities",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              /// 🔥 SESSION LIST
              Expanded(
                child: ListView.builder(
                  itemCount: sessions.length,
                  itemBuilder: (context, index) {
                    final session = sessions[index];

                    return Container(
                      margin: EdgeInsets.only(bottom: 15),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [

                          /// ICON
                          CircleAvatar(
                            backgroundColor: session["color"],
                            child: Icon(Icons.sports, color: Colors.white),
                          ),

                          SizedBox(width: 15),

                          /// TEXT INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session["title"],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  session["location"],
                                  style: TextStyle(color: Colors.grey),
                                ),

                                SizedBox(height: 8),

                                Text(
                                  "${session["joined"]}/${session["max"]} joined",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// RIGHT SIDE (TIME + BUTTON)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                getTimeLeft(session["time"]),
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.cyan,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onPressed: () => joinSession(index),
                                child: Text("Join"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}