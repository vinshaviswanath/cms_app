import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cms/domain/request/firebase_notification_request.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/logic/fetch_pendingonsite_provider.dart';
import 'package:cms/presentation/logic/firebase_notification_provider.dart';
import 'package:cms/presentation/logic/get_attendance_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/score_provider.dart';
import 'package:cms/presentation/views/home_screen/attendance_widget.dart';
import 'package:cms/presentation/views/home_screen/carousilslider_active.dart';
import 'package:cms/presentation/views/home_screen/carousilslider_pending.dart';
import 'package:cms/presentation/views/home_screen/info_dialog.dart';
import 'package:cms/presentation/views/home_screen/lead_enq_widget.dart';
import 'package:cms/presentation/views/home_screen/myscore_widget.dart';
import 'package:cms/presentation/views/home_screen/onsite_widget.dart';
import 'package:cms/presentation/views/home_screen/support_widget.dart';
import 'package:cms/presentation/views/product_gallery/product_galleryhome_widget.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';

import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/data/logindata.dart';
import '../../logic/mpin_authset_provider.dart';

class Homescreen extends StatefulWidget {
  final String? token;
  Homescreen({super.key, required this.token});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  bool showAllContainers = false;
  LoginData? logindata;
  String? selectedValue;
  bool showContainer = true;
  @override
  void initState() {
    super.initState();
    print("${widget.token}");
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _checkMpinAndAuthStatus();
      Provider.of<ScoreProvider>(context, listen: false).myscore();
      Provider.of<FetchPendingOnsiteProvider>(context, listen: false)
          .fetchOnsiteRequests();
      Provider.of<LoginProvider>(context, listen: false).saveUsername();
      Provider.of<LoginProvider>(context, listen: false).saveshowtask();
      Provider.of<LoginProvider>(context, listen: false).saveTaskcount();
      Provider.of<GetAttendanceProvider>(context, listen: false)
          .fetchTodayCheckInTime();
      Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
          .fetchallonsite();
 
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt('userId')?.toString() ?? '';

      
      final firebaseToken = await FirebaseMessaging.instance.getToken();
      print("UserID: $userId");
      print("Firebase Token: $firebaseToken");
      Provider.of<FirebaseNotificationProvider>(context, listen: false)
          .sendNotification(FirebaseNotificationRequest(
              userId: userId, firebaseToken: firebaseToken ?? ""));
    });
  }

  Future<void> _checkMpinAndAuthStatus() async {
    final mpinSetProvider =
        Provider.of<MpinAuthSetProvider>(context, listen: false);
    await mpinSetProvider.checkMpinStatus();
    await mpinSetProvider.checkAuthStatus();
    await mpinSetProvider.saveUserName();
    //  await mpinSetProvider.saveCompanyName();
    final SharedPreferences prf = await SharedPreferences.getInstance();
    bool bottomsheetshown = prf.getBool('bottomsheet') ?? false;

    if (!bottomsheetshown &&
        !mpinSetProvider.isMpinSet &&
        !mpinSetProvider.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _AddMpinBioBottomSheet(context);
      });
      await prf.setBool('bottomsheet', true);
    }
  }

  void _AddMpinBioBottomSheet(BuildContext context) {
    final mpinSetProvider =
        Provider.of<MpinAuthSetProvider>(context, listen: false);
    showModalBottomSheet(
      isDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onPrimary,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30))),
          height: MediaQuery.of(context).size.height * 0.380,
          width: MediaQuery.of(context).size.width * double.infinity,
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(
                    Icons.close_rounded,
                    size: 35,
                    color: Color(0xfff2F52A2),
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),
              Text(
                'Want to change login?',
                style: GoogleFonts.raleway(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xfff2F52A2)),
              ),
              SizedBox(height: 20),
              Text(
                "Try MPIN or Fingerprint instead",
                style: GoogleFonts.raleway(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xfff2F52A2)),
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  if (!mpinSetProvider.isMpinSet)
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xfff00AFEF),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            minimumSize: const Size(170, 60)),
                        onPressed: () {
                          context.pop();
                          context.pushNamed("addpin").then((_) {
                            _checkMpinAndAuthStatus();
                          });
                        },
                        child: Text("Set MPIN",
                            style: GoogleFonts.raleway(
                                fontSize: 16,
                                color:
                                    Theme.of(context).colorScheme.onPrimary))),
                  if (!mpinSetProvider.isAuthenticated)
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xfff00AFEF),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            minimumSize: const Size(170, 60)),
                        onPressed: () async {
                          bool isAuthenticated =
                              await mpinSetProvider.authenticate();
                          if (isAuthenticated) {
                            context.pop();
                            _AuthSuccessBottomSheet();
                          }
                        },
                        child: Text("Use Fingerprint",
                            style: GoogleFonts.raleway(
                                fontSize: 16,
                                color:
                                    Theme.of(context).colorScheme.onPrimary))),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  void _AuthSuccessBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 1), () {
          context.pop();
        });
        return Container(
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onPrimary,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30))),
          height: MediaQuery.of(context).size.height * 0.450,
          width: MediaQuery.of(context).size.width * double.infinity,
          child: Column(children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.0650,
            ),
            Text(
              'You have successfully\n  set your Fingerprint!',
              style: GoogleFonts.raleway(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xfff3D3E8A),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.050),
            Container(
              height: 90,
              width: 85,
              child: Image.asset("assets/images/Fingerprint.png"),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.050),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: GoogleFonts.raleway(
                  fontSize: 12,
                  color: Color(0xfff3D3E8A),
                ),
                children: [
                  TextSpan(text: 'You can change login as '),
                  TextSpan(
                    text: 'Username',
                    style: GoogleFonts.raleway(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xfff3D3E8A),
                    ),
                  ),
                  TextSpan(
                    text: ' or ',
                    style: GoogleFonts.raleway(
                      fontSize: 12,
                      color: Color(0xfff3D3E8A),
                    ),
                  ),
                  TextSpan(
                    text: 'MPIN',
                    style: GoogleFonts.raleway(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xfff3D3E8A),
                    ),
                  ),
                  TextSpan(
                    text: ' later\nfrom settings page.',
                    style: GoogleFonts.raleway(
                      fontSize: 12,
                      color: Color(0xfff3D3E8A),
                    ),
                  ),
                ],
              ),
            )
          ]),
        );
      },
    );
  }

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Evening';
    }
  }

  String _formatCheckInTime(DateTime checkInTime) {
    String formattedDate =
        DateFormat('hh:mm a, d- EEEE').format(checkInTime).toLowerCase();
    return formattedDate.replaceFirst(
        formattedDate[formattedDate.indexOf('-') + 2],
        formattedDate[formattedDate.indexOf('-') + 2].toUpperCase());
  }

  Widget build(BuildContext context) {
    Provider.of<ScoreProvider>(context, listen: false).myscore();
    Provider.of<ScoreProvider>(context, listen: false).teamscore();
    final showtask = Provider.of<LoginProvider>(context).showtask;
    final taskcount = Provider.of<LoginProvider>(context).taskcount;

    return UpgradeAlert(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(children: [
          Stack(
            children: [
              Container(
                height: 280,
                width: double.infinity,
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(255, 29, 30, 91),
                        Color.fromARGB(255, 134, 134, 181),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius:
                        BorderRadius.only(bottomLeft: Radius.circular(100))),
              ),
              Positioned(
                top: -180,
                bottom: 200,
                left: 60,
                child: ClipRect(
                  clipBehavior: Clip.antiAlias,
                  child: Align(
                    alignment: Alignment.topRight,
                    heightFactor: 0.5,
                    child: CircleAvatar(
                      radius: 180,
                      backgroundColor: Color.fromARGB(255, 72, 72, 124),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: -220,
                bottom: 80,
                left: 250,
                child: ClipRect(
                  clipBehavior: Clip.antiAlias,
                  child: Align(
                    alignment: Alignment.topRight,
                    heightFactor: 0.5,
                    child: CircleAvatar(
                      radius: 240,
                      backgroundColor: Color.fromARGB(255, 88, 88, 140),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 40, left: 15, right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          Text(
                            'Hello! ${getGreeting()}',
                            style: GoogleFonts.raleway(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              showModal(
                                context: context,
                                builder: (context) => FluidDialog(
                                  defaultDecoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  rootPage: FluidDialogPage(
                                    alignment: Alignment.topRight,
                                    builder: (context) => SizedBox(
                                        height: 80,
                                        width: 160,
                                        child: InfoDialog()),
                                  ),
                                ),
                              );
                            },
                            child: Image.asset("assets/images/Person Icon.png",
                                height: 22, width: 22),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Consumer<LoginProvider>(
                        builder: (context, provider, child) {
                          if (provider.username != null) {
                            return Text(
                              provider.username ?? "",
                              style: GoogleFonts.raleway(
                                fontSize: 25,
                                color: Color(0xFFF53D1FF),
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }
                          return Text("!");
                        },
                      ),
                      Consumer<GetAttendanceProvider>(
                        builder: (context, provider, child) {
                          final checkInTime = provider.todayCheckInTime;
                          final isLoading = provider
                              .isLoading; // You need this flag in your provider

                          return Row(
                            children: [
                              Text(
                                'Check-in :',
                                style: GoogleFonts.raleway(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 5),
                              if (isLoading)
                                SizedBox(
                                    width: 14, height: 14, child: SizedBox())
                              else if (checkInTime != null)
                                Text(
                                  _formatCheckInTime(checkInTime),
                                  style: GoogleFonts.raleway(
                                    fontSize: 13,
                                    color: Colors.white,
                                  ),
                                )
                              else
                                Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 160, left: 15, right: 15),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LeadEnqwidget(),
                      SizedBox(width: 10),
                      Supportwidget(),
                      SizedBox(width: 10),
                      Onsitewidget(),
                      SizedBox(
                        width: 10,
                      ),
                      Attendancewidget(),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Consumer<FetchaAllOnsiteProvider>(
                      builder: (context, allonsiteprovider, child) {
                    final allonsitedata = allonsiteprovider.allonsites;

                    if (allonsitedata != null &&
                        allonsitedata.data!.isNotEmpty) {
                      return CarouselActiveWidget();
                    }
                    return SizedBox();
                  }),
                  Consumer<FetchPendingOnsiteProvider>(
                      builder: (context, pendingonsiteprovider, child) {
                    final pendingonsitedata =
                        pendingonsiteprovider.onsites?.data;
                    if (pendingonsitedata != null &&
                        pendingonsitedata.isNotEmpty) {
                      final data = pendingonsitedata[0];

                      if (data != null && data.status == "Pending") {
                        return Column(children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                "Upcoming Onsite Visits",
                                style: GoogleFonts.raleway(
                                    fontSize: 18,
                                    color: Color(0xFFF3D3E8A),
                                    fontWeight: FontWeight.bold),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.pushNamed('fetchonsite');
                                },
                                child: Text(
                                  "See All",
                                  style: GoogleFonts.raleway(
                                      color: Color(0XFFF2F52A2),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          CarouselPendingWidget()
                        ]);
                      }
                    }
                    return SizedBox();
                  }),
                  Consumer<ScoreProvider>(
                      builder: (context, myscoreprovider, child) {
                    final myscoredata = myscoreprovider.myscores?.data;
                    if (myscoredata != null && myscoredata.isNotEmpty) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "My Score Card",
                                  style: GoogleFonts.raleway(
                                      fontSize: 16,
                                      color: Color(0xFFF3D3E8A),
                                      fontWeight: FontWeight.bold),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.pushNamed('myscoredetail');
                                  },
                                  child: Text(
                                    "See All",
                                    style: GoogleFonts.raleway(
                                        color: Color(0XFFF2F52A2),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          MyscoreWidget(),
                        ],
                      );
                    } else {
                      return SizedBox();
                    }
                  }),
                  ProductGalleryWidget(),
                ],
              ),
            ),
          ),
          if (showtask == 1)
            GestureDetector(
              onTap: () async {
                final token = widget.token;
                final url = Uri.parse(
                    'http://manvish.mnets.in/MyTaskForApp.aspx?Token=$token');

                if (await canLaunchUrl(url)) {
                  try {
                    await launchUrl(
                      url,
                      mode: LaunchMode.inAppWebView, // Use in-app WebView
                      webViewConfiguration: const WebViewConfiguration(
                        enableJavaScript: true, // Enable JavaScript
                      ),
                    );
                  } catch (e) {
                    print('Error launching URL: $e');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to open the URL.')),
                    );
                  }
                } else {
                  print('Could not launch $url');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to open the URL.')),
                  );
                }
              },
              child: Container(
                height: 35,
                width: 120,
                decoration: BoxDecoration(
                  color: Color(0XFFF2F52A2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Center(
                      child: Text(
                        "My Tasks",
                        style: GoogleFonts.roboto(
                            fontSize: 15, color: Colors.white),
                      ),
                    ),
                    Positioned(
                      top: -10,
                      right: -10,
                      child: CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Center(
                          child: Text(
                            taskcount.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        radius: 10,
                      ),
                    ),
                  ],
                ),
              ),
            )
        ]),
      ),
    );
  }
}
