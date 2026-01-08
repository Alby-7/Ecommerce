import 'package:ecom/Theme/Colours.dart';
import 'package:flutter/material.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _HomeState();
}

class _HomeState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CircleAvatar(
          foregroundImage: AssetImage('assets/images/prof.jpg'),
        ),
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Mycolors.bagblue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'My activity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontFamily: 'sants',
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey[10],
              child: Icon(Icons.menu, color: Mycolors.bagblue),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey[10],
              child: Icon(Icons.message, color: Mycolors.bagblue),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey[10],
              child: Icon(Icons.settings, color: Mycolors.bagblue),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Hello, ',
                  style: TextStyle(
                    fontSize: 35,
                    fontFamily: 'sants',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Alby',
                  style: TextStyle(
                    fontSize: 35,
                    fontFamily: 'sants',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  ' !',
                  style: TextStyle(
                    fontSize: 35,
                    fontFamily: 'sants',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Mycolors.lightgrey,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Announcements',
                            style: TextStyle(fontFamily: 'sants', fontSize: 20),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(
                              'avinaidnv oiaphfoipandifvnapodifnvmpaovfadfsv',
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.arrow_circle_right,
                        color: Mycolors.bagblue,
                        size: 35,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Text(
              'Recently viewed',
              style: TextStyle(
                fontSize: 25,
                fontFamily: 'sants',
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                itemCount: 100,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage('assets/images/prof.jpg'),
                    ),
                  );
                },
              ),
            ),
            Text(
              'My Orders',
              style: TextStyle(
                fontFamily: 'sants',
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Mycolors.lightgrey,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'To Pay',
                        style: TextStyle(
                          fontFamily: 'sants',
                          fontSize: 20,
                          color: Mycolors.bagblue,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Mycolors.lightgrey,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Arriving',
                        style: TextStyle(
                          fontFamily: 'sants',
                          fontSize: 20,
                          color: Mycolors.bagblue,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Mycolors.lightgrey,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'On Review',
                        style: TextStyle(
                          fontFamily: 'sants',
                          fontSize: 20,
                          color: Mycolors.bagblue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 170,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.black,
                        image: DecorationImage(
                          image: AssetImage('assets/images/model.jpg'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
