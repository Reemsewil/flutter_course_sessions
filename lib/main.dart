import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;

    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Row(
              children: [
                Container(
                  height: height * 0.14,
                  width: width * 0.15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                  ),
                ),
                Container(
                  width: width * 0.85,
                  height: height * 0.14,
                  color: Colors.blue,
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          "sponserd by",
                          style: TextStyle(color: Colors.white),
                        ),
                        Container(
                          width: width * 0.19,
                          height: height * 0.08,
                          color: Colors.white,
                          child: Center(
                            child: Text(
                              "PSIPHONE",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Container(
              width: width * 0.6,
              height: height * 0.5,
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(255, 202, 200, 200),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 60.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.access_alarm, size: 30),

                          Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: Container(
                              child: Row(
                                children: [
                                  Text(
                                    "PSIPHON IS ",
                                    style: TextStyle(fontSize: 40),
                                  ),
                                  Text(
                                    "CONNECTED",
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 40,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Container(
                              child: Text(
                                ".......................................",
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(22.0),
                            child: Container(
                              width: width * 0.25,
                              height: height * 0.08,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Center(
                                child: Container(
                                  //  margin: EdgeInsets.all(11),
                                  child: Text(
                                    "DISCONNCTED",
                                    style: TextStyle(
                                      fontSize: 30,
                                      color: const Color.fromARGB(
                                        255,
                                        255,
                                        255,
                                        255,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
