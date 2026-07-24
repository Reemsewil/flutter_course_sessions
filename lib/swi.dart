//switch
import 'dart:developer';

import 'package:flutter/material.dart';

class swi extends StatefulWidget {
  swi({super.key});

  @override
  State<swi> createState() => _swiState();
}

class _swiState extends State<swi> {
  bool state = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: 200,
            child: SwitchListTile(
              title: Text("click me"),
              //   activeColor: Colors.pink,
              inactiveThumbColor: const Color.fromARGB(255, 209, 160, 87),
              value: state,
              onChanged: (val) {
                log(val.toString());
                setState(() {
                  state = val;
                });
              },
            ),
          ),
          // Switch(
          //   activeColor: Colors.pink,
          //   inactiveTrackColor: const Color.fromARGB(255, 54, 152, 244),

          //   activeTrackColor: Colors.green,
          //   inactiveThumbColor: const Color.fromARGB(255, 209, 160, 87),
          //   value: state,
          //   onChanged: (val) {
          //     log(val.toString());
          //     setState(() {
          //       state = val;
          //     });
          //   },
          // ),
        ],
      ),
    );
  }
}
