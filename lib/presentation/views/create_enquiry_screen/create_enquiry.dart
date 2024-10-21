import 'dart:io';

import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';
import 'package:cms/presentation/logic/create_enquiry_provider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/models/fileupload_model.dart';
import '../../logic/flile_upload_provider.dart';

class CreateEnquiry extends StatefulWidget {
  String productTypeName;
  String productName;
  int productid;
  int productTypeid;

  CreateEnquiry({
    required this.productTypeName,
    required this.productName,
    required this.productTypeid,
    required this.productid,
  });
  @override
  _CreateEnquiryState createState() => _CreateEnquiryState();
}

class _CreateEnquiryState extends State<CreateEnquiry> {
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _contactPersonController =
      TextEditingController();
  final TextEditingController _contactNumberController =
      TextEditingController();
  final TextEditingController _remarksController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _serialnocontroller = TextEditingController();

  bool _isLoading = false;
  List<File> selectedFiles = [];
  List<double> uploadPercentages = [];
  bool _isSubmitting = false;

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'doc', 'pdf'],
      );

      if (result != null) {
        for (PlatformFile file in result.files) {
          File newFile = File(file.path!);
          setState(() {
            selectedFiles.add(newFile);
            uploadPercentages.add(0.0);
          });

          for (int i = 0; i <= 100; i += 10) {
            await Future.delayed(Duration(milliseconds: 500));
            setState(() {
              uploadPercentages[selectedFiles.indexOf(newFile)] = i / 100;
            });
          }
          setState(() {
            uploadPercentages[selectedFiles.indexOf(newFile)] = 1.0;
          });
        }
      }
    } on PlatformException catch (e) {
      print('File picking failed: $e');
    }
  }

  Future<void> _uploadFiles(List<File> files) async {
    final fileUploadProvider =
        Provider.of<FileUploadProvider>(context, listen: false);
    setState(() {
      _isLoading = true;
    });

    try {
      List<int> uploadedFileIds = [];
      for (File file in files) {
        print("File path: ${file.path}");
        FileuploadDtos? response = await fileUploadProvider.uploadFile(
            appName: 'CMS',
            fileType: 'Lead',
            refId: widget.productid,
            file: file,
            fileids: uploadedFileIds);

        if (response != null && response.id != null) {
          uploadedFileIds.add(response.id!);
          print("uploaded fileids..........${uploadedFileIds}");
          setState(() {
            int index = selectedFiles.indexOf(file);
            uploadPercentages[index] = 1.0;
          });
          print("Successfully uploaded file ID: ${response.id}");
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text("Failed to upload file: ${file.path.split('/').last}"),
            ),
          );
        }
      }
    } catch (e) {
      print("Error uploading files: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error uploading files."),
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearfields() {
    _companyNameController.clear();
    _contactPersonController.clear();
    _addressController.clear();
    _contactNumberController.clear();
    _remarksController.clear();
    _emailController.clear();
    _serialnocontroller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFF2F5FC),
      appBar: AppBar(
        toolbarHeight: 70,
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
                  "Enquiry Registration",
                  style: GoogleFonts.raleway(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D3E8A),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.productTypeName,
                  style: GoogleFonts.raleway(
                    fontSize: 12,
                    color: Color(0Xfff00AFEF),
                  ),
                ),
                Text(
                  ">>",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xfff98A6BE),
                  ),
                ),
                Text(
                  widget.productName,
                  style: GoogleFonts.raleway(
                    fontSize: 12,
                    color: Color(0Xfff00AFEF),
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
                        controller: _serialnocontroller,
                        decoration: InputDecoration(
                            hintText: 'Serial No',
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
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Text(
                          "Attach Files",
                          style: GoogleFonts.raleway(
                              color: Color(0xFFF2F52A2),
                              fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        // Container(
                        //   height: 37,
                        //   width: 37,
                        //   decoration: BoxDecoration(
                        //       border: Border.all(color: Color(0xFFF98A6BE)),
                        //       borderRadius: BorderRadius.circular(8)),
                        //   child: Center(
                        //       onTap: () {},
                        //       child: Icon(
                        //         Icons.mic,
                        //         color: Color(0xFFF98A6BE),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        // SizedBox(
                        //   width: 10,
                        // ),
                        Container(
                          height: 37,
                          width: 37,
                          decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFFF98A6BE)),
                              borderRadius: BorderRadius.circular(8)),
                          child: Center(
                            child: GestureDetector(
                              onTap: _pickFile,
                              child: Icon(
                                Icons.attach_file,
                                color: Color(0xFFF98A6BE),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    if (selectedFiles.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(selectedFiles.length, (index) {
                          File file = selectedFiles[index];
                          double uploadPercentage =
                              uploadPercentages[index] * 100;

                          return Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: DottedBorder(
                              color: Color(0xFFF98A6BE),
                              borderType: BorderType.RRect,
                              radius: Radius.circular(10),
                              child: Container(
                                height: 49,
                                width: 345,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Container(
                                        width: 38,
                                        height: 38,
                                        decoration: BoxDecoration(
                                            color: Color(0xFFFF2F5FC),
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxWidth: 200,
                                          ),
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5),
                                            child: Text(
                                              file.path.split('/').last,
                                              style: TextStyle(
                                                  color: Color(0XFFF00AFEF),
                                                  fontSize: 12),
                                              overflow: TextOverflow
                                                  .ellipsis, // Handle overflow
                                              maxLines:
                                                  1, // Limit text to one line
                                            ),
                                          ),
                                        ),
                                        if (uploadPercentage < 100)
                                          SizedBox(
                                            width: 200,
                                            child: LinearProgressIndicator(
                                              backgroundColor:
                                                  Color(0XfffDFDFDF),
                                              color: Color(0xFFF00AFEF),
                                              value: uploadPercentages[index],
                                            ),
                                          ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 6),
                                          child: Text(
                                            '${_getFileSize(file)}',
                                            style: TextStyle(
                                                color: Color(0XFFF98A6BE),
                                                fontSize: 8),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    if (uploadPercentage == 100)
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            selectedFiles.removeAt(index);
                                            uploadPercentages.removeAt(index);
                                          });
                                        },
                                        icon: Icon(
                                          Icons.delete,
                                          color: Color(0xFFF98A6BE),
                                          size: 14,
                                        ),
                                      ),
                                    if (uploadPercentage < 100)
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            selectedFiles.removeAt(index);
                                            uploadPercentages.removeAt(index);
                                          });
                                        },
                                        icon: Icon(
                                          Icons.close,
                                          color: Color(0xFFF98A6BE),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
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
                                      if (_companyNameController.text.isEmpty ||
                                          _addressController.text.isEmpty ||
                                          _contactPersonController
                                              .text.isEmpty ||
                                          _contactNumberController
                                              .text.isEmpty ||
                                          _remarksController.text.isEmpty ||
                                          _emailController.text.isEmpty ||
                                          _serialnocontroller.text.isEmpty) {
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
                                        final createEnquiryProvider =
                                            Provider.of<CreateEnquiryProvider>(
                                                context,
                                                listen: false);
                                        CreateEnquiryDtos?
                                            response =
                                            await createEnquiryProvider
                                                .CreateEnquiry(CreateEnquiryRequest(
                                                    place: _addressController
                                                        .text,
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
                                                    productname:
                                                        widget.productid,
                                                    productType:
                                                        widget.productTypeid,
                                                    email:
                                                        _emailController.text,
                                                    serialno:
                                                        _serialnocontroller
                                                            .text));
                                        if (response != null &&
                                            response.status == 1) {
                                          for (var file in selectedFiles) {
                                            await _uploadFiles(selectedFiles);
                                          }

                                          context.pushNamed("home");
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

  String _getFileSize(File file) {
    int bytes = file.lengthSync();
    double kb = bytes / 1024;
    if (kb < 1024) {
      return '${kb.toStringAsFixed(2)} KB';
    } else {
      double mb = kb / 1024;
      return '${mb.toStringAsFixed(2)} MB';
    }
  }
}
