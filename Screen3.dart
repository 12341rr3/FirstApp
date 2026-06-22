import 'package:flutter/material.dart';

class SessionPage2 extends StatefulWidget {
  @override
  State<SessionPage2> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage2>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  /// 🔥 STORE CREATED SESSIONS
  List<Map<String, String>> hostedSessions = [];

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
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
                    "Session",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// ➕ BUTTON
                  GestureDetector(
                    onTap: _openCreateSessionDialog,
                    child: Icon(Icons.add, size: 26),
                  )
                ],
              ),
            ),

            /// 🔥 TABS
            TabBar(
              controller: _tabController,
              labelColor: Colors.deepPurple,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.deepPurple,
              tabs: const [
                Tab(text: "Discover"),
                Tab(text: "My Sessions"),
                Tab(text: "Requests"),
              ],
            ),

            /// 🔥 TAB CONTENT
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _discoverTab(),
                  Center(child: Text("My Sessions")),
                  Center(child: Text("Requests")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 DISCOVER TAB
  ////////////////////////////////////////////////////////////

  Widget _discoverTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          SizedBox(height: 10),

          /// UPCOMING HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Upcoming Sessions",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Filter",
                  style: TextStyle(color: Colors.deepPurple),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          /// STATIC SESSION CARDS
          _sessionCard("Beach Volleyball", "Today • 4:00 PM", "Sunset Beach","assests/images/img.png"),
          _sessionCard("Badminton Doubles", "Tomorrow • 7:00 PM", "Indoor Stadium","assests/images/img.png"),

          SizedBox(height: 20),

          /// HOSTED TITLE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Your Hosted Sessions",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          SizedBox(height: 10),

          /// 🔥 DYNAMIC HOSTED SESSIONS
          _hostedSection(),

          SizedBox(height: 80),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 SIMPLE SESSION CARD
  ////////////////////////////////////////////////////////////

  Widget _sessionCard(String title, String time, String place, String imagePath) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Row(
        children: [

          /// 🔥 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: 10),

          /// 🔥 TEXT CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  time,
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                Text(
                  place,
                  style: TextStyle(color: Colors.grey.shade500),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
  ////////////////////////////////////////////////////////////
  /// 🔥 HOSTED SECTION
  ////////////////////////////////////////////////////////////

  Widget _hostedSection() {
    if (hostedSessions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text("No sessions created yet"),
      );
    }

    return Column(
      children: hostedSessions.map((session) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                child: Icon(Icons.event),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(session["title"]!,
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(session["time"]!),
                    Text(session["place"]!),
                  ],
                ),
              ),
              Text(
                "${session["joined"]} / ${session["limit"]}",
                style: TextStyle(color: Colors.green),
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 POPUP FORM
  ////////////////////////////////////////////////////////////

  void _openCreateSessionDialog() {
    TextEditingController nameController = TextEditingController();
    TextEditingController placeController = TextEditingController();
    TextEditingController limitController = TextEditingController();

    DateTime? selectedDate;
    TimeOfDay? selectedTime;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Create Session"),

          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(hintText: "Session Name"),
                  ),

                  ListTile(
                    title: Text(selectedDate == null
                        ? "Select Date"
                        : "${selectedDate!.day}/${selectedDate!.month}"),
                    trailing: Icon(Icons.calendar_today),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setState(() => selectedDate = picked);
                      }
                    },
                  ),

                  ListTile(
                    title: Text(selectedTime == null
                        ? "Select Time"
                        : selectedTime!.format(context)),
                    trailing: Icon(Icons.access_time),
                    onTap: () async {
                      TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (picked != null) {
                        setState(() => selectedTime = picked);
                      }
                    },
                  ),

                  TextField(
                    controller: placeController,
                    decoration: InputDecoration(hintText: "Place"),
                  ),

                  TextField(
                    controller: limitController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Max Members (e.g. 10)",
                    ),
                  ),
                ],
              );
            },
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    selectedDate != null &&
                    selectedTime != null &&
                    placeController.text.isNotEmpty) {

                  setState(() {
                    hostedSessions.add({
                      "title": nameController.text,
                      "time":
                      "${selectedDate!.day}/${selectedDate!.month} • ${selectedTime!.format(context)}",
                      "place": placeController.text,
                      "limit": limitController.text,
                      "joined": "1", // default creator joins
                    });
                  });

                  Navigator.pop(context);
                }
              },
              child: Text("Create"),
            ),
          ],
        );
      },
    );
  }
}