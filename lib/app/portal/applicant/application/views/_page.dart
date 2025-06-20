import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';

class ApplicantPage extends StatefulWidget {
  const ApplicantPage({super.key});

  @override
  State<ApplicantPage> createState() => _ApplicantPageState();
}

class _ApplicantPageState extends State<ApplicantPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
        CardsHiring(),
      ],
    );
  }
}
