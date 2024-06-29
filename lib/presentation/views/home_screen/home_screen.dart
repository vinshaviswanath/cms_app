import 'package:carousel_slider/carousel_slider.dart';
import 'package:cms/presentation/views/create_Lead_screen/create_lead.dart';
import 'package:cms/presentation/views/create_support_screen/create_support.dart';
import 'package:cms/presentation/views/fetch_lead_screen/fetch_lead.dart';
import 'package:cms/presentation/views/fetch_support_screen/fetch_support.dart';
import 'package:cms/presentation/views/home_screen/bottom_navigation.dart';
import 'package:cms/presentation/views/product_type_screen/product_type.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Homescreen()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FetchLead()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Fetchsupport()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CreateLead()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CreateSupport()),
        );
        break;
      default:
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    _usernameFuture = _getUsername();
  }

  Future<String?> _getUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                        const EdgeInsets.only(top: 60, left: 15, right: 15),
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
                            Icon(
                              Icons.person_outline_rounded,
                              color: Colors.white,
                              size: 20,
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
            SizedBox(height: 10),
            Container(
              width: 330,
              height: 87,
              color: Color(0xFFFF4F5F7),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nandilath G-Mart - Tally Installation",
                          style: GoogleFonts.raleway(
                              color: Color(0xFFF2F52A2),
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Date: Today, 16-June-2024",
                                  style: GoogleFonts.raleway(
                                      color: Color(0xFFF98A6BE), fontSize: 11),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.alarm,
                                      color: Color(0xFFF2F52A2),
                                      size: 20,
                                    ),
                                    Text(
                                      "Check In: 09:10 am",
                                      style: GoogleFonts.raleway(
                                          color: Color(0xFFF98A6BE),
                                          fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(width: 30),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Status: Active",
                                  style: GoogleFonts.raleway(
                                      color: Color(0xFFF98A6BE), fontSize: 11),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  "Co-Visitors",
                                  style: GoogleFonts.raleway(
                                      color: Color(0xFFF98A6BE), fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  CircleAvatar(
                    backgroundColor: Color(0xFFF00AFEF),
                    radius: 14,
                    child: Center(
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateSupport(),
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
                  )
                ],
              ),
            ),
            SizedBox(height: 20),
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
                Text(
                  "See All",
                  style: GoogleFonts.raleway(
                      color: Color(0XFFF2F52A2),
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            CarouselSlider(
              options: CarouselOptions(
                height: 115.0,
                autoPlay: true,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                viewportFraction: 0.8,
                aspectRatio: 16 / 9,
              ),
              items: List.generate(3, (index) {
                return Container(
                  width: 343,
                  height: 115,
                  decoration: BoxDecoration(
                      color: Color(0xFFFEAEAFF),
                      borderRadius: BorderRadius.circular(20)),
                );
              }),
            ),
            SizedBox(height: 20),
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
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showAllContainers = !showAllContainers;
                    });
                  },
                  child: Text(
                    showAllContainers ? "Hide" : "See All",
                    style: GoogleFonts.raleway(
                      color: Color(0XFFF2F52A2),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            AnimatedSwitcher(
              duration: Duration(milliseconds: 500),
              child: showAllContainers
                  ? GridView.count(
                      crossAxisCount: 3,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      children: List.generate(9, (index) {
                        return Container(
                          width: 110,
                          height: 90,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Color(0xFFFEAEAFF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      }),
                    )
                  : Row(
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Container(
                            width: 110,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color(0xFFFEAEAFF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      }),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
