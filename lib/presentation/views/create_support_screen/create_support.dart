import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/request/create_support_request.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/supportproduct_provider.dart';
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
  String? _selectedproduct;
  bool _isSubmitting = false;
  void _clearfields() {
    companyNameController.clear();
    contactPersonController.clear();
    contactNumberController.clear();
    placeController.clear();
    problemController.clear();
  }

  @override
  void initState() {
    super.initState();
    Provider.of<SupportProductProvider>(context, listen: false)
        .fetchsupportproducts();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Support Requests',
          style: GoogleFonts.raleway(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3D3E8A),
          ),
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
                    Consumer<SupportProductProvider>(
                      builder: (context, provider, child) {
                        final supportproduct = provider.supportProduct?.data;
                        if (supportproduct == null) {
                          return Center(child: Text(""));
                        }
                        return SizedBox(
                          width: width * 25,
                          height: 44,
                          child: DropdownButtonFormField<String>(
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            value: _selectedproduct,
                            decoration: InputDecoration(
                                hintText: 'Prodcut Type',
                                hintStyle: GoogleFonts.raleway(
                                    color: Color(0xFFF98A6BE), fontSize: 14),
                                fillColor: Color(0xFFFF4F5F7),
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8)),
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Color(0xfff2F52A2),
                            ),
                            items: supportproduct
                                .map((support) => DropdownMenuItem<String>(
                                      child: Text(
                                        support.productType ?? "",
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      value: support.productType,
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedproduct = value;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select a leave type';
                              }
                              return null;
                            },
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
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
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: contactNumberController,
                        keyboardType: TextInputType.number,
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
                        controller: placeController,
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
                        : SizedBox(
                            width: width * 25,
                            child: ElevatedButton(
                              onPressed: _isSubmitting
                                  ? null
                                  : () async {
                                      if (companyNameController.text.isEmpty ||
                                          contactPersonController
                                              .text.isEmpty ||
                                          contactNumberController
                                              .text.isEmpty ||
                                          placeController.text.isEmpty ||
                                          problemController.text.isEmpty) {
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
                                        setState(() {
                                          _isSubmitting = true;
                                        });
                                      });
                                      try {
                                        final createsupportProvider =
                                            Provider.of<CreateSupportProvider>(
                                                context,
                                                listen: false);

                                        CreateSupportDtos? response =
                                            await createsupportProvider.createSupport(
                                                CreateSupportRequest(
                                                    companyname:
                                                        companyNameController
                                                            .text,
                                                    contactperson:
                                                        contactPersonController
                                                            .text,
                                                    contactno:
                                                        contactNumberController
                                                            .text,
                                                    place: placeController.text,
                                                    problem:
                                                        problemController.text,
                                                    productType:
                                                        _selectedproduct ??
                                                            ""));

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
                                              content:
                                                  Text(response?.message ?? ""),
                                            ),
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
