import 'package:animations/animations.dart';
import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/fetch_Enquiry_provider.dart';
//import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/fetch_enquiry.dart';
import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/fetch_lead.dart';
import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/info_dialog.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../logic/fetch_lead_provider.dart';
import 'fetch_enquiry.dart';

class FetchEnquiryLead extends StatefulWidget {
  const FetchEnquiryLead({super.key});

  @override
  State<FetchEnquiryLead> createState() => _FetchEnquiryLeadState();
}

class _FetchEnquiryLeadState extends State<FetchEnquiryLead> {
  TextEditingController _searchController = TextEditingController();
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
        initialPage: context.read<FetchLeadProvider>().currentIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FetchLeadProvider>().fetchLeads();
      context.read<FetchEnquiryProvider>().fetchEnq();
      _searchController.addListener(() {
        context
            .read<FetchLeadProvider>()
            .updateSearchQuery(_searchController.text);

        context
            .read<FetchEnquiryProvider>()
            .updateSearchQuery(_searchController.text);
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();

    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    context.read<FetchLeadProvider>().setFilter("");
    context.read<FetchEnquiryProvider>().setFilter("");
  }

  @override
  Widget build(BuildContext context) {
    var fetchleadprovider = context.watch<FetchLeadProvider>();
    var fetchenquiryprovider = context.watch<FetchEnquiryProvider>();

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          "Lead/Enq Requests",
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  fetchleadprovider.updateIndex(0);
                  _pageController.animateToPage(0,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut);
                },
                child: Text('Lead'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(150, 30),
                  backgroundColor: Color(0xFFF2F52A2),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  fetchenquiryprovider.updateIndex(1);
                  _pageController.animateToPage(1,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut);
                },
                child: Text('Enquiry'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(150, 30),
                  backgroundColor: Color(0xFFF2F52A2),
                ),
              ),
            ],
          ),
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
                          AppLocalizations.of(context).fetchlead_search_hint,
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
                                  child: EnquiryDialogbox()),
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
          if (fetchleadprovider.filter.isNotEmpty)
            Stack(
              clipBehavior: Clip.none,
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
                          '${fetchleadprovider.filter}',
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
                  child: PageView(
                      controller: _pageController,
                      physics: NeverScrollableScrollPhysics(),
                      children: [
                        Lead(
                          pageTitle: 'lead',
                        ),
                        Enquiry1(pageTitle: 'enquiry')
                      ]),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
