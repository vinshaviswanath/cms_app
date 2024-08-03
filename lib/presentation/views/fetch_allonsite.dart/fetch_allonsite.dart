import 'package:animations/animations.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/views/fetch_allonsite.dart/check_in_screen/check_in.dart';
import 'package:cms/presentation/views/fetch_allonsite.dart/info_dialog.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/contants.dart';
import '../../../l10n/generated/app_localizations.dart';

class FetchAllOnsite extends StatefulWidget {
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
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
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
                                  height: 190,
                                  width: 199,
                                  child: OnsiteDialogbox()),
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.sort,
                        size:
                            Theme.of(context).iconTheme.copyWith(size: 21).size,
                      ),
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
                  // child: NotificationListener<ScrollNotification>(
                  //   onNotification: (ScrollNotification scrollInfo) {
                  //     if (!supportProvider.isLoading &&
                  //         scrollInfo.metrics.pixels ==
                  //             scrollInfo.metrics.maxScrollExtent) {
                  //       if (supportProvider.hasMore) {
                  //         supportProvider.fetchSupports();
                  //       }
                  //     }
                  //     return false;
                  //   },
                  child: Consumer<FetchaAllOnsiteProvider>(
                      builder: (context, onsiteprovider, child) {
                    final onsitedata = onsiteprovider.allonsites;

                    if (onsitedata == null ||
                        onsitedata.data == null ||
                        onsitedata.data!.isEmpty) {
                      return Center(
                          child: Text("no onsitedata available...!!"));
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: onsitedata.data!.length,
                        //+
                        //  (supportProvider.hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          final allonsites = onsitedata.data![index];
                          //   if (index == supportdata.length) {
                          //   return Center(
                          //     child: CircularProgressIndicator(),
                          //   );
                          // }

                          return Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              CheckInPage(onsite: allonsites)),
                                    );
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
                                            allonsites.customerName!.isNotEmpty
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
                                                Text(
                                                  allonsites.customerName!,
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
                                            Row(
                                              children: [
                                                Text(
                                                    'Date:${allonsites.date}, ',
                                                    style: TextStyle(
                                                      color: Color(0XFFF98A6BE),
                                                      fontFamily: 'courier',
                                                      fontSize: 11,
                                                    )),
                                                Text('${allonsites.time},',
                                                    style: TextStyle(
                                                      color: Color(0XFFF98A6BE),
                                                      fontFamily: 'courier',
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
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.02),
                                                IntrinsicWidth(
                                                  child: Container(
                                                    height: 18,
                                                    decoration: BoxDecoration(
                                                      color: statusDisplay
                                                          .getStatusColor(
                                                              allonsites
                                                                  .status),
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                                Text(
                                                  "Co-Visitors",
                                                  style: GoogleFonts.raleway(
                                                      fontSize: 11,
                                                      color:
                                                          Color(0xfff98A6BE)),
                                                ),
                                                // ..._buildProfileImages(
                                                //     allonsites.allocatedExe),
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
                  }),
                ),
                //),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // List<Widget> _buildProfileImages(List<int>? executiveId) {
  //   if (executiveId == null || executiveId.isEmpty) {
  //     return [Container()];
  //   }
  //   return executiveId.map((id) {
  //     final imageUrl = 'http://manvish.mnets.in/GetImage.aspx?EmpID=$id';
  //     return Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 2.0),
  //       child: CircleAvatar(
  //         backgroundImage: NetworkImage(imageUrl),
  //         radius: 10,
  //       ),
  //     );
  //   }).toList();
  // }
}
