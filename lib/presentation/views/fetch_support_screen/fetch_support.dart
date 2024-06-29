import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Fetchsupport extends StatefulWidget {
  @override
  State<Fetchsupport> createState() => _FetchsupportState();
}

class _FetchsupportState extends State<Fetchsupport> {
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final supportProvider =
          Provider.of<FetchSupportProvider>(context, listen: false);
      supportProvider.fetchSupports();
    });
  }

  @override
  Widget build(BuildContext context) {
    final supportProvider = Provider.of<FetchSupportProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Support')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                Text(Provider.of<FetchSupportProvider>(context).statusMessage),
          ),
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification scrollInfo) {
                if (!supportProvider.isLoading &&
                    scrollInfo.metrics.pixels ==
                        scrollInfo.metrics.maxScrollExtent) {
                  // Reached the bottom of the list
                  if (supportProvider.hasMore) {
                    supportProvider.fetchSupports(); // Fetch more leads
                  }
                }
                return false;
              },
              child: ListView.builder(
                itemCount: supportProvider.supports.length +
                    (supportProvider.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == supportProvider.supports.length) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final support = supportProvider.supports[index];
                  return ListTile(
                    title: Text(support.companyName),
                    subtitle: Text(
                      'Contact: ${support.contactPerson} - ${support.contactNumber}\nStatus: ${support.supportStatus}',
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
