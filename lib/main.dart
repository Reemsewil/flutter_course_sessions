// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(title: 'Flutter Demo', home: MyHomePage());
//   }
// }

// class MyHomePage extends StatelessWidget {
//   List emplue = [
//     {"name": "ahmad", "age": "25"},
//     {"name": "samer", "age": "5"},
//     {"name": "muayad", "age": "15"},
//     {"name": "shaza", "age": "20"},
//     {"name": "samer", "age": "5"},
//     {"name": "muayad", "age": "15"},
//     {"name": "shaza", "age": "20"},
//     {"name": "samer", "age": "5"},
//     {"name": "muayad", "age": "15"},
//     {"name": "shaza", "age": "20"},
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: ListView(
//         children: [
//           Text("nnnnnnnnnnnnnnnnnnnn"),
//           Container(
//             // height: 250,
//             child: ListView.separated(
//               shrinkWrap: true,
//               // physics: NeverScrollableScrollPhysics(),
//               separatorBuilder: (context, index) {
//                 return Text("lkjhhhhhhhhhhhhhhhhhhhhhh");
//               },
//               itemCount: emplue.length,
//               itemBuilder: (context, index) {
//                 return Container(
//                   height: 90,
//                   color:
//                       index.isOdd
//                           ? Color.fromARGB(255, 187, 43, 187)
//                           : Colors.amber,

//                   child: Text(
//                     emplue[index]["name"],
//                     textAlign: TextAlign.center,
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  List emplue = [
    {"name": "ahmad", "age": "25"},
    {"name": "samer", "age": "5"},
    {"name": "muayad", "age": "15"},
    {"name": "shaza", "age": "20"},
    {"name": "samer", "age": "5"},
    {"name": "muayad", "age": "15"},
    {"name": "shaza", "age": "20"},
    {"name": "samer", "age": "5"},
    {"name": "muayad", "age": "15"},
    {"name": "shaza", "age": "20"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // height: 250,
        child: GridView.builder(
          scrollDirection: Axis.vertical,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            //     mainAxisExtent: 50,
            childAspectRatio: 2,
          ),
          // shrinkWrap: true,

          // physics: NeverScrollableScrollPhysics(),
          itemCount: emplue.length,
          itemBuilder: (context, index) {
            return Container(
              height: 90,
              color:
                  index.isOdd
                      ? Color.fromARGB(255, 187, 43, 187)
                      : Colors.amber,

              child: Text(emplue[index]["name"], textAlign: TextAlign.center),
            );
          },
        ),
      ),
    );
  }
}
