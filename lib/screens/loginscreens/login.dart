// import 'package:flutter/material.dart';
// import 'package:meditracker/screens/loginscreens/forgot.dart';
// import 'package:meditracker/utils/customs/cdrop.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   // ignore: library_private_types_in_public_api
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final namecontroler = TextEditingController();
//   final passwordcontroler = TextEditingController();
//   String selectedRole = "";

// ignore_for_file: library_private_types_in_public_api

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: SafeArea(
//         child: Center(
//           child: Container(
//             width: double.infinity,
//             height: double.infinity,
//             padding: const EdgeInsets.all(10),
//             child: Form(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   TextFormField(
//                     obscureText: false,
//                     controller: namecontroler,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(50),
//                       ),
//                       labelText: 'Username',
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   TextFormField(
//                     obscureText: true,
//                     controller: passwordcontroler,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(50),
//                       ),
//                       labelText: 'Password',
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   CustomDropdown(
//                     initialValue: "Role",
//                     options: const ["Patient", "Doctor", "Insurance"],
//                     onSelected: (value) => setState(() {
//                       selectedRole = value;
//                     }),
//                   ),
//                   const SizedBox(height: 20),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const ForgotPassword(),
//                         ),
//                       );
//                     },
//                     child: const Text(
//                       'Forgot Password?',
//                     ),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black,
//                       fixedSize: const Size(200, 50),
//                     ),
//                     child: const Text(
//                       'Login',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:meditracker/screens/homescreens/doctor/doctor.dart';
import 'package:meditracker/screens/homescreens/insurance/insurance.dart';
import 'package:meditracker/screens/homescreens/patient/main.dart';
import 'package:meditracker/screens/loginscreens/forgot.dart';
import 'package:meditracker/utils/customs/cdrop.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  String selectedRole = "";

  void _login() {
    if (selectedRole.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a role")),
      );
      return;
    }

    Widget homeScreen;
    switch (selectedRole) {
      case "Patient":
        homeScreen = const PatientHomeScreen();
        break;
      case "Doctor":
        homeScreen = const DoctorHomeScreen();
        break;
      case "Insurance":
        homeScreen = const InsuranceHomeScreen();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => homeScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            padding: const EdgeInsets.all(10),
            child: Form(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  TextFormField(
                    obscureText: false,
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      labelText: 'Username',
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    obscureText: true,
                    controller: passwordController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      labelText: 'Password',
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomDropdown(
                    initialValue: "Role",
                    options: const ["Patient", "Doctor", "Insurance"],
                    onSelected: (value) {
                      setState(() {
                        selectedRole = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgotPassword(),
                        ),
                      );
                    },
                    child: const Text(
                      'Forgot Password?',
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      fixedSize: const Size(200, 50),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
