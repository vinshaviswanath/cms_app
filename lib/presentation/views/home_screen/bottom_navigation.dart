import 'package:cms/presentation/views/fetch_lead_screen/fetch_lead.dart';
import 'package:cms/presentation/views/fetch_onsite.dart/fetch_onsite.dart';
import 'package:cms/presentation/views/fetch_support_screen/fetch_support.dart';
import 'package:cms/presentation/views/get_attendence/get_attendence.dart';
import 'package:cms/presentation/views/home_screen/home_screen.dart';
import 'package:flutter/material.dart';

class CustomBottomBar extends StatefulWidget {
  @override
  _CustomBottomBarState createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  int _currentIndex = 0;

  final List _pages = [
    Homescreen(),
    FetchLead(),
    Fetchsupport(),
    FetchOnsite(),
    AttendancePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFFF00AFEF),
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Lead',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic_rounded),
            label: 'Support',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note_sharp),
            label: 'Onsite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_sharp),
            label: 'Attendance',
          ),
        ],
      ),
    );
  }
}
