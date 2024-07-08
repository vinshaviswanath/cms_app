import 'package:animations/animations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cms/presentation/logic/fetch_onsite_provider.dart';
import 'package:cms/presentation/views/create_Lead_screen/create_lead.dart';
import 'package:cms/presentation/views/create_support_screen/create_support.dart';
import 'package:cms/presentation/views/home_screen/info_dialog.dart';
import 'package:cms/presentation/views/product_type_screen/product_type.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late Future<String?> _usernameFuture;
  bool showAllContainers = false;
  int _currentIndex = 0;
  final CarouselController _controller = CarouselController();
  String? selectedValue;
  final List<String> items = [
    'Edit profile',
    'change mode',
    'Logout',
  ];
  @override
  void initState() {
    super.initState();
    _usernameFuture = _getUsername();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final onsiteprovider =
          Provider.of<FetchOnsiteProvider>(context, listen: false);
      onsiteprovider.fetchOnsiteRequests();
    });
  }

  Future<String?> _getUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  Widget build(BuildContext context) {
    final onsiteprovider = Provider.of<FetchOnsiteProvider>(context);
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
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        FutureBuilder<String?>(
                          future: _usernameFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return CircularProgressIndicator();
                            } else if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}');
                            } else if (!snapshot.hasData ||
                                snapshot.data == null) {
                              return Text(
                                'No username found',
                                style: GoogleFonts.raleway(
                                  fontSize: 24,
                                  color: Color(0xFFF53D1FF),
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            } else {
                              return Text(
                                snapshot.data!,
                                style: GoogleFonts.raleway(
                                  fontSize: 24,
                                  color: Color(0xFFF53D1FF),
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            }
                          },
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
                        Row(
                          children: [
                            Container(
                              width: 158,
                              height: 208,
                              decoration: BoxDecoration(
                                color: Color(0xFFFB9E5F2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                          color: Color(0xFFF8AC4D4),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Icon(
                                        Icons.person,
                                        size: 50,
                                        color: Color(0xFFF4D90A2),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Column(
                                      children: [
                                        Text(
                                          'Lead',
                                          style: GoogleFonts.raleway(
                                            color: Color(0xFFF5FA9BC),
                                            fontSize: 19,
                                          ),
                                        ),
                                        Text(
                                          "Generation",
                                          style: GoogleFonts.raleway(
                                            color: Color(0xFFF5FA9BC),
                                            fontSize: 19,
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    CircleAvatar(
                                      backgroundColor: Color(0xFFF8AC4D4),
                                      radius: 15,
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductTypesPage(),
                                            ),
                                          );
                                        },
                                        color: Colors.white,
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              width: 158,
                              height: 208,
                              decoration: BoxDecoration(
                                color: Color(0XFFFCCE8C1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                          color: Color(0xFFFB6C9AD),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Icon(
                                        Icons.headset_mic_rounded,
                                        size: 50,
                                        color: Color(0xFFF83AB74),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Column(
                                      children: [
                                        Text(
                                          'Support',
                                          style: GoogleFonts.raleway(
                                            color: Color(0xFFF83AB74),
                                            fontSize: 19,
                                          ),
                                        ),
                                        Text(
                                          'Registration',
                                          style: GoogleFonts.raleway(
                                            color: Color(0xFFF83AB74),
                                            fontSize: 19,
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    CircleAvatar(
                                      backgroundColor: Color(0xFFFB6C9AD),
                                      radius: 15,
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CreateLead(),
                                            ),
                                          );
                                        },
                                        color: Colors.white,
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 10),
                        Row(
                          children: [
                            Container(
                              width: 158,
                              height: 208,
                              decoration: BoxDecoration(
                                color: Color(0xFFFE2D3F9),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                          color: Color(0xFFFBEA9E0),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Icon(
                                        Icons.edit_note_sharp,
                                        size: 50,
                                        color: Color(0xFFF7E5BB8),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Onsite',
                                      style: GoogleFonts.raleway(
                                        color: Color(0xFFF7E5BB8),
                                        fontSize: 19,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    CircleAvatar(
                                      backgroundColor: Color(0xFFFBEA9E0),
                                      radius: 15,
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CreateSupport(),
                                            ),
                                          );
                                        },
                                        color: Colors.white,
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 11,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Container(
                              width: 158,
                              height: 208,
                              decoration: BoxDecoration(
                                color: Color(0xFFFB9D5FF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                          color: Color(0xFFFABBFDF),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Icon(
                                        Icons.calendar_month_sharp,
                                        size: 50,
                                        color: Color(0xFFF5777AC),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Attendance',
                                      style: GoogleFonts.raleway(
                                        color: Color(0xFFF5777AC),
                                        fontSize: 19,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    CircleAvatar(
                                      backgroundColor: Color(0XFFF869FC5),
                                      radius: 15,
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CreateSupport(),
                                            ),
                                          );
                                        },
                                        color: Colors.white,
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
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
            onsiteprovider.onsites.isEmpty
                ? CarouselSlider(
                    items: [
                      Container(
                        width: 343,
                        height: 115,
                        decoration: BoxDecoration(
                          color: Color(0XfffF6F8FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'No onsite requests available!!...',
                            style: GoogleFonts.raleway(
                              color: Color(0XFFF98A6BE),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                    ],
                    options: CarouselOptions(
                      height: 115,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      viewportFraction: 0.8,
                      aspectRatio: 16 / 9,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                  )
                : CarouselSlider(
                    options: CarouselOptions(
                      height: 115,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      viewportFraction: 0.8,
                      aspectRatio: 16 / 9,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: onsiteprovider.onsites.take(3).map((onsite) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: 343,
                            height: 115,
                            decoration: BoxDecoration(
                              color: Color(0XfffF6F8FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 10, top: 10),
                                  child: Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      color: Color(0XFFFA2BAFF),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 10, top: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        onsite.customerName,
                                        style: GoogleFonts.raleway(
                                            color: Color(0xFFF2F52A2),
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        'Contact: ${onsite.contactPerson}',
                                        style: TextStyle(
                                            color: Color(0xFFF98A6BE),
                                            fontSize: 11),
                                      ),
                                      Text(
                                        'Status: ${onsite.status}',
                                        style: TextStyle(
                                            color: Color(0XFFF98A6BE),
                                            fontSize: 11),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 30, top: 30),
                                  child: CircleAvatar(
                                    backgroundColor: Color(0XFFF00AFEF),
                                    radius: 14,
                                    child: Center(
                                      child: IconButton(
                                        onPressed: () {},
                                        color: Colors.white,
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 11,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
            DotsIndicator(
              dotsCount: 3,
              position: _currentIndex,
              decorator: DotsDecorator(
                  activeColor: Color(0XFFFA2BAFF),
                  color: Color(0XFFF2F52A2),
                  size: Size.square(6.0)),
            ),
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
