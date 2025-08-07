import 'dart:convert';

import 'package:animations/animations.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/views/fetch_allonsite.dart/info_dialog.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';
import '../../../data/data_sources/profilepic_allonsite.dart';
import '../../../l10n/generated/app_localizations.dart';

class FetchAllOnsite extends StatefulWidget {
  final List<String> profileImages;

  const FetchAllOnsite({super.key, required this.profileImages});

  @override
  _FetchAllOnsiteState createState() => _FetchAllOnsiteState();
}

class _FetchAllOnsiteState extends State<FetchAllOnsite> {
  TextEditingController _searchController = TextEditingController();

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
          .fetchallonsite();
      _searchController.addListener(() {
        context
            .read<FetchaAllOnsiteProvider>()
            .updateSearchQuery(_searchController.text);
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    context.read<FetchaAllOnsiteProvider>().setFilter("");
  }

  @override
  Widget build(BuildContext context) {
    final fetchallonsiteprovider =
        Provider.of<FetchaAllOnsiteProvider>(context);

    final width = MediaQuery.of(context).size.width;
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            SizedBox(width: 20),
            Text("All Onsite Requests"),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: width * 0.78,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText:
                          AppLocalizations.of(context).fetchsupport_search_hint,
                      suffixIcon: Icon(
                        Icons.search,
                        size:
                            Theme.of(context).iconTheme.copyWith(size: 19).size,
                        color: Theme.of(context)
                            .iconTheme
                            .copyWith(color: Color(0XFFFF707070))
                            .color,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton(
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
                                  height: 160,
                                  width: 160,
                                  child: OnsiteDialogbox()),
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.tune_outlined,
                        color: Color(0xfff2F52A2),
                        size:
                            Theme.of(context).iconTheme.copyWith(size: 21).size,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (fetchallonsiteprovider.filter.isNotEmpty)
            Stack(
              clipBehavior: Clip
                  .none, // Allows the close button to overflow outside the container
              children: [
                IntrinsicWidth(
                  child: Container(
                    height: 30,
                    decoration: BoxDecoration(
                      color: Color(0xfff2F52A2),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Center(
                        child: Text(
                          '${fetchallonsiteprovider.filter}',
                          style: GoogleFonts.raleway(
                              color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: -10,
                  top: -7,
                  child: GestureDetector(
                    onTap: () {
                      _clearFilters();
                    },
                    child: CircleAvatar(
                      backgroundColor: Color(0xfff00AFEF),
                      radius: 10,
                      child: GestureDetector(
                        onTap: () {
                          _clearFilters();
                        },
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Consumer<FetchaAllOnsiteProvider>(
                      builder: (context, onsiteprovider, child) {
                    final onsitedata = onsiteprovider.allonsites?.data;

                    final filterData = onsiteprovider.filteredData;
                    if (onsitedata != null &&
                        filterData.isEmpty &&
                        onsiteprovider.searchQuery.isEmpty) {}
                    return FutureBuilder(
                        future: Future.delayed(Duration(milliseconds: 200)),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (onsitedata == null || filterData.isEmpty) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                    height: 150,
                                    width: 150,
                                    child: Image.asset(
                                        "assets/images/9264822.jpg")),
                                Text(
                                  'No result found..',
                                  style: GoogleFonts.raleway(
                                    fontSize: 10,
                                    color: Color(0xFF3D3E8A),
                                  ),
                                ),
                              ],
                            );
                          }

                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.builder(
                              itemCount: filterData.length,
                              itemBuilder: (context, index) {
                                final allonsites = filterData[index];

                                String? exe = allonsites.allocatedExe;
                                List<dynamic> decodedResponse =
                                    jsonDecode(exe!);
                                List<Employee> employees = decodedResponse
                                    .map((item) => Employee.fromJson(item))
                                    .toList();
                                final currentMonth = DateFormat('MMM').format(
                                  DateFormat('dd-MMM-yyyy')
                                      .parse(allonsites.date!),
                                );
                                final currentYear = DateFormat('yyyy').format(
                                  DateFormat('dd-MMM-yyyy')
                                      .parse(allonsites.date!),
                                );

                                bool showMonthDivider = false;

                                // Show divider for the first item and when month/year changes
                                if (index == 0) {
                                  showMonthDivider = true;
                                } else {
                                  final previousMonth =
                                      DateFormat('MMM').format(
                                    DateFormat('dd-MMM-yyyy')
                                        .parse(filterData[index - 1].date!),
                                  );
                                  final previousYear =
                                      DateFormat('yyyy').format(
                                    DateFormat('dd-MMM-yyyy')
                                        .parse(filterData[index - 1].date!),
                                  );

                                  if (currentMonth != previousMonth ||
                                      currentYear != previousYear) {
                                    showMonthDivider = true;
                                  }
                                }

                                return Padding(
                                  padding:
                                      const EdgeInsets.only(left: 10, right: 8),
                                  child: Column(
                                    children: [
                                      // Month divider display
                                      if (showMonthDivider)
                                        Padding(
                                          padding: const EdgeInsets.all(2),
                                          child: Center(
                                            child: Text(
                                              '$currentMonth $currentYear',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                          ),
                                        ),

                                      GestureDetector(
                                        onTap: () {
                                          context.pushNamed('checkin', extra: {
                                            'allonsites': allonsites
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 55,
                                              height: 55,
                                              decoration: BoxDecoration(
                                                color: containerColors[index %
                                                    containerColors.length],
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  allonsites.customerName!
                                                          .isNotEmpty
                                                      ? allonsites.customerName!
                                                          .substring(0, 1)
                                                      : '!',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          allonsites
                                                              .customerName!,
                                                          maxLines: 2,
                                                        ),
                                                      ),
                                                      Spacer(),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                right: 15,
                                                                top: 5),
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              Color(
                                                                  0xFFFD1D1D1),
                                                          radius: 12,
                                                          child: Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Theme.of(
                                                                    context)
                                                                .iconTheme
                                                                .copyWith(
                                                                    color: Colors
                                                                        .white)
                                                                .color,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                          'Date:${allonsites.date}, ',
                                                          style: TextStyle(
                                                            color: Color(
                                                                0XFFF98A6BE),
                                                            fontFamily:
                                                                'courier',
                                                            fontSize: 11,
                                                          )),
                                                      Text(
                                                          '${allonsites.time},',
                                                          style: TextStyle(
                                                            color: Color(
                                                                0XFFF98A6BE),
                                                            fontFamily:
                                                                'courier',
                                                            fontSize: 11,
                                                          )),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 2,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        'Status: ',
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall,
                                                      ),
                                                      SizedBox(
                                                          width: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width *
                                                              0.02),
                                                      IntrinsicWidth(
                                                        child: Container(
                                                          height: 18,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: statusDisplay
                                                                .getStatusColor(
                                                                    allonsites
                                                                        .status),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        9),
                                                            border: Border.all(
                                                              color: statusDisplay
                                                                  .getStatusBorderColor(
                                                                      allonsites
                                                                          .status),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '   ${allonsites.status}   ',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFFF7B7B7B),
                                                                fontSize: 11,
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
                                                            style: GoogleFonts
                                                                .raleway(
                                                                    fontSize:
                                                                        10,
                                                                    color: Color(
                                                                        0xfff98A6BE)),
                                                          ),
                                                          Container(
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                for (int i = 0;
                                                                    i <
                                                                        employees
                                                                            .length;
                                                                    i++)
                                                                  Align(
                                                                    widthFactor:
                                                                        0.5,
                                                                    child:
                                                                        CircleAvatar(
                                                                      radius:
                                                                          12,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .white,
                                                                      child:
                                                                          CircleAvatar(
                                                                        radius:
                                                                            50,
                                                                        backgroundImage:
                                                                            NetworkImage("http://manvish.mnets.in/GetImage.aspx?EmpID=${employees[i].empID}"),
                                                                      ),
                                                                    ),
                                                                  )
                                                              ],
                                                            ),
                                                          ),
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
                                      Divider(
                                        color: Color(0xFFFD1D1D1),
                                        
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        });
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
