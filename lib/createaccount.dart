import 'package:ecom/Bottomnav.dart';
import 'package:ecom/Theme/Colours.dart';
import 'package:ecom/login.dart';
import 'package:flutter/material.dart';

class accountcreation extends StatefulWidget {
  const accountcreation({super.key});

  @override
  State<accountcreation> createState() => _accountcreationState();
}

class _accountcreationState extends State<accountcreation> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Create',
              style: TextStyle(
                fontSize: 40,
                fontFamily: 'Sants',
                fontWeight: FontWeight.bold,
                color: Mycolors.bagblue,
              ),
            ),
            Text(
              'Account',
              style: TextStyle(
                fontSize: 40,
                fontFamily: 'Sants',
                fontWeight: FontWeight.bold,
                color: Mycolors.bagblue,
              ),
            ),
            SizedBox(height: size.height * 0.04),
            Registerformfield(hinttext: 'email'),
            SizedBox(height: size.height * 0.04),
            Registerformfield(hinttext: 'Password'),
            SizedBox(height: size.height * 0.04),
            Registerformfield(hinttext: 'number'),
            Padding(padding: EdgeInsets.symmetric(vertical: 10)),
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
              child: Text(
                'Next',
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Sants',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 10),
            Text('Cancel', style: TextStyle(fontSize: 17)),
          ],
        ),
      ),
    );
  }

  Widget Registerformfield({String? hinttext}) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hinttext,
        fillColor: Colors.grey[10],
        contentPadding: EdgeInsets.only(left: 20),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
