import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';

class CardsHiring extends StatefulWidget {
  const CardsHiring({super.key});

  @override
  State<CardsHiring> createState() => _CardsHiringState();
}

class _CardsHiringState extends State<CardsHiring> {
  bool _expanded = false; // Track accordion state

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const ListTile(
            title: Text(
              'Hiring Urgent: Non Voice CSR!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
            ),
            subtitle: Text(
              'Title Subtitle',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            children: [
              _buildStatCard("Vacant: 20", Colors.purple),
              _buildStatCard("Applicants: 50", Colors.blue),
              _buildStatCard("Passed: 50", Colors.green),
            ],
          ),

          Container(
            child: ExpansionTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide.none, // remove default black divider
              ),
              collapsedShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide.none,
              ),
              initiallyExpanded: false,
              title: const Text(
                "",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "This is the detailed content inside the accordion.",
                  ),
                ),
                const SizedBox(height: 8.0),

                Row(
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
                        side: const BorderSide(
                          color: Color.fromARGB(255, 22, 96, 157),
                          width: 2,
                        ),
                        foregroundColor: const Color.fromARGB(255, 22, 96, 157),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: const Text('Apply Now'),
                      onPressed: () {
                        // TODO: Handle apply action
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatCard(String text, Color color) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color, width: 2),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
