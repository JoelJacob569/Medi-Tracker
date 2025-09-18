import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:meditracker/screens/homescreens/patient/menu.dart';
import 'package:meditracker/screens/homescreens/patient/notification.dart';

class MainHome extends StatelessWidget {
  const MainHome({super.key});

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
                icon: const Icon(Icons.menu_outlined),
              ),
              const Text('Medi-Tracker'),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const NotificationPage()),
                  );
                },
                icon: const Icon(Icons.notifications_outlined),
              ),
            ],
          ),
        ),
        body: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 20),
              SizedBox(
                width: 350,
                height: 50,
                child: Center(
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Ionicons.search_outline),
                      hintText: "Search",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'How can we help you?',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        color: Colors.purpleAccent),
                  )
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 124, 179, 142),
                            borderRadius: BorderRadius.circular(50)),
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const ImageIcon(
                                size: 60,
                                AssetImage('assets/images/history.png'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text('History'),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 124, 179, 142),
                            borderRadius: BorderRadius.circular(50)),
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const ImageIcon(
                                size: 60,
                                AssetImage('assets/images/check.png'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text('CheckUp'),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 124, 179, 142),
                            borderRadius: BorderRadius.circular(50)),
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const ImageIcon(
                                size: 60,
                                AssetImage('assets/images/ambulance.png'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text('Ambulance Service'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Row(
                children: [
                  const SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 100,
                        height: 110,
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 124, 179, 142),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const ImageIcon(
                                size: 60,
                                AssetImage('assets/images/rec.png'),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text('My Records'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 100,
                        height: 110,
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 124, 179, 142),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const ImageIcon(
                                size: 60,
                                AssetImage('assets/images/treat.png'),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text('My Treatments'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
