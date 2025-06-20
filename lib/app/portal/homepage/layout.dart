import 'package:empireone/_static/lib.dart';
import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class HomepageLayout extends StatefulWidget {
  const HomepageLayout({super.key});

  @override
  State<HomepageLayout> createState() => _HomepageLayoutState();
}

class _HomepageLayoutState extends State<HomepageLayout> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    print('homepage');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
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
          Icon(Icons.campaign, size: 30, color: Colors.white), //job posting
          Icon(Icons.newspaper_outlined,
              size: 30, color: Colors.white), //assessment
          Icon(Icons.calendar_month, size: 30, color: Colors.white),
        ],
        color: Colors.blue.shade900,
        buttonBackgroundColor: Colors.blue.shade900,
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
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (_page == 0) Text('homepage1'),
              if (_page == 1) Text('homepage2'),
              if (_page == 2) Text('homepage3'),
              if (_page == 3) Text('homepage4'),
            ],
          ),
        ),
      ),
      drawer: SideBar(),
    );
  }
}
