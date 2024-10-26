import 'package:cms/domain/request/create_leads_request.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/models/create_enquiry_model.dart';

class CreateLead extends StatefulWidget {
  const CreateLead({super.key});

  @override
  State<CreateLead> createState() => _CreateLeadState();
}

class _CreateLeadState extends State<CreateLead> {
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _contactPersonController =
      TextEditingController();
  final TextEditingController _contactNumberController =
      TextEditingController();
  final TextEditingController _remarksController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isLoading = false;
  bool _isSubmitting = false;
  void _clearfields() {
    _companyNameController.clear();
    _contactPersonController.clear();
    _addressController.clear();
    _contactNumberController.clear();
    _remarksController.clear();
    _emailController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFF2F5FC),
        title: Column(
          children: [
            Row(
              children: [
                IconButton(
                    onPressed: () {
                      context.pop();
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: Color(0xFF3D3E8A),
                    )),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Lead Registration",
                  style: GoogleFonts.raleway(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D3E8A),
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _companyNameController,
                        decoration: InputDecoration(
                            hintText: 'Company Name',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _contactPersonController,
                        decoration: InputDecoration(
                            hintText: 'Contact Person',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: _contactNumberController,
                        decoration: InputDecoration(
                            hintText: 'Contact Number',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            )),
                        maxLength: 10,
                        buildCounter: (BuildContext context,
                            {int? currentLength,
                            int? maxLength,
                            bool? isFocused}) {
                          return null;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                            hintText: 'Email ID',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _addressController,
                        decoration: InputDecoration(
                            hintText: 'Address',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: width * 25,
                      height: 129,
                      child: TextFormField(
                        controller: _remarksController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Remarks',
                          hintStyle: GoogleFonts.raleway(
                              color: Color(0xFFF98A6BE), fontSize: 14),
                          fillColor: Color(0xFFFF4F5F7),
                          filled: true,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(height: 16),
                    _isLoading
                        ? Center(child: CircularProgressIndicator())
                        : SizedBox(
                            width: width * 25,
                            child: ElevatedButton(
                              onPressed: _isSubmitting
                                  ? null
                                  : () async {
                                      if (_companyNameController.text.isEmpty ||
                                          _contactPersonController
                                              .text.isEmpty ||
                                          _contactNumberController
                                              .text.isEmpty ||
                                          _remarksController.text.isEmpty ||
                                          _emailController.text.isEmpty ||
                                          _addressController.text.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content:
                                                Text("Please enter the fields"),
                                          ),
                                        );
                                        return;
                                      }
                                      setState(() {
                                        _isSubmitting = true;
                                      });
                                      try {
                                        final createLeadProvider =
                                            Provider.of<CreateLeadProvider>(
                                                context,
                                                listen: false);
                                        CreateEnquiryDtos? response =
                                            await createLeadProvider
                                                .Createleads(CreateLeadRequest(
                                                    place:
                                                        _addressController.text,
                                                    companyname:
                                                        _companyNameController
                                                            .text,
                                                    contactperson:
                                                        _contactPersonController
                                                            .text,
                                                    contactno:
                                                        _contactNumberController
                                                            .text,
                                                    remarks:
                                                        _remarksController.text,
                                                    productType: 0,
                                                    productname: 0));
                                        if (response != null &&
                                            response.status == 1) {
                                          context.pop();
                                          _clearfields();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content:
                                                  Text(response.message ?? ""),
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content: Text(
                                                    response?.message ?? "")),
                                          );
                                        }
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content:
                                              Text("Error: ${e.toString()}"),
                                        ));
                                      } finally {
                                        setState(() {
                                          _isSubmitting = false;
                                        });
                                      }
                                    },
                              child: _isSubmitting
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      'Submit',
                                    ),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
