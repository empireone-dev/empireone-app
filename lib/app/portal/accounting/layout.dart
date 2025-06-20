import 'package:empireone/_static/lib.dart';
import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class AccountingLayout extends StatefulWidget {
  const AccountingLayout({super.key});

  @override
  State<AccountingLayout> createState() => _AccountingLayoutState();
}

class _AccountingLayoutState extends State<AccountingLayout> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    print('applicant');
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
          Icon(Icons.account_balance_wallet,
              size: 30, color: Colors.white), //job posting
          Icon(Icons.chat, size: 30, color: Colors.white),
          Icon(Icons.account_circle_outlined,
              size: 30, color: Colors.white) //profile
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
              if (_page == 0) Text('Accounting1'),
              if (_page == 1) Text('Accounting2'),
              if (_page == 2) Text('Accounting3'),
            ],
          ),
        ),
      ),
      drawer: SideBar(),
    );
  }
}
