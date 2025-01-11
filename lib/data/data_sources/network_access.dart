import 'dart:convert';
import 'dart:io';

import 'package:cms/data/data_sources/response.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

mixin class NetworkAccessMixin {
  Future<T> postRequest<T extends Responses>({
    required Map<String, dynamic> params,
    required String url,
    required T Function(Map<String, dynamic>) parser,
    required BuildContext context,
  }) async {
    final response = await http.post(Uri.parse(url), body: params);
    try {
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        return parser(responseData);
      } else if (response.statusCode == 400) {
        throw AuthenticationFailure(
            "Authentication failed: Invalid credentials.");
      } else {
        throw GenericException(
            "Error: ${response.statusCode}, Response body: ${response.body}");
      }
    } on SocketException {
      throw NoInternetException();
    }
  }
}
