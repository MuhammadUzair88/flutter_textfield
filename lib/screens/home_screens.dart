import 'package:flutter/material.dart';

// ignore: camel_case_types
class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

// ignore: camel_case_types
class _homescreenState extends State<homescreen> {
  TextEditingController email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(backgroundColor: Colors.purple, title: Text("home")),
      body: Column(
        children: [
          SizedBox(height: 20),
          TextField(
            controller: email,
            decoration: InputDecoration(
              hintText: "enter your email",
              labelText: "Email",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Icon(Icons.email),
              suffixIcon: Icon(Icons.home),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {});
              print(email.text);
            },
            child: Text("Login"),
          ),

          Container(height: 100, width: 100, child: Text(email.text)),
        ],
      ),
    );
  }
}
