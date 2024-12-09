import 'package:flutter/material.dart';

class Urls {
  static const String baseUrl =
      'http://manvish.mnets.in/API/CommanAPIRequest.aspx';

  static const String ProductImageUrl =
      'http://manvish.mnets.in/GetImage.aspx?ImageID=';

  static const String fileuploadUrl =
      'http://manvish.mnets.in/API/FileUpload.aspx';
}

final List<Color> containerColors = [
  Color(0xFFA2BAFF),
  Color(0xFFE98CE0),
  Color(0xFFAB8CE9),
  Color(0xFF86CABE),
];

class Status {
  Color getStatusColor(String? status) {
    switch (status) {
      case 'Completed':
        return Color(0xFFBDF3BD);

      case 'Complete':
        return Color(0xFFBDF3BD);
      case 'complete':
        return Color(0xFFBDF3BD);
      case 'completed':
        return Color(0xFFBDF3BD);
      case 'On Hold':
        return Color(0xFFFFDEDE);
      case 'Pending':
        return Color(0xFFFFF8E9);
      case 'Cancelled':
        return Color(0xFFEAEAEA);
      case 'cancelled':
        return Color(0xFFEAEAEA);
      case 'Approved':
        return Color(0xFFBDF3BD);
      case 'New':
        return Color.fromARGB(255, 231, 211, 250);
      case 'Allocated':
        return Color.fromARGB(255, 205, 216, 249);
      case 'Lost':
        return Color.fromARGB(255, 249, 222, 205);
      default:
        return Colors.white;
    }
  }

  Color getStatusBorderColor(String? status) {
    switch (status) {
      case 'Completed':
        return Color(0xFF6AB26A);
      case 'Complete':
        return Color(0xFF6AB26A);
      case 'complete':
        return Color(0xFF6AB26A);
      case 'completed':
        return Color(0xFF6AB26A);
      case 'On Hold':
        return Color(0xFFC94545);
      case 'Pending':
        return Color(0xFFCEA851);
      case 'Cancelled':
        return Color(0xFF7B7B7B);
      case 'cancelled':
        return Color(0xFF7B7B7B);
      case 'Approved':
        return Color(0xFF6AB26A);
      case 'New':
        return Color.fromARGB(255, 144, 54, 228);
      case 'Allocated':
        return Color.fromARGB(255, 57, 97, 220);
      case 'Lost':
        return Color.fromARGB(255, 230, 118, 48);
      default:
        return Colors.black;
    }
  }
}
