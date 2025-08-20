import 'package:empireone/app/auth/auth.dart';
import 'package:empireone/app/auth/login/views/login_form.dart';
import 'package:empireone/app/portal/portal.dart';
import 'package:flutter/material.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  @override
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
          side: BorderSide.none, // Removes border
        ),
        width: MediaQuery.of(context).size.width * .9,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.width * 0.4,
              child: DrawerHeader(
                decoration:
                    BoxDecoration(color: Color.fromARGB(255, 22, 96, 157)),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Scaffold.of(context).closeDrawer();
                            },
                            child: Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            width: 15,
                          ),
                          Text(
                            'Marlou Pepito',
                            style: TextStyle(color: Colors.white),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.badge,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              title: const Text(
                'Applicant',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 0,
              onTap: () {
                // _onItemTapped(0);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ApplicantLayout(),
                  ),
                );
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.home,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              title: const Text(
                'Homepage',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 1,
              onTap: () {
                // _onItemTapped(1);
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomepageLayout(),
                  ),
                );
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.card_giftcard,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Engagement',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                // _onItemTapped(2);
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EngagementLayout(),
                  ),
                );
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.credit_card,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Finance',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                // _onItemTapped(2);
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FinanceLayout(),
                  ),
                );
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.money_outlined,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Accounting',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                // _onItemTapped(2);
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AccountingLayout(),
                  ),
                );
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.confirmation_num,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Ticketing',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.medical_services,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'HMO',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.report,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Incident Report',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
              },
            ),
            Divider(height: 0),
            ListTile(
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Color.fromARGB(255, 22, 96, 157),
              ),
              leading: Icon(
                Icons.comment,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Suggestions',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
              },
            ),
            Divider(height: 0),
            ListTile(
              leading: Icon(
                Icons.power_settings_new,
                color: Color.fromRGBO(22, 96, 157, 1),
              ),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Color.fromARGB(255, 22, 96, 157),
                ),
              ),
              selected: _selectedIndex == 2,
              onTap: () {
                // _onItemTapped(2);
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AuthLoginPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
