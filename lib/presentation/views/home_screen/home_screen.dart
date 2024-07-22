import 'package:animations/animations.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/views/home_screen/attendance_widget.dart';
import 'package:cms/presentation/views/home_screen/carousilslider.dart';
import 'package:cms/presentation/views/home_screen/info_dialog.dart';
import 'package:cms/presentation/views/home_screen/lead_widget.dart';
import 'package:cms/presentation/views/home_screen/onsite_widget.dart';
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
  int _currentIndex = 0;
  String? selectedValue;
  final List<String> items = [
    'Edit profile',
    'change mode',
    'Logout',
  ];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
          .fetchallonsite();
    });
  }

  Widget build(BuildContext context) {
    final allonsiteprovider = Provider.of<FetchaAllOnsiteProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: PageScrollPhysics(),
        child: Column(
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
                    padding:
                        const EdgeInsets.only(top: 40, left: 15, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Hello! Goodmorning',
                              style: GoogleFonts.raleway(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            Spacer(),
                            Icon(
                              Icons.notifications_none,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(
                              width: 20,
                            ),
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
                                          height: 120,
                                          width: 200,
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
                        Text(
                          'Vinsha',
                          style: GoogleFonts.raleway(
                            fontSize: 24,
                            color: Color(0xFFF53D1FF),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Check-in:',
                          style: GoogleFonts.raleway(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          width: 340,
                          height: 56,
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
            Consumer<FetchaAllOnsiteProvider>(
                builder: (context, allonsiteprovider, child) {
              final allonsitedata = allonsiteprovider.allonsites?.data;

              if (allonsitedata != null) {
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
            Column(
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Product Gallery",
                          style: GoogleFonts.raleway(
                              color: Color(0xFFF3D3E8A),
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "See All",
                          style: GoogleFonts.raleway(
                              color: Color(0XFFF2F52A2),
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Container(
                            height: 90,
                            width: 110,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: Color(0xFFFFFECEC)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Container(
                            height: 90,
                            width: 110,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: Color(0xFFFEAEAFF)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Container(
                            height: 90,
                            width: 110,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: Color(0xFFFFFEAFF)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
