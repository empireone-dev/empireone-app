import 'package:empireone/_static/lib.dart';
import 'package:flutter/material.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(backgroundImage), // Your image path
            fit: BoxFit.cover, // Adjust as needed (cover, contain, fill, etc.)
          ),
        ),
        child: Center(
            child: Padding(
          padding: EdgeInsets.all(15),
          child: GestureDetector(
            child: Text(
              'hello',
              style: TextStyle(color: Colors.white),
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        )),
      ),
    );
  }
}
