import 'package:flutter/material.dart';
import 'package:meditracker/screens/homescreens/patient/appoinment.dart';
import 'package:meditracker/screens/homescreens/patient/home.dart';
import 'package:meditracker/screens/homescreens/patient/profile.dart';
import 'package:meditracker/screens/homescreens/patient/settings.dart';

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
                    MaterialPageRoute(builder: (context) => const MainHome()),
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
                    MaterialPageRoute(
                        builder: (context) => const Appoinments()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size(400, 20),
                    backgroundColor: Colors.black),
                child: const Text(
                  'Appointments',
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
