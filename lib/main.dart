import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      //  title: 'Flutter Demo',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          //   elevation: 8,
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/images/robot.png'),
          ),
          title: const Text(
            'Hello Man',
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            //  Image.asset()
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.help_outline, color: Colors.white),
              tooltip: 'Hello',
            ),

            Text(
              'Hello Man',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            child: Center(
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/images/robot.png'),
              ),
            ),
            //     color: Colors.red,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(13),
                bottomRight: Radius.circular(13),
              ),
              boxShadow: [
                BoxShadow(color: Colors.pink, blurRadius: 13),
                BoxShadow(color: const Color.fromARGB(255, 245, 206, 206)),
              ],
              //shape: BoxShape.circle,
              // color: Colors.red
              gradient: LinearGradient(
                colors: [Colors.red, Colors.black],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
            width: 300,
            height: 478,
          ),
        ),
        // title: 'Flutter Demo Home Page'
        floatingActionButton: FloatingActionButton(onPressed: () {}),
      ),
    );
  }
}
