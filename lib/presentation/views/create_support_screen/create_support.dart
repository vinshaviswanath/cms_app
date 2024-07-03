import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/request/create_support_request.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateSupport extends StatefulWidget {
  @override
  _CreateSupportState createState() => _CreateSupportState();
}

class _CreateSupportState extends State<CreateSupport> {
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController contactPersonController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController placeController = TextEditingController();
  final TextEditingController problemController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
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
              "Support Request",
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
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
                      width: 344,
                      height: 44,
                      child: TextFormField(
                        controller: companyNameController,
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
                      width: 344,
                      height: 44,
                      child: TextFormField(
                        controller: contactPersonController,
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
                      width: 344,
                      height: 44,
                      child: TextFormField(
                        controller: contactNumberController,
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
                      width: 344,
                      height: 44,
                      child: TextFormField(
                        controller: placeController,
                        decoration: InputDecoration(
                            hintText: 'Place',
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
                      width: 344,
                      height: 129,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: problemController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          hintText: 'Issue/Problem',
                          hintStyle: GoogleFonts.raleway(
                              color: Color(0xFFF98A6BE), fontSize: 14),
                          fillColor: Color(0xFFFF4F5F7),
                          filled: true,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    _isLoading
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                minimumSize: Size(344, 55),
                                backgroundColor: Color(0xFFF00AFEF),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13))),
                            onPressed: () async {
                              if (companyNameController.text.isEmpty ||
                                  contactPersonController.text.isEmpty ||
                                  contactNumberController.text.isEmpty ||
                                  placeController.text.isEmpty ||
                                  problemController.text.isEmpty) {
                                print('Please enter all values');
                                return;
                              }
                              final createsupportProvider =
                                  Provider.of<CreateSupportProvider>(context,
                                      listen: false);

                              CreateSupportDtos? response =
                                  await createsupportProvider.createSupport(
                                      CreateSupportRequest(
                                          companyname:
                                              companyNameController.text,
                                          contactperson:
                                              contactPersonController.text,
                                          contactno:
                                              contactNumberController.text,
                                          place: placeController.text,
                                          problem: problemController.text));
                              if (response != null && response.status == 1) {
                                context.pushNamed('home');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Color(0xFFFF2F5FC),
                                    content: Text(
                                      "Support created successfully",
                                      style:
                                          TextStyle(color: Color(0xFFF3D3E8A)),
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Color(0xFFFF2F5FC),
                                    content: Text(
                                      "Failed",
                                      style:
                                          TextStyle(color: Color(0xFFF3D3E8A)),
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'Submit',
                              style: GoogleFonts.raleway(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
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
