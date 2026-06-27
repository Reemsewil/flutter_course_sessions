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
      title: 'Flutter Demo',
      home: MyWidget(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  //padding widget vs padding as parameter vs margin

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          color: Colors.amber,
          child: Row(
            //  crossAxisAlignment: CrossAxisAlignment.center,
            //    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   mainAxisAlignment: MainAxisAlignment.start,
            //  mainAxisAlignment: MainAxisAlignment.end,
            //mainAxisAlignment: MainAxisAlignment.center,
            //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                color: Colors.red,
                child: Text("the first box"),
                //     width: width * 0.2,
                height: 35,
              ),
              //      SizedBox(height: 0.02 * height, width: 6),
              Container(
                height: 100,
                child: VerticalDivider(
                  thickness: 14,
                  //   height: 23,
                  color: Colors.pink,
                  //   indent: 30,
                ),
              ),
              Container(
                //  margin: EdgeInsets.symmetric(horizontal: 100, vertical: 100),
                color: Color(0xFF9556C6),
                child: Text("the second box"),
                height: 40,
                //   width: width / 3,
              ),
              //  Spacer(flex: 2),
              Container(
                //  padding: const EdgeInsets.all(68.0),
                color: Colors.black,
                child: Text("the third box"),
                //       width: width / 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
