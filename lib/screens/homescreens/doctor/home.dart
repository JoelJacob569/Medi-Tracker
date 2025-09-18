import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:meditracker/screens/homescreens/doctor/menu.dart';
import 'package:meditracker/screens/homescreens/doctor/notification.dart';
import 'package:meditracker/screens/homescreens/doctor/patient.dart';
import 'package:meditracker/screens/homescreens/doctor/profile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
              icon: const Icon(Ionicons.menu_outline),
            ),
            const Text("Medi-Tracker"),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NotificationPage()),
                );
              },
              icon: const Icon(Ionicons.notifications_outline),
            ),
          ]),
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
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(10),
                width: 350,
                height: 200,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.blue[200]),
                child: Row(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 30),
                        Text(
                          'Hello,',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Dr._____________',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(width: 60),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const SizedBox(height: 5),
                        Image.asset(
                          'assets/images/doctor2.png',
                          width: 125,
                          height: 125,
                        ),
                        TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const ProfilePage()),
                              );
                            },
                            child: const Text('View Profile -->'))
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 350,
                child: Row(
                  children: [
                    const SizedBox(width: 20),
                    Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 169, 122, 101),
                              borderRadius: BorderRadius.circular(50)),
                          child: Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const ImageIcon(
                                  size: 60,
                                  AssetImage('assets/images/rec.png'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text('Records'),
                        const SizedBox(height: 20),
                        Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 154, 132, 191),
                                  borderRadius: BorderRadius.circular(50)),
                              child: Column(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const ImageIcon(
                                      size: 60,
                                      AssetImage('assets/images/services.png'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text('Services')
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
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
                                  AssetImage('assets/images/test.png'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text('Tests'),
                        const SizedBox(height: 20),
                        Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 178, 114, 178),
                                  borderRadius: BorderRadius.circular(50)),
                              child: Column(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const ImageIcon(
                                      size: 60,
                                      AssetImage('assets/images/more.png'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text('more')
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 126, 177, 99),
                              borderRadius: BorderRadius.circular(50)),
                          child: Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const Patient()),
                                  );
                                },
                                icon: const ImageIcon(
                                  size: 60,
                                  AssetImage('assets/images/patient.png'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text('patients')
                      ],
                    ),
                    const SizedBox(width: 10),
                    Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 125, 154, 185),
                              borderRadius: BorderRadius.circular(50)),
                          child: Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const ImageIcon(
                                  size: 60,
                                  AssetImage('assets/images/department.png'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text('department')
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
