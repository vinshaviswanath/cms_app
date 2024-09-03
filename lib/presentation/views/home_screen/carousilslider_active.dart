import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/data_sources/profil_allonsite_datasource.dart';

class CarouselActiveWidget extends StatefulWidget {
  const CarouselActiveWidget({super.key});

  @override
  State<CarouselActiveWidget> createState() => _CarouselActiveWidgetState();
}

class _CarouselActiveWidgetState extends State<CarouselActiveWidget> {
  final PageController _pageController = PageController();
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
          .fetchallonsite();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FetchaAllOnsiteProvider>(
      builder: (context, allonsiteprovider, child) {
        final allOnsite = allonsiteprovider.allonsites?.data;
        final checkinonsites =
            allOnsite?.where((onsite) => onsite.status == 'Check In').toList();

        if (checkinonsites != null && checkinonsites.isNotEmpty) {
          return Column(
            children: [
              CarouselSlider.builder(
                itemCount:
                    checkinonsites.length > 3 ? 3 : checkinonsites.length,
                itemBuilder: (context, index, realIndex) {
                  final data = checkinonsites[index];

                  String? exe = data.allocatedExe;
                  List<dynamic> decodedResponse = jsonDecode(exe!);
                  List<Employee> employees = decodedResponse
                      .map((item) => Employee.fromJson(item))
                      .toList();

                  return Container(
                    width: MediaQuery.of(context).size.width * 0.900,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 248, 249, 250),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              children: [
                                SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.02),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data.customerName!,
                                        style: GoogleFonts.raleway(
                                          color: Color(0xFFF2F52A2),
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'Date: ${data.date!}',
                                            style: TextStyle(
                                              fontFamily: 'courier',
                                              color: Color(0xfff98A6BE),
                                              fontSize: 12,
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            "Status: Active",
                                            style: GoogleFonts.raleway(
                                              color: Color(0xfff98A6BE),
                                              fontSize: 11,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 4,
                                          ),
                                          CircleAvatar(
                                            radius: 5.5,
                                            backgroundColor:
                                                Color(0xffff73CC73),
                                          ),
                                          Spacer(),
                                          GestureDetector(
                                            onTap: () {
                                              context.pushNamed("checkin",
                                                  extra: {'allonsites': data});
                                            },
                                            child: CircleAvatar(
                                              radius: 13,
                                              backgroundColor:
                                                  Color(0xfff00AFEF),
                                              child: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Colors.white,
                                                size: 11,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.alarm_on,
                                            size: 20,
                                            color: Color(0xfff2F52A2),
                                          ),
                                          SizedBox(
                                            width: 2,
                                          ),
                                          Text(
                                            "Check In: ",
                                            style: GoogleFonts.raleway(
                                              color: Color(0xfff98A6BE),
                                              fontSize: 11,
                                            ),
                                          ),
                                          Text(
                                            data.inTime!,
                                            style: TextStyle(
                                              fontFamily: 'courier',
                                              color: Color(0xfff98A6BE),
                                              fontSize: 12,
                                            ),
                                          ),
                                          Spacer(),
                                          Row(
                                            children: [
                                              Text(
                                                "Co-Visitors   ",
                                                style: GoogleFonts.raleway(
                                                  color: Color(0xfff98A6BE),
                                                  fontSize: 10,
                                                ),
                                              ),
                                              Container(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    for (int i = 0;
                                                        i < employees.length;
                                                        i++)
                                                      Align(
                                                        widthFactor: 0.5,
                                                        child: CircleAvatar(
                                                          radius: 12,
                                                          backgroundColor:
                                                              Colors.white,
                                                          child: CircleAvatar(
                                                            radius: 50,
                                                            backgroundImage:
                                                                NetworkImage(
                                                                    "http://manvish.mnets.in/GetImage.aspx?EmpID=${employees[i].empID}"),
                                                          ),
                                                        ),
                                                      )
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.150,
                  autoPlay: checkinonsites.length > 1,
                  enlargeCenterPage: true,
                  enableInfiniteScroll: checkinonsites.length > 1,
                  viewportFraction: 0.9,
                  aspectRatio: 16 / 9,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentPage = index.toDouble();
                    });
                  },
                ),
              ),
              DotsIndicator(
                dotsCount:
                    checkinonsites.length > 3 ? 3 : checkinonsites.length,
                position: (_currentPage %
                        (checkinonsites.length > 3 ? 3 : checkinonsites.length))
                    .toInt(),
                decorator: DotsDecorator(
                  activeColor: Color(0XFFFA2BAFF),
                  color: Color(0XFFF2F52A2),
                  size: Size.square(6.0),
                  activeSize: Size(8.0, 8.0),
                ),
              ),
            ],
          );
        }
        return Center(child: SizedBox());
      },
    );
  }
}
