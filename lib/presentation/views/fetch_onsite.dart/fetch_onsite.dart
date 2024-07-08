import 'package:cms/presentation/logic/fetch_onsite_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FetchOnsite extends StatefulWidget {
  @override
  _FetchOnsiteState createState() => _FetchOnsiteState();
}

class _FetchOnsiteState extends State<FetchOnsite> {
  TextEditingController _searchController = TextEditingController();

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final onsiteprovider =
          Provider.of<FetchOnsiteProvider>(context, listen: false);
      onsiteprovider.fetchOnsiteRequests();
    });
  }

  @override
  Widget build(BuildContext context) {
    final onsiteprovider = Provider.of<FetchOnsiteProvider>(context);

    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            SizedBox(width: 20),
            Text(
              'Onsite Requests',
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
                      if (!onsiteprovider.isLoading &&
                          scrollInfo.metrics.pixels ==
                              scrollInfo.metrics.maxScrollExtent) {
                        if (onsiteprovider.hasMore) {
                          onsiteprovider.fetchOnsiteRequests();
                        }
                      }
                      return false;
                    },
                    child: ListView.builder(
                      itemCount: onsiteprovider.onsites.length +
                          (onsiteprovider.isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == onsiteprovider.onsites.length) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final onsite = onsiteprovider.onsites[index];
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
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              '${onsite.customerName}',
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
                                            ),
                                          ],
                                        ),
                                        Text(
                                          'Contact:${onsite.contactPerson}',
                                          style: TextStyle(
                                              color: Color(0xFFF98A6BE),
                                              fontSize:
                                                  11 // Set the color of 'Contact: ' to red
                                              ),
                                        ),
                                        Text(
                                          'Status: ${onsite.status}',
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
