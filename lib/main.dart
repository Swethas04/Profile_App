import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int count = 6;
  int follow = 13;
  void countIncrease() {
    setState(() {
      count++;
    });
  }

  void countFollower() {
    setState(() {
      follow++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.keyboard_double_arrow_left_rounded),
        title: Text(
          "Profile",
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white70,
        actions: [Icon(Icons.favorite_border_rounded)],
      ),
      body: Padding(
        padding: EdgeInsets.all(27),
        child: Column(
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 16),
            Text(
              " Olive Nair",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 9),
            Text("Available for Remote Work - Based in Bangalore, India"),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 243, 235, 250),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(7),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("12",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ), Text("Completed!")],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 243, 235, 250),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(7),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                           Text("4.8⭐",
                           style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ), Text("Rating")],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 243, 235, 250),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(7),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("\$50",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ), Text("Hourly Rate")],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: countIncrease,
                      child: Icon(
                        Icons.thumb_up_rounded,
                        color: const Color.fromARGB(255, 19, 87, 146),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text("$count Likes", style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(width: 17.0),
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: countFollower,
                      child: Icon(
                        Icons.person_add_alt_rounded,
                        color: const Color.fromARGB(255, 19, 87, 146),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text("$follow followers", style: TextStyle(fontSize: 14)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "About Olive",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 8),
                Text(
                  "I am Olive, a curious and creative Flutter developer passionate about building intuitive and beautiful mobile apps. From animated UIs to dynamic logic, I love crafting experiences that delight users and solve real problems.",
                ),
              ],
            ),
            SizedBox(height: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          "Gender:",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text("Female"),
                      ],
                    ),
                    SizedBox(width: 45),
                    Column(
                      children: [
                        Text(
                          "Age:",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text("24"),
                      ],
                    ),
                    SizedBox(width: 45),
                    Column(
                      children: [
                        Text(
                          "Experience:",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text("2+ years"),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 6),

                Text(
                  "Expertise:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Text("Flutter Developer, UI Designer, Student Mentor"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
