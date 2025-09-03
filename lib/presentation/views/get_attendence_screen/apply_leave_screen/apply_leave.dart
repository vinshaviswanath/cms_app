import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cms/data/models/apply_leaves_model.dart';
import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/logic/flile_upload_provider.dart';
import 'package:cms/presentation/views/get_attendence_screen/apply_leave_screen/info_dialogbox.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../data/models/fileupload_model.dart';
import '../../../../domain/request/apply_leave_request.dart';
import '../../../logic/apply_leave_provider.dart';
import '../../../logic/leave_balance_provider.dart';

class ApplyLeave extends StatefulWidget {
  int productid;

  ApplyLeave({required this.productid});
  @override
  _ApplyLeaveState createState() => _ApplyLeaveState();
}

class _ApplyLeaveState extends State<ApplyLeave> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _startDateController = TextEditingController();
  TextEditingController _endDateController = TextEditingController();
  TextEditingController _reasonController = TextEditingController();
  String? _selectedLeaveType;

  bool mng = false;
  bool evng = false;
  bool _startHalfDay = false;
  bool _endHalfDay = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    Provider.of<LeaveBalanceProvider>(context, listen: false)
        .fetchLeaveBalances();
  }

  bool _isLoading = false;
  List<File> selectedFiles = [];
  List<double> uploadPercentages = [];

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
            fileType: 'Leave',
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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: WidgetStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            Text(
              'Leave Application',
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
            Spacer(),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: IconButton(
                onPressed: () {
                  showModal(
                    context: context,
                    builder: (context) => FluidDialog(
                      defaultDecoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      rootPage: FluidDialogPage(
                        alignment: Alignment.topRight,
                        builder: (context) => SizedBox(
                          height: 80,
                          width: 140,
                          child: LeaveDialogbox(),
                        ),
                      ),
                    ),
                  );
                },
                icon: Icon(
                  Icons.tune_outlined,
                  size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                  color: Color(0xfff2F52A2),
                ),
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
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Consumer<LeaveBalanceProvider>(
                      builder: (context, provider, child) {
                        final leavedata = provider.leaveBalance?.data;
                        if (leavedata == null) {
                          return Center(child: SizedBox());
                        }
                        return SizedBox(
                          width: width * 25,
                          height: 44,
                          child: DropdownButtonFormField<String>(
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            value: _selectedLeaveType,
                            decoration: InputDecoration(
                              hintText: 'Leave Type',
                              hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE),
                                fontSize: 14,
                              ),
                              fillColor: Color(0xFFFF4F5F7),
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                            ),
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Color(0xfff2F52A2),
                            ),
                            items: leavedata
                                .map((leaveType) => DropdownMenuItem<String>(
                                      value: leaveType.id
                                          .toString(), // Use id as the value
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            leaveType.leaveType ?? "",
                                            style: TextStyle(fontSize: 14),
                                          ),
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundColor: Color.fromARGB(
                                                255, 228, 234, 245),
                                            child: Text(
                                              leaveType.leaveBalance! % 1 == 0
                                                  ? leaveType.leaveBalance!
                                                      .toInt()
                                                      .toString()
                                                  : leaveType.leaveBalance
                                                      .toString(),
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0xfff2F52A2),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedLeaveType = value;
                                print(
                                    "Selected leave type ID: $_selectedLeaveType");
                              });
                            },
                            // Display only the selected leave type's name
                            selectedItemBuilder: (context) {
                              return leavedata.map((leaveType) {
                                return Text(
                                  leaveType.leaveType ?? "",
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.black),
                                );
                              }).toList();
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
                        controller: _startDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: 'Leave From',
                          hintStyle: GoogleFonts.raleway(
                              color: Color(0xFFF98A6BE), fontSize: 14),
                          fillColor: Color(0xFFFF4F5F7),
                          filled: true,
                          suffixIcon: Icon(
                            Icons.calendar_month_outlined,
                            color: Color(0XFFF2F52A2),
                            size: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select start date';
                          }
                          return null;
                        },
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                            builder: (context, child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                    colorScheme: ColorScheme.light(
                                      primary: Color(
                                          0XFFF2F52A2), // header background color
                                      onPrimary:
                                          Colors.white, // header text color
                                      onSurface: Color(0xFFF98A6BE),
                                    ),
                                    textButtonTheme: TextButtonThemeData(
                                      style: TextButton.styleFrom(),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (pickedDate != null) {
                            _startDateController.text =
                                DateFormat('dd-MMM-yyyy').format(pickedDate);
                          }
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
                        controller: _endDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: 'Leave To',
                          hintStyle: GoogleFonts.raleway(
                              color: Color(0xFFF98A6BE), fontSize: 14),
                          fillColor: Color(0xFFFF4F5F7),
                          filled: true,
                          suffixIcon: Icon(
                            Icons.calendar_month_outlined,
                            color: Color(0XFFF2F52A2),
                            size: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select start date';
                          }
                          return null;
                        },
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                            builder: (context, child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                    colorScheme: ColorScheme.light(
                                      primary: Color(
                                          0XFFF2F52A2), // header background color
                                      onPrimary:
                                          Colors.white, // header text color
                                      onSurface: Color(0xFFF98A6BE),
                                    ),
                                    textButtonTheme: TextButtonThemeData(
                                      style: TextButton.styleFrom(),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (pickedDate != null) {
                            _endDateController.text =
                                DateFormat('dd-MMM-yyyy').format(pickedDate);
                          }
                        },
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Morning Half Day',
                              style: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                            ),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(
                                activeColor: Color(0xFFF00AFEF),
                                inactiveThumbColor: Colors.grey,
                                value: _startHalfDay,
                                onChanged: (value) {
                                  setState(() {
                                    _startHalfDay = value;
                                    if (value) {
                                      _endHalfDay = false;
                                    }
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Evening Half Day',
                              style: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                            ),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(
                                  activeColor: Color(0xFFF00AFEF),
                                  inactiveThumbColor: Colors.grey,
                                  value: _endHalfDay,
                                  onChanged: (value) {
                                    setState(() {
                                      _endHalfDay = value;
                                      if (value) {
                                        _startHalfDay = false;
                                      }
                                    });
                                  }),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      width: width * 25,
                      height: 129,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: _reasonController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Reason',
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
                    Container(
                      child: _selectedLeaveType == '4'
                          ? Row(
                              children: [
                                Text(
                                  "Attach Files",
                                  style: GoogleFonts.raleway(
                                      color: Color(0xFFF2F52A2),
                                      fontWeight: FontWeight.bold),
                                ),
                                Spacer(),
                                Container(
                                  height: 37,
                                  width: 37,
                                  decoration: BoxDecoration(
                                      border:
                                          Border.all(color: Color(0xFFF98A6BE)),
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
                            )
                          : SizedBox(),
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
                    SizedBox(height: 20),
                    SizedBox(
                      width: width * 25,
                      child: ElevatedButton(
                        onPressed: _isSubmitting
                            ? null
                            : () async {
                                if (_startDateController.text.isEmpty ||
                                    _endDateController.text.isEmpty ||
                                    _reasonController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please enter the fields"),
                                    ),
                                  );
                                  return;
                                }
                                setState(() {
                                  _isSubmitting = true;
                                });
                                try {
                                  final applyleaveprovider =
                                      Provider.of<ApplyLeaveProvider>(context,
                                          listen: false);

                                  ApplyLeaveDtos? response =
                                      await applyleaveprovider.leaveapply(
                                          ApplyLeaveRequest(
                                              leavetype: int.parse(
                                                  _selectedLeaveType ?? ""),
                                              startDate:
                                                  _startDateController.text,
                                              endDate: _endDateController.text,
                                              startHalf: _startHalfDay,
                                              endHalf: _endHalfDay,
                                              reason: _reasonController.text));

                                  if (response != null &&
                                      response.status == 1) {
                                    Provider.of<AppliedLeaveProvider>(context,
                                            listen: false)
                                        .appliedleaves();
                                    context.pop();

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(response.message ?? ""),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content:
                                              Text(response?.message ?? "")),
                                    );
                                  }
                                } catch (e) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text("Error: ${e.toString()}"),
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
                            : Text('Apply'),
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
