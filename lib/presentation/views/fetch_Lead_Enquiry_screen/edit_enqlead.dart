import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/create_enquiry_model.dart';
import '../../../domain/request/create_leads_request.dart';
import '../../logic/create_lead_provider.dart';

class EditEnquiryPageDialog extends StatefulWidget {
  final String contactPerson;
  final String contactNo;
  final String address;
  final String remarks;
  final String stage;
  final int id;

  EditEnquiryPageDialog(
      {required this.contactPerson,
      required this.contactNo,
      required this.address,
      required this.remarks,
      required this.stage,
      required this.id});

  @override
  State<EditEnquiryPageDialog> createState() => _EditEnquiryPageDialogState();
}

class _EditEnquiryPageDialogState extends State<EditEnquiryPageDialog> {
  late TextEditingController _contactPersonController;
  late TextEditingController _contactNoController;
  late TextEditingController _addressController;
  late TextEditingController _remarksController;
  @override
  void initState() {
    print("current stage is....${widget.stage}");
    print("id stage is....${widget.id}");
    _contactPersonController =
        TextEditingController(text: widget.contactPerson);
    _contactNoController = TextEditingController(text: widget.contactNo);
    _addressController = TextEditingController(text: widget.address);
    _remarksController = TextEditingController(text: widget.remarks);
    super.initState();
  }

  void dispose() {
    // Dispose controllers when no longer needed
    _contactPersonController.dispose();
    _contactNoController.dispose();
    _addressController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController _contactPersonController =
        TextEditingController(text: widget.contactPerson);
    TextEditingController _contactNoController =
        TextEditingController(text: widget.contactNo);
    TextEditingController _addressController =
        TextEditingController(text: widget.address);
    TextEditingController _remarksController =
        TextEditingController(text: widget.remarks);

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
              onPressed: () async {
                if (widget.stage == "lead") {
                  try {
                    final createLeadProvider =
                        Provider.of<CreateLeadProvider>(context, listen: false);

                    CreateEnquiryDtos? response =
                        await createLeadProvider.Createleads(CreateLeadRequest(
                      place: _addressController.text,
                      companyname: "",
                      contactperson: _contactPersonController.text,
                      contactno: _contactNoController.text,
                      remarks: _remarksController.text,
                      productType: 0,
                      productname: 0,
                    ));

                    if (response != null && response.status == 1) {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(response.message ?? ""),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text(response?.message ?? "Failed to save lead"),
                        ),
                      );
                    }
                  } catch (e) {
                    // Handle error
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Error: ${e.toString()}"),
                    ));
                  }
                }
              },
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
    String contactNo, String address, String remarks, String states, int id) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return EditEnquiryPageDialog(
        contactPerson: contactPerson,
        contactNo: contactNo,
        address: address,
        remarks: remarks,
        stage: states,
        id: id,
      );
    },
  );
}
