import 'package:flutter/material.dart';

class snackb extends StatelessWidget {
  const snackb({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("تم ادخال المعلومات بنجاح "),
                  duration: Duration(seconds: 4),
                  action: SnackBarAction(
                    label: "ok",
                    onPressed: () {
                      print("its done");
                    },
                  ),
                ),
              );
            },
            child: Text("show snack bar"),
          ),
        ],
      ),
    );
  }
}
