import 'package:ecom/Theme/Colours.dart';
import 'package:ecom/account.dart';
import 'package:flutter/material.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _HomeState();
}

class _HomeState extends State<Bottomnav> {
  int index = 0;
  List<Widget> Pages = [Account()];

  void OnTap(int selectedindex) {
    setState(() {
      index = selectedindex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Pages[index],
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              child: bottom(Icons.home, Colors.black, 0, 30),
              onTap: () {
                OnTap(0);
              },
            ),
            GestureDetector(
              child: bottom(Icons.favorite, Colors.black, 1, 30),
              onTap: () {
                OnTap(1);
              },
            ),
            GestureDetector(
              child: bottom(Icons.menu_open, Colors.black, 2, 30),
              onTap: () {
                OnTap(2);
              },
            ),
            GestureDetector(
              child: bottom(Icons.shopping_bag, Colors.black, 3, 30),
              onTap: () {
                OnTap(3);
              },
            ),
            GestureDetector(
              child: bottom(Icons.account_circle, Colors.black, 4, 30),
              onTap: () {
                OnTap(4);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget bottom(IconData icon, Color color, int sl, double n) {
    return Icon(
      icon,
      color: sl == index ? Mycolors.bagblue : Colors.black,
      size: n,
    );
  }
}
