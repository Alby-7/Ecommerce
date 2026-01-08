import 'package:ecom/Bottomnav.dart';
import 'package:ecom/createaccount.dart';
import 'package:ecom/firstpage.dart';
import 'package:ecom/account.dart';
import 'package:ecom/home.dart';
import 'package:ecom/login.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [Text('Shopee')]));
  }
}
