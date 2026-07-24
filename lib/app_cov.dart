import 'dart:developer';

import 'package:flutter/material.dart';

class AppConv extends StatelessWidget {
  const AppConv({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MaterialButton(
            child: Text("show dialog"),
            textColor: Colors.pink,
            onPressed: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return AlertDialog(
                    backgroundColor: const Color.fromARGB(255, 209, 166, 216),
                    title: Text("تحذير"),
                    //   elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(160),
                    ),
                    iconPadding: EdgeInsets.all(55),
                    icon: Icon(Icons.access_alarm),
                    iconColor: const Color.fromARGB(255, 134, 231, 138),
                    contentTextStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 36,
                    ),
                    content: Text("هل انت متاكد"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("ok", style: TextStyle(fontSize: 36)),
                      ),
                      TextButton(
                        onPressed: () {
                          log("shaza");
                        },
                        child: Text("cancel", style: TextStyle(fontSize: 36)),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
