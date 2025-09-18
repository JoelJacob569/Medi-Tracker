import 'package:flutter/material.dart';
import 'package:meditracker/screens/homescreens/doctor/home.dart';
import 'package:meditracker/screens/homescreens/doctor/profile.dart';
import 'package:meditracker/screens/homescreens/doctor/schedule.dart';
import 'package:meditracker/screens/homescreens/doctor/settings.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Menu'),
        ),
        body: Column(
          children: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size(400, 20),
                    backgroundColor: Colors.black),
                child: const Text(
                  'Home',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Schedule()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size(400, 20),
                    backgroundColor: Colors.black),
                child: const Text(
                  'Schedule',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ProfilePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size(400, 20),
                    backgroundColor: Colors.black),
                child: const Text(
                  'Profile',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Settings()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size(400, 20),
                    backgroundColor: Colors.black),
                child: const Text(
                  'Settings',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ));
  }
}
