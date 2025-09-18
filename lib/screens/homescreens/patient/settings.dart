import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Column(
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(400, 20),
                  backgroundColor: Colors.black),
              child: const Text(
                'General',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(400, 20),
                  backgroundColor: Colors.black),
              child: const Text(
                'Privacy',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(400, 20),
                  backgroundColor: Colors.black),
              child: const Text(
                'About',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
