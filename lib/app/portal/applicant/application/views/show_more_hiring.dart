import 'package:flutter/material.dart';

class ShowMoreHiring extends StatefulWidget {
  const ShowMoreHiring({super.key});

  @override
  State<ShowMoreHiring> createState() => _ShowMoreHiringState();
}

class _ShowMoreHiringState extends State<ShowMoreHiring> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Job Details',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromARGB(255, 22, 96, 157),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Title of the Job',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            )
          ],
        ),
      ),
    );
  }
}
