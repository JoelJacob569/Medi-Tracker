import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:meditracker/screens/homescreens/doctor/menu.dart';
import 'package:meditracker/screens/homescreens/doctor/settings.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MenuPage()),
                );
              },
              icon: const Icon(Ionicons.menu_outline),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Settings()),
                );
              },
              icon: const Icon(Ionicons.settings_outline),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            height: 400,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(255, 126, 190, 211)),
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/doctor2.png',
                    width: 200,
                    height: 200,
                  ),
                ),
                const Center(
                  child: Text(
                    "Dr.___________",
                    style: TextStyle(fontSize: 30),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Profession',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text("view"),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text("Edit"),
                    )
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 270,
            child: Column(
              children: [
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.share_outlined),
                    SizedBox(width: 5),
                    Text('Share It')
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.info_outline),
                    SizedBox(width: 5),
                    Text('Report')
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star_outlined),
                    Icon(Icons.star_outlined),
                    Icon(Icons.star_outlined),
                    Icon(Icons.star_outlined),
                    Icon(Icons.star_half_outlined)
                  ],
                ),
                Text('Rate The App')
              ],
            ),
          )
        ],
      ),
    );
  }
}
