import 'package:flutter/material.dart';

class listtile_wid extends StatelessWidget {
  const listtile_wid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ListTile(
            //    style: ListTileStyle(),
            // focusColor: Colors.pink,
            title: Text("Item 0"),
            subtitle: Text("Item description"),
            trailing: Icon(Icons.more_vert),
            leading: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.purple,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text("1", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
