// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:meditracker/screens/homescreens/patient/menu.dart';

class Appoinments extends StatefulWidget {
  const Appoinments({super.key});

  @override
  _Appoinments createState() => _Appoinments();
}

class _Appoinments extends State<Appoinments> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _deptController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  String _name = '';
  String _department = '';
  String _date = '';
  String _time = '';

  void clearData() {
    _nameController.clear();
    _dateController.clear();
    _timeController.clear();
    _deptController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MenuPage()),
            );
          },
          icon: const Icon(Icons.menu_outlined),
        ),
      ])),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Doctor name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _deptController,
              decoration: InputDecoration(
                labelText: 'Department',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _dateController,
              decoration: InputDecoration(
                labelText: 'Date',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _timeController,
              decoration: InputDecoration(
                labelText: 'Time',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = _nameController.text;
                    _department = _deptController.text;
                    _date = _dateController.text;
                    _time = _timeController.text;
                  });
                  clearData();
                },
                child: const Text('Submit'),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Doctor name: $_name',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Department: $_department',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Date: $_date',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Time: $_time',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
