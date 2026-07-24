
import 'dart:developer';

import 'package:flutter/material.dart';

class formfield extends StatelessWidget {
  formfield({super.key});
  GlobalKey<FormState> formstate = GlobalKey();
  String? num;
  String email = "";
  String username = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        autovalidateMode: AutovalidateMode.always,
        key: formstate,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: "email",
                hintStyle: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a email";
                }
                return null;
              },
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: "username",
                hintStyle: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a username";
                }
                if (!RegExp(r'[A-Z]').hasMatch(value)) {
                  return "Must contain at least one uppercase letter";
                }
                return null;
              },
            ),
            TextFormField(
              // controller: ,
              decoration: InputDecoration(
                hintText: "number",
                hintStyle: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onSaved: (val) {
                num = val;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a username";
                }
                if (value.length < 8) {
                  return "Must be at least 8 characters";
                }

                return null;
              },
            ),
            TextFormField(
              onTap: () {
                log("the textfield entered");
              },
              obscureText: true,
              textAlign: TextAlign.center,
              //    readOnly: true,
              // controller: ,
              decoration: InputDecoration(
                hintText: "password",
                hintStyle: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onSaved: (val) {
                num = val;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a username";
                }

                return null;
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MaterialButton(
                onPressed: () {
                  if (formstate.currentState!.validate()) {
                    formstate.currentState!.save();
                    print("valid0000000000000000000000000000");
                  } else {
                    print("Not Validd000000000000000000");
                  }
                },
                child: Text("sign up"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
