import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';

class Lead extends StatefulWidget {
  final String pageTitle;
  const Lead({super.key, required this.pageTitle});

  @override
  State<Lead> createState() => _LeadState();
}

class _LeadState extends State<Lead> {
  Status statusDisplay = Status();

  @override
  Widget build(BuildContext context) {
    return Consumer<FetchLeadProvider>(builder: (context, leadProvider, child) {
      final leadData = leadProvider.leads?.data;
      final filterData = leadProvider.filterdData;
      if (leadData != null &&
          filterData.isEmpty &&
          leadProvider.searchQuery.isEmpty) {}
      return FutureBuilder(
          future: Future.delayed(Duration(milliseconds: 200)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            if (leadData == null || filterData.isEmpty) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height: 150,
                      width: 150,
                      child: Image.asset("assets/images/9264822.jpg")),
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
                  final leads = filterData[index];

                  final currentMonth = DateFormat('MMM').format(
                    DateFormat('dd-MMM-yyyy').parse(leads.createdOn!),
                  );
                  final currentYear = DateFormat('yyyy').format(
                    DateFormat('dd-MMM-yyyy').parse(leads.createdOn!),
                  );

                  bool showMonthDivider = false;

                  // Show divider for the first item and when month/year changes
                  if (index == 0) {
                    showMonthDivider = true;
                  } else {
                    final previousMonth = DateFormat('MMM').format(
                      DateFormat('dd-MMM-yyyy')
                          .parse(filterData[index - 1].createdOn!),
                    );
                    final previousYear = DateFormat('yyyy').format(
                      DateFormat('dd-MMM-yyyy')
                          .parse(filterData[index - 1].createdOn!),
                    );

                    if (currentMonth != previousMonth ||
                        currentYear != previousYear) {
                      showMonthDivider = true;
                    }
                  }

                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                        fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    context.pushNamed('EnquiryDetail', extra: {
                                      'leads': leads,
                                      'edit': widget.pageTitle,
                                      'id': leads.slno,
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 55,
                                        height: 55,
                                        decoration: BoxDecoration(
                                          color: containerColors[
                                              index % containerColors.length],
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        child: Center(
                                          child: Text(
                                            leads.companyName!.isNotEmpty
                                                ? leads.companyName!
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
                                                Text(
                                                  leads.companyName!,
                                                ),
                                                Spacer(),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 15, top: 5),
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Color(0xFFFD1D1D1),
                                                    radius: 12,
                                                    child: Icon(
                                                      Icons.arrow_forward_ios,
                                                      color: Theme.of(context)
                                                          .iconTheme
                                                          .copyWith(
                                                              color:
                                                                  Colors.white)
                                                          .color,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              'Company:${leads.companyName}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Status: ',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall,
                                                ),
                                                IntrinsicWidth(
                                                  child: Container(
                                                    height: 18,
                                                    decoration: BoxDecoration(
                                                      color: statusDisplay
                                                          .getStatusColor(
                                                              leads.leadStatus),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              9),
                                                      border: Border.all(
                                                        color: statusDisplay
                                                            .getStatusBorderColor(
                                                                leads
                                                                    .leadStatus),
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        '   ${leads.leadStatus}   ',
                                                        style: TextStyle(
                                                          color: Color(
                                                              0xFFF7B7B7B),
                                                          fontSize: 11,
                                                        ),
                                                      ),
                                                    ),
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
                                Divider(
                                  color: Color(0xFFFD1D1D1),
                                ),
                              ],
                            )),
                      ]);
                },
              ),
            );
          });
    });
  }
}
