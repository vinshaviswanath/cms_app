import 'package:animations/animations.dart';
import 'package:cms/core/constants/contants.dart';
import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/views/fetch_support_screen/info_dialog.dart';
import 'package:cms/presentation/views/fetch_support_screen/support_detailpage.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Fetchsupport extends StatefulWidget {
  @override
  _FetchsupportState createState() => _FetchsupportState();
}

class _FetchsupportState extends State<Fetchsupport> {
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FetchSupportProvider>(context, listen: false).fetchSupports();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SizedBox(width: 20),
            Text("Support Requests"),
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
                  height: 56,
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
                                  child: SupportDialogbox()),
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
                  child: Consumer<FetchSupportProvider>(
                      builder: (context, supportProvider, child) {
                    final supportdata =
                        supportProvider.support?.fetchSupportdata;
                    if (supportdata != null) {
                      return ListView.builder(
                        itemCount: supportdata.length,
                        //+
                        //  (supportProvider.hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          //   if (index == supportdata.length) {
                          //   return Center(
                          //     child: CircularProgressIndicator(),
                          //   );
                          // }
                          final support = supportdata[index];

                          return Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SupportDetailPage(
                                          support: support,
                                        ),
                                      ),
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
                                            support.companyName!.isNotEmpty
                                                ? support.companyName!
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
                                                  support.companyName!,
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
                                              'Contact:${support.contactPerson}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                            Text(
                                              'Status: ${support.supportStatus}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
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
                      );
                    }
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }),
                ),
                //        ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
