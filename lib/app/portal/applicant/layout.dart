import 'package:empireone/_static/lib.dart';
import 'package:empireone/app/portal/applicant/profile/views/applicant_profile.dart';
import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class ApplicantLayout extends StatefulWidget {
  const ApplicantLayout({super.key});

  @override
  State<ApplicantLayout> createState() => _ApplicantLayoutState();
}

class _ApplicantLayoutState extends State<ApplicantLayout> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    print('applicant');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          'Hi Marlou',
          style: TextStyle(color: Colors.white),
        ),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(
                Icons.menu,
                color: Colors.white,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: 0,
        items: <Widget>[
          Icon(Icons.work_history_outlined,
              size: 30, color: Colors.white), //job posting
          Icon(Icons.checklist, size: 30, color: Colors.white), //assessment
          Icon(Icons.create_new_folder_outlined,
              size: 30, color: Colors.white), //application
          Icon(Icons.account_circle_outlined,
              size: 30, color: Colors.white) //profile
        ],
        color: primaryColor,
        buttonBackgroundColor: primaryColor,
        backgroundColor: Colors.white,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) => true,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  height: 15,
                ),
                if (_page == 0) ApplicantPage(),
                if (_page == 1) Text('applicant2'),
                if (_page == 2) Text('applicant3'),
                if (_page == 3) const ProfileApplicantProfile(),
              ],
            ),
          ),
        ),
      ),
      drawer: SideBar(),
    );
  }
}
