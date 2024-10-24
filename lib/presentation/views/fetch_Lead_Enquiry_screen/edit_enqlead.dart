import 'package:flutter/material.dart';

class EditEnquiryPageDialog extends StatelessWidget {
  final String contactPerson;
  final String contactNo;
  final String address;
  final String remarks;

  EditEnquiryPageDialog({
    required this.contactPerson,
    required this.contactNo,
    required this.address,
    required this.remarks,
  });

  @override
  Widget build(BuildContext context) {
    TextEditingController _contactPersonController =
        TextEditingController(text: contactPerson);
    TextEditingController _contactNoController =
        TextEditingController(text: contactNo);
    TextEditingController _addressController =
        TextEditingController(text: address);
    TextEditingController _remarksController =
        TextEditingController(text: remarks);

    return AlertDialog(
      content: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 40,
              child: TextFormField(
                controller: _contactPersonController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Contact Person'),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 40,
              child: TextFormField(
                controller: _contactNoController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Contact Number'),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 40,
              child: TextFormField(
                controller: _addressController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Address'),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 40,
              child: TextFormField(
                controller: _remarksController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'Remarks'),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(minimumSize: Size(100, 40)),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(minimumSize: Size(100, 40)),
              child: Text('Save'),
            ),
          ],
        ),
      ],
    );
  }
}

void showEditEnquiryDialog(BuildContext context, String contactPerson,
    String contactNo, String address, String remarks) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return EditEnquiryPageDialog(
        contactPerson: contactPerson,
        contactNo: contactNo,
        address: address,
        remarks: remarks,
      );
    },
  );
}
