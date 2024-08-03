import 'package:carousel_slider/carousel_slider.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:dots_indicator/dots_indicator.dart'; // Import the dots indicator package
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';
import '../fetch_allonsite.dart/check_in_screen/check_in.dart';

class CarouselSliderWidget extends StatefulWidget {
  const CarouselSliderWidget({super.key});

  @override
  State<CarouselSliderWidget> createState() => _CarouselSliderWidgetState();
}

class _CarouselSliderWidgetState extends State<CarouselSliderWidget> {
  final PageController _pageController = PageController();
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
          .fetchallonsite();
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
    return Consumer<FetchaAllOnsiteProvider>(
      builder: (context, allonsiteprovider, child) {
        final allOnsite = allonsiteprovider.allonsites?.data;
        if (allOnsite != null && allOnsite.isNotEmpty) {
          return Column(
            children: [
              CarouselSlider.builder(
                itemCount: allOnsite.length > 3 ? 3 : allOnsite.length,
                itemBuilder: (context, index, realIndex) {
                  final data = allOnsite[index];

                  return Container(
                    width: MediaQuery.of(context).size.width * 0.900,
                    height: MediaQuery.of(context).size.height * 0.115,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 248, 249, 250),
                      borderRadius: BorderRadius.circular(20),
                    ),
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
                                  width:
                                      MediaQuery.of(context).size.width * 0.02),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      CheckInPage(
                                                          onsite: data)),
                                            );
                                          },
                                          child: CircleAvatar(
                                            radius: 13,
                                            backgroundColor: Color(0xfff00AFEF),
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
                                            color: _getStatusColor(
                                                data.siteStatus),
                                            borderRadius:
                                                BorderRadius.circular(9),
                                            border: Border.all(
                                              color: _getStatusBorderColor(
                                                  data.siteStatus),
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
                                                data.siteStatus!,
                                                style: GoogleFonts.raleway(
                                                  color: Color(0xfff7B7B7B),
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Spacer(),
                                        Text(
                                          "Co-Visitors",
                                          style: GoogleFonts.raleway(
                                            color: Color(0xfff98A6BE),
                                            fontSize: 11,
                                          ),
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
                  );
                },
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.140,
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
                position: _currentPage.toInt(),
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
        return Center(child: CircularProgressIndicator());
      },
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'Completed':
        return Color(0xFFBDF3BD);
      case 'On Hold':
        return Color(0xFFFFDEDE);
      case 'Pending':
        return Color(0xFFFFF8E9);
      case 'Cancelled':
        return Color(0xFFEAEAEA);
      default:
        return Colors.white;
    }
  }

  Color _getStatusBorderColor(String? status) {
    switch (status) {
      case 'Completed':
        return Color(0xFF6AB26A);
      case 'On Hold':
        return Color(0xFFC94545);
      case 'Pending':
        return Color(0xFFCEA851);
      case 'Cancelled':
        return Color(0xFF7B7B7B);
      default:
        return Colors.black;
    }
  }
}
