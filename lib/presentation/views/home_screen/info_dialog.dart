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
    await prefs.remove('userName');

    await prefs.remove('pin');
    await prefs.remove('isAuthenticated');
    context.go("/login");
  }

  Future<void> _showLogoutConfirmationDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return UnconstrainedBox(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: 344,
              height: 350,
              child: AlertDialog(
                backgroundColor: Colors.white,
                title: Center(
                  child: Column(
                    children: [
                      Text(
                        "Logout?",
                        style: GoogleFonts.raleway(
                            color: Color(0XFF2F52A2),
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        "We will meet you soon again",
                        style: GoogleFonts.raleway(
                            color: Color(0XFFF98A6BE), fontSize: 16),
                      ),
                    ],
                  ),
                ),
                actions: <Widget>[
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.pop();
                          },
                          child: Container(
                            width: 100,
                            height: 50,
                            child: Center(
                              child: Text(
                                "Cancel",
                                style: GoogleFonts.raleway(
                                    color: Color(0Xffffffff)),
                              ),
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadiusDirectional.circular(13),
                              color: Color(0XFF2F52A2),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        GestureDetector(
                          onTap: () {
                            logout(context);
                          },
                          child: Container(
                            width: 100,
                            height: 55,
                            child: Center(
                              child: Text(
                                "Logout",
                                style: GoogleFonts.raleway(
                                    color: Color(0Xffffffff)),
                              ),
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadiusDirectional.circular(13),
                              color: Color(0XFF2F52A2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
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
          GestureDetector(
            onTap: () {
              context.pushNamed("changepin");
              context.pop();
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.edit,
                  color: Color(0xFFF3D3E8A),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Change MPIN',
                  style: GoogleFonts.raleway(
                      fontSize: 14, color: Color(0XFFF707070)),
                ),
              ],
            ),
          ),
          Divider(
            endIndent: 10,
            indent: 10,
          ),
          // GestureDetector(
          //   onTap: () {},
          //   child: Row(
          //     children: [
          //       SizedBox(
          //         width: 10,
          //       ),
          //       Icon(
          //         Icons.light_mode,
          //         color: Color(0xFFF3D3E8A),
          //         size: 14,
          //       ),
          //       SizedBox(
          //         width: 5,
          //       ),
          //       Text(
          //         'Change Mode',
          //         style: GoogleFonts.raleway(
          //             fontSize: 14, color: Color(0XFFF707070)),
          //       ),
          //     ],
          //   ),
          // ),
          // Divider(
          //   endIndent: 10,
          //   indent: 10,
          // ),
          GestureDetector(
            onTap: () {
              context.pop();
              _showLogoutConfirmationDialog(context);
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.logout_rounded,
                  color: Color(0XFFFEC3333),
                  size: 14,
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
          ),
        ],
      ),
    );
  }
}
