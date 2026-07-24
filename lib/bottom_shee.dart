import 'package:flutter/material.dart';

class BottomShee extends StatelessWidget {
  BottomShee({super.key});
  GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldkey,
      body: Column(
        children: [
          MaterialButton(
            textColor: Colors.deepPurpleAccent,
            child: Text("data"),
            onPressed: () {
              scaffoldkey.currentState!.showBottomSheet(
                (context) => Container(
                  padding: EdgeInsets.all(20),
                  height: 250,
                  width: 250,
                  color: Colors.yellow,
                  child: Column(
                    children: [
                      TextButton(onPressed: () {}, child: Text("choose image")),
                      TextButton(
                        onPressed: () {},
                        child: Text("choose from gallery"),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text("choose from camera"),
                      ),
                    ],
                  ),
                ),
                //  Container(height: 380, width: 380, color: Colors.pink),
              );
            },
          ),
        ],
      ),
    );
  }
}
