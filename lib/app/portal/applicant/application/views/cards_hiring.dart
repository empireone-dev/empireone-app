import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';

class CardsHiring extends StatefulWidget {
  const CardsHiring({super.key});

  @override
  State<CardsHiring> createState() => _CardsHiringState();
}

class _CardsHiringState extends State<CardsHiring> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const ListTile(
            // leading: Icon(Icons.album),
            title: Text(
              'Hiring Urgent: Non Voice CSR!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
            ),
            // trailing: Text('data'),
            subtitle: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Title Subtitle',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Colors.purple,
                            width: 2, // Outline color
                          ),
                          borderRadius: BorderRadius.all(
                              Radius.circular(10)), // Fixed radius
                        ),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                          child: Text(
                            'Vacant: 20',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Card(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Colors.blue,
                            width: 2, // Outline color
                          ),
                          borderRadius: BorderRadius.all(
                              Radius.circular(10)), // Fixed radius
                        ),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                          child: Text(
                            'Applicants: 50',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Card(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Colors.green,
                            width: 2, // Outline color
                          ),
                          borderRadius: BorderRadius.all(
                              Radius.circular(10)), // Fixed radius
                        ),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                          child: Text(
                            'Passed: 50',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.")
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                TextButton(
                  child: const Text('Show More'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShowMoreHiring(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: Color.fromARGB(255, 22, 96, 157),
                        width: 2), // Outline color
                    foregroundColor:
                        Color.fromARGB(255, 22, 96, 157), // Text color
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Apply Now'),
                  onPressed: () {
                    /* ... */
                  },
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
