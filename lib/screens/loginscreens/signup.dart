import 'package:flutter/material.dart';
import 'package:meditracker/utils/customs/cdrop.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String selectedRole1 = "Role";
  String selectedRole2 = "Gender";
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(10),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 10),
                TextFormField(
                  obscureText: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50)),
                    labelText: 'Username',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  obscureText: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50)),
                    labelText: 'Phone No.',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50)),
                    labelText: 'Password',
                  ),
                ),
                const SizedBox(height: 10),
                Row(children: [
                  const SizedBox(width: 40),
                  CustomDropdown(
                    initialValue: "Role",
                    options: const ["Patient", "Doctor", "Insurance"],
                    onSelected: (value) => setState(() {
                      selectedRole1 = value;
                    }),
                  ),
                  const SizedBox(width: 20),
                  CustomDropdown(
                    initialValue: "Gender",
                    options: const ["Male", "Female", "Others"],
                    onSelected: (value) => setState(() {
                      selectedRole2 = value;
                    }),
                  ),
                ]),
                const SizedBox(height: 10),
                TextFormField(
                  obscureText: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50)),
                    labelText: 'Date of Birth',
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    fixedSize: const Size(200, 50),
                  ),
                  child: const Text(
                    'Sign Up',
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
    );
  }
}
