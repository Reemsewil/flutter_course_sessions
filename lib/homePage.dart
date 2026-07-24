import 'dart:developer';

import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController username = TextEditingController();

  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();

  TextEditingController number = TextEditingController();

  String? textfieldusername;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: email,
//try in mobile emulator
            ///    keyboardType: TextInputType.emailAddress,
            //   keyboardType: TextInputType.number,
            //   keyboardType: TextInputType.text,
            //   maxLength: 4,
            //    enabled: false,
            decoration: InputDecoration(
              //2 kinds of border 1- outine 2-underline
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.pink, width: 3),
              ),
              disabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.pink, width: 3),
              ),

              // focusedBorder: OutlineInputBorder(
              //   borderSide: BorderSide(color: Colors.pink, width: 3),
              // ),
              hintText: "email",
              hintStyle: TextStyle(color: Colors.pink),
            ),
            // decoration: InputDecoration(
            //  hintText: "email",
            // hintStyle: TextStyle(color: Colors.pink),
            //    label: Icon(Icons.people),
            //label: Text("email", style: TextStyle()),
            // labelText: "email",
            // labelStyle:
            // prefix: Icon(Icons.cloud_circle),
            //      prefixText: ,
            //   prefixStyle: ,
            //   suffixText: ,
            /* Together
             fillColor: Colors.amber,
              filled: true,*/
            // suffix: Icon(Icons.cloud_circle),
            // prefixIcon: Icon(Icons.cloud_circle),
            //   prefixIconColor: Colors.pink,
            //     prefix:
            //    suffixIcon:
            // suffixIconColor:
            //     icon: Icon(Icons.cloud_circle),
            //   iconColor: Colors.pink,
            //  ),
          ),
          ElevatedButton(
            onPressed: () {
              print("======================================");
              print(email.text);
            },
            child: Text("email"),
          ),
          Container(decoration: BoxDecoration()),
          TextField(
            onChanged: (value) {
              setState(() {
                textfieldusername = value;
              });
            },
            controller: username,
            decoration: InputDecoration(hintText: "username"),
          ),
          ElevatedButton(
            onPressed: () {
              print("======================================");
              print(textfieldusername);
            },
            child: Text("$textfieldusername"),
          ),
          TextField(),
          TextField(),
        ],
      ),
    );
  }
}
