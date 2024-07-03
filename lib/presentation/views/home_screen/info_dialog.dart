import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InfoDialog extends StatefulWidget {
  const InfoDialog({Key? key}) : super(key: key);

  @override
  State<InfoDialog> createState() => _InfoDialogState();
}

class _InfoDialogState extends State<InfoDialog> {
  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('isLoggedIn', false);
    prefs.remove('username');
    context.go("/login");
  }

  Future<void> _showLogoutConfirmationDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color(0xFFF2F5FC),
          title: Text(
            "hedding",
          ),
          content: Text("going to logout?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text("no"),
            ),
            TextButton(
              onPressed: () {
                logout(context);
                context.pop();
              },
              child: Text("yes"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 10,
              ),
              Icon(
                Icons.edit_note_sharp,
                color: Color(0xFFF3D3E8A),
                size: 14,
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Edit Profile',
                style: GoogleFonts.raleway(
                    fontSize: 14, color: Color(0XFFF707070)),
              ),
            ],
          ),
          Divider(
            endIndent: 10,
            indent: 10,
          ),
          Row(
            children: [
              SizedBox(
                width: 10,
              ),
              Icon(
                Icons.light_mode,
                color: Color(0xFFF3D3E8A),
                size: 14,
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Change Mode',
                style: GoogleFonts.raleway(
                    fontSize: 14, color: Color(0XFFF707070)),
              ),
            ],
          ),
          Divider(
            endIndent: 10,
            indent: 10,
          ),
          Row(
            children: [
              SizedBox(
                width: 10,
              ),
              IconButton(
                icon: Icon(
                  Icons.logout_rounded,
                  color: Color(0XFFFEC3333),
                  size: 14,
                ),
                onPressed: () {
                  _showLogoutConfirmationDialog(context);
                },
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Logout',
                style: GoogleFonts.raleway(
                    fontSize: 14, color: Color(0XFFF707070)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
