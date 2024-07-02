import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                context.pushNamed('home');
              },
              icon: Icon(
                Icons.arrow_back,
                color: Color(0xFF3D3E8A),
              ),
            ),
            SizedBox(width: 20),
            Text(
              "Lead Requests",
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
                Expanded(
                  child: Container(
                    height: 56,
                    width: 283,
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search",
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
                ),
                SizedBox(width: 8),
                Container(
                  width: 53,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Icon(
                    Icons.sort,
                    color: Color(0XFFFF707070),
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
                                      children: [
                                        ListTile(
                                          title: Row(
                                            children: [
                                              Text(
                                                lead.companyName,
                                                style: GoogleFonts.raleway(
                                                    color: Color(0xFFF2F52A2),
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Spacer(),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 10),
                                                child: CircleAvatar(
                                                  radius: 12,
                                                  backgroundColor:
                                                      Color(0XfffD1D1D1),
                                                  child: IconButton(
                                                    onPressed: () {},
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
                                          subtitle: RichText(
                                            text: TextSpan(
                                              style:
                                                  DefaultTextStyle.of(context)
                                                      .style,
                                              children: <TextSpan>[
                                                TextSpan(
                                                  text:
                                                      'Contact:${lead.contactPerson} ',
                                                  style: TextStyle(
                                                      color: Color(0xFFF98A6BE),
                                                      fontSize:
                                                          11 // Set the color of 'Contact: ' to red
                                                      ),
                                                ),
                                                TextSpan(
                                                  text:
                                                      ' -\nStatus: ${lead.leadStatus}',
                                                  style: TextStyle(
                                                      color: Color(0XFFF98A6BE),
                                                      fontSize:
                                                          11 // Set the color of the status text to yellow
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Divider(
                                          indent:
                                              5, // Set the indentation from the left side
                                          endIndent: 5,
                                          color: Color(0xFFFD1D1D1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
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
