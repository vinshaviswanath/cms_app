import 'package:animations/animations.dart';
import 'package:cms/presentation/logic/fetch_pendingonsite_provider.dart';
import 'package:cms/presentation/logic/get_attendance_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/views/home_screen/attendance_widget.dart';
import 'package:cms/presentation/views/home_screen/carousilslider.dart';
import 'package:cms/presentation/views/home_screen/info_dialog.dart';
import 'package:cms/presentation/views/home_screen/lead_widget.dart';
import 'package:cms/presentation/views/home_screen/onsite_widget.dart';
import 'package:cms/presentation/views/home_screen/product_gallery/product_galleryhome_widget.dart';
import 'package:cms/presentation/views/home_screen/support_widget.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  bool showAllContainers = false;

  String? selectedValue;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchPendingOnsiteProvider>(context, listen: false)
          .fetchOnsiteRequests();
      Provider.of<LoginProvider>(context, listen: false).saveUsername();
      Provider.of<GetAttendanceProvider>(context, listen: false)
          .fetchTodayCheckInTime();
    });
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
      return 'Good Night';
    }
  }

  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 361,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Color(0xFFF3D3E8A),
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
                          // Icon(
                          //   Icons.notifications_none,
                          //   color: Colors.white,
                          //   size: 20,
                          // ),
                          // SizedBox(
                          //   width: 20,
                          // ),
                          IconButton(
                            onPressed: () {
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
                                        height: 40,
                                        width: 130,
                                        child: InfoDialog()),
                                  ),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.person_outline_rounded,
                              size: Theme.of(context)
                                  .iconTheme
                                  .copyWith(size: 20)
                                  .size,
                              color: Theme.of(context)
                                  .iconTheme
                                  .copyWith(color: Colors.white)
                                  .color,
                            ),
                          ),
                        ],
                      ),
                      Consumer<LoginProvider>(
                        builder: (context, provider, child) {
                          if (provider.username != null) {
                            return Text(
                              provider.username ?? "",
                              style: GoogleFonts.raleway(
                                fontSize: 24,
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
                          final checkInTimeString = checkInTime != null
                              ? '${checkInTime.hour.toString().padLeft(2, '0')}:${checkInTime.minute.toString().padLeft(2, '0')}'
                              : 'No Check-In';
                          return Text(
                            'Check-in: $checkInTimeString',
                            style: GoogleFonts.raleway(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.910,
                        height: MediaQuery.of(context).size.height * 0.070,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: Color(0xFFF7070A7),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: GoogleFonts.raleway(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                            suffixIcon: Icon(
                              Icons.search,
                              size: 18,
                              color: Colors.white,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 16, horizontal: 16),
                          ),
                          style: GoogleFonts.raleway(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 220, left: 15, right: 15),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Leadwidget(),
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
                  Consumer<FetchPendingOnsiteProvider>(
                      builder: (context, pendingonsiteprovider, child) {
                    final pendingonsitedata =
                        pendingonsiteprovider.onsites?.data;

                    if (pendingonsitedata != null &&
                        pendingonsitedata.isNotEmpty) {
                      return Column(children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Upcoming Onsite Visits",
                              style: GoogleFonts.raleway(
                                  fontSize: 20,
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
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        CarouselSliderWidget()
                      ]);
                    }
                    return SizedBox();
                  }),
                  ProductGalleryWidget(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
