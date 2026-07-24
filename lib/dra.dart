import 'package:flutter/material.dart';

class dra extends StatelessWidget {
  dra({super.key});
  GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldkey,
      drawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    width: 60,
                    height: 60,
                    child: ClipRRect(
                      child: Image.asset(
                        "",
                        errorBuilder: (context, error, stackTrace) {
                          return FlutterLogo();
                        },
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListTile(
                  title: Text("reem ajjw"),
                  subtitle: Text("ajreem15@mail.com"),
                ),
              ),
              // MaterialButton
              ListTile(
                title: Text("reem ajjw"),
                subtitle: Text("ajreem15@mail.com"),
                leading: Icon(Icons.abc),
              ),
              ListTile(
                title: Text("reem ajjw"),
                subtitle: Text("ajreem15@mail.com"),
                leading: Icon(Icons.abc),
              ),
              ListTile(
                title: Text("reem ajjw"),
                subtitle: Text("ajreem15@mail.com"),
                leading: Icon(Icons.abc),
              ),
              ListTile(
                title: Text("reem ajjw"),
                subtitle: Text("ajreem15@mail.com"),
                leading: Icon(Icons.abc),
              ),
            ],
          ),
        ),
      ),
      //  appBar: AppBar(title: Text("")),
      body: Column(
        children: [
          Center(
            child: MaterialButton(
              child: Text("open me "),
              color: Colors.pink,
              textColor: Colors.black,

              onPressed: () {
                scaffoldkey.currentState!.openDrawer();
              },
            ),
          ),
        ],
      ),
    );
  }
}
