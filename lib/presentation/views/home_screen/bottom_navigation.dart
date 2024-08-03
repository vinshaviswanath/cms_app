import 'package:cms/presentation/views/fetch_allonsite.dart/fetch_allonsite.dart';
import 'package:cms/presentation/views/fetch_lead_screen/fetch_lead.dart';
import 'package:cms/presentation/views/fetch_support_screen/fetch_support.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendnace.dart';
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
    FetchAllOnsite(),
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
