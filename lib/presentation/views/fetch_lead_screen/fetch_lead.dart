import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FetchLead extends StatefulWidget {
  @override
  State<FetchLead> createState() => _FetchLeadState();
}

class _FetchLeadState extends State<FetchLead> {
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final leadProvider =
          Provider.of<FetchLeadProvider>(context, listen: false);
      leadProvider.fetchLeads();
    });
  }

  @override
  Widget build(BuildContext context) {
    final leadProvider = Provider.of<FetchLeadProvider>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            SizedBox(width: 20),
            Text(
              AppLocalizations.of(context).fetchlead_title,
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: width * 0.75,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText:
                          AppLocalizations.of(context).fetchlead_search_hint,
                      hintStyle: GoogleFonts.raleway(
                        color: Color(0xFFFA9B5C9),
                        fontSize: 16,
                      ),
                      suffixIcon: Icon(
                        Icons.search,
                        color: Color(0xFFF707070),
                        size: 19,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {},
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
                    child: Icon(
                      Icons.sort,
                      color: Color(0XFFFF707070),
                    ),
                  ),
                ),
              ],
            ),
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
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (ScrollNotification scrollInfo) {
                      if (!leadProvider.isLoading &&
                          scrollInfo.metrics.pixels ==
                              scrollInfo.metrics.maxScrollExtent) {
                        if (leadProvider.hasMore) {
                          leadProvider.fetchLeads();
                        }
                      }
                      return false;
                    },
                    child: ListView.builder(
                      itemCount: leadProvider.leads.length +
                          (leadProvider.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == leadProvider.leads.length) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final lead = leadProvider.leads[index];
                        return Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 55,
                                    height: 55,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFEAEAEA),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              lead.companyName,
                                              style: GoogleFonts.raleway(
                                                  color: Color(0xFFF2F52A2),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Spacer(),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 15, top: 5),
                                              child: CircleAvatar(
                                                backgroundColor:
                                                    Color(0xFFFD1D1D1),
                                                radius: 12,
                                                child: Icon(
                                                  Icons.arrow_forward_ios,
                                                  size: 12,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                        Text(
                                          'Contact:${lead.contactPerson}',
                                          style: TextStyle(
                                              color: Color(0xFFF98A6BE),
                                              fontSize:
                                                  11 // Set the color of 'Contact: ' to red
                                              ),
                                        ),
                                        Text(
                                          'Status: ${lead.leadStatus}',
                                          style: TextStyle(
                                              color: Color(0XFFF98A6BE),
                                              fontSize:
                                                  11 // Set the color of the status text to yellow
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                indent: 10,
                                endIndent: 10,
                                color: Color(0xFFFD1D1D1),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
