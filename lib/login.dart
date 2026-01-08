import 'package:ecom/Bottomnav.dart';
import 'package:ecom/Theme/Colours.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Login',
              style: TextStyle(
                fontSize: 35,
                fontFamily: 'Sants',
                fontWeight: FontWeight.bold,
                color: Mycolors.bagblue,
              ),
            ),
            SizedBox(height: 20),
            loginformfielld(hinttext: 'email'),
            SizedBox(height: 20),
            loginformfielld(hinttext: 'password'),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Mycolors.bagblue,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Bottomnav()),
                );
              },
              child: Text('login', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget loginformfielld({String? hinttext}) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hinttext,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
