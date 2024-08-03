import 'package:animations/animations.dart';
import 'package:cms/core/constants/contants.dart';
import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/views/fetch_lead_screen/info_dialog.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'lead_detailpage.dart';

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
      Provider.of<FetchLeadProvider>(context, listen: false).fetchLeads();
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
            Text(
              AppLocalizations.of(context).fetchlead_title,
            ),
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
                                  child: leadDialogbox()),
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
                  //     if (!leadProvider.isLoading &&
                  //         scrollInfo.metrics.pixels ==
                  //             scrollInfo.metrics.maxScrollExtent) {
                  //       if (leadProvider.hasMore) {
                  //         leadProvider.fetchLeads();
                  //       }
                  //     }
                  //     return false;
                  //   },
                  child: Consumer<FetchLeadProvider>(
                      builder: (context, leadProvider, child) {
                    final leadData = leadProvider.lead;

                    if (leadData == null ||
                        leadData.data == null ||
                        leadData.data!.isEmpty) {
                      return Center(child: Text("no Lead data available...!!"));
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: leadData.data!.length,
                        itemBuilder: (context, index) {
                          final leads = leadData.data![index];

                          return Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LeadDetailPage(
                                          lead: leads,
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
                                            leads.productType!.isNotEmpty
                                                ? leads.productType!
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
                                                  leads.productType!,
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
                                              'Contact:${leads.contactPerson}',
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
                            ),
                          );
                        },
                      ),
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
