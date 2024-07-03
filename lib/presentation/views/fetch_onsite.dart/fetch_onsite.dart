import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class FetchOnsite extends StatefulWidget {
  @override
  _FetchOnsiteState createState() => _FetchOnsiteState();
}

class _FetchOnsiteState extends State<FetchOnsite> {
  Future<List<dynamic>> fetchOnsiteRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final response = await http.post(
      Uri.parse(
          'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(<String, dynamic>{
        "request": [
          {"Key": "type", "Value": "CMSAppAPI"},
          {"Key": "Method", "Value": "FetchPendingOnsites"},
          {"Key": "UserID", "Value": userId}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> parsed = json.decode(response.body);
      return parsed['d']['DATA'][0];
    } else {
      throw Exception('Failed to load onsite requests');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Onsite Requests'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: fetchOnsiteRequests(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No onsite requests found'));
          } else {
            final List<dynamic> requests = snapshot.data!;
            return ListView.builder(
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final request = requests[index];
                return ListTile(
                  title: Text(request['CustomerName']),
                  subtitle: Text(
                      '${request['Date']} at ${request['time']} \nstatus ${request['SiteStatus']}'),
                  onTap: () {
                    // Optionally handle tap to show more details
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
