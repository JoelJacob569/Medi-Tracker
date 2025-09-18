import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:meditracker/screens/homescreens/doctor/menu.dart';

class Schedule extends StatelessWidget {
  const Schedule({super.key});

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
                icon: const Icon(Ionicons.menu_outline)),
          ],
        ),
      ),
      body: const Column(
        children: [
          Center(
            child: Text(
              'Select Date',
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(height: 10),
          Column(
            children: [
              SizedBox(width: 3),
              Text('Sunday'),
              SizedBox(width: 3),
              Text('Monday'),
              SizedBox(width: 3),
              Text('Tuesday'),
              SizedBox(width: 3),
              Text('Wednesday'),
              SizedBox(width: 3),
              Text('Thursday'),
              SizedBox(width: 3),
              Text('Friday'),
              SizedBox(width: 3),
              Text('Saturday'),
            ],
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              'Select Time',
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(height: 10),
          Column(
            children: [
              SizedBox(width: 5),
              Text('1-4Hr'),
              SizedBox(width: 5),
              Text('4-8Hr'),
              SizedBox(width: 5),
              Text('8-12Hr'),
              SizedBox(width: 5),
              Text('12-16Hr'),
              SizedBox(width: 5),
              Text('16-20Hr'),
              SizedBox(width: 5),
              Text('20-24Hr'),
            ],
          )
        ],
      ),
    );
  }
}
