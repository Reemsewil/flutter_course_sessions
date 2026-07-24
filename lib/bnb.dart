import 'dart:developer';

import 'package:flutter/material.dart';

class MyWidget extends StatefulWidget {
  MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int index = 0;
  List<Widget> wid = [Text("page1"), Text("page2"), Text("page3")];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
          log(value.toString());
        },
        backgroundColor: Colors.pink,
        elevation: 1.0,
        selectedItemColor: Colors.white,
        selectedFontSize: 24,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        //  unselectedFontSize: ,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorite",
          ),
        ],
      ),
      body: Column(children: [wid.elementAt(index)]),
    );
  }
}
