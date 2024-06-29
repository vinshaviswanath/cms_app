import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FetchLead extends StatefulWidget {
  @override
  State<FetchLead> createState() => _FetchLeadState();
}

class _FetchLeadState extends State<FetchLead> {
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
      appBar: AppBar(title: Text('Leads')),
      body: Column(
        children: [
          Expanded(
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
                itemCount:
                    leadProvider.leads.length + (leadProvider.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == leadProvider.leads.length) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final lead = leadProvider.leads[index];
                  return ListTile(
                    title: Text(lead.companyName),
                    subtitle: Text(
                      'Contact: ${lead.contactPerson} -\nContactNo ${lead.contactNo}\nStatus: ${lead.leadStatus}',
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
