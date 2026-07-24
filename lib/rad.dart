import 'package:flutter/material.dart';

class rad extends StatefulWidget {
  rad({super.key});

  @override
  State<rad> createState() => _radState();
}

class _radState extends State<rad> {
  String? country = "syria";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(child: Text("select your country")),
          RadioListTile(
            title: Text("syria"),
            value: "syria",
            groupValue: country,
            onChanged: (value) {
              setState(() {
                country = value;
              });
            },
          ),
          RadioListTile(
            title: Text("lebanon"),
            value: "lebanon",
            groupValue: country,
            onChanged: (value) {
              setState(() {
                country = value;
              });
            },
          ),
          RadioListTile(
            title: Text("egypt"),
            value: "egypt",
            groupValue: country,
            onChanged: (value) {
              setState(() {
                country = value;
              });
            },
          ),
          RadioListTile(
            title: Text("jordan"),
            value: "jordan",
            groupValue: country,
            onChanged: (value) {
              setState(() {
                country = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
