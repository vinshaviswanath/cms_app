import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';
import '../../../data/data_sources/profil_allonsite_datasource.dart';
import '../../logic/fetch_pendingonsite_provider.dart';

class CarouselPendingWidget extends StatefulWidget {
  const CarouselPendingWidget({super.key});

  @override
  State<CarouselPendingWidget> createState() => _CarouselPendingWidgetState();
}

class _CarouselPendingWidgetState extends State<CarouselPendingWidget> {
  final PageController _pageController = PageController();
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchPendingOnsiteProvider>(context, listen: false)
          .fetchOnsiteRequests();
    });

    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0.0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Status statusDisplay = Status();
    return Consumer<FetchPendingOnsiteProvider>(
      builder: (context, allonsiteprovider, child) {
        final allOnsite = allonsiteprovider.onsites?.data;
        // final pendOnsite =
        //     allOnsite?.where((onsite) => onsite.status == 'Pending').toList();
        if (allOnsite != null && allOnsite.isNotEmpty) {
          return Column(
            children: [
              CarouselSlider.builder(
                itemCount: allOnsite!.length > 3 ? 3 : allOnsite.length,
                itemBuilder: (context, index, realIndex) {
                  final data = allOnsite[index];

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
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: containerColors[
                                        index % containerColors.length],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      data.customerName!.isNotEmpty
                                          ? data.customerName!.substring(0, 1)
                                          : "!",
                                      style: GoogleFonts.raleway(
                                        fontSize: 24,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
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
                                            '${data.date!},',
                                            style: TextStyle(
                                              fontFamily: 'courier',
                                              color: Color(0xfff98A6BE),
                                              fontSize: 12,
                                            ),
                                          ),
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.02),
                                          Text(
                                            '${data.time}',
                                            style: TextStyle(
                                              fontFamily: 'courier',
                                              color: Color(0xfff98A6BE),
                                              fontSize: 12,
                                            ),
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
                                          Text(
                                            "Status",
                                            style: GoogleFonts.raleway(
                                              color: Color(0xfff98A6BE),
                                              fontSize: 11,
                                            ),
                                          ),
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.02),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: statusDisplay
                                                  .getStatusColor(data.status),
                                              borderRadius:
                                                  BorderRadius.circular(9),
                                              border: Border.all(
                                                color: statusDisplay
                                                    .getStatusBorderColor(
                                                        data.status),
                                              ),
                                            ),
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.024,
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8.0),
                                                child: Text(
                                                  data.status!,
                                                  style: GoogleFonts.raleway(
                                                    color: Color(0xfff7B7B7B),
                                                    fontSize: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Row(
                                            children: [
                                              Text(
                                                "Co-Visitors   ",
                                                style: GoogleFonts.raleway(
                                                  color: Color(0xfff98A6BE),
                                                  fontSize: 11,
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
                  autoPlay: allOnsite.length > 1,
                  enlargeCenterPage: true,
                  enableInfiniteScroll: allOnsite.length > 1,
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
                dotsCount: allOnsite.length > 3 ? 3 : allOnsite.length,
                position: (_currentPage %
                        (allOnsite.length > 3 ? 3 : allOnsite.length))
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
