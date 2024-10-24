import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/data/fetch_lead_data.dart';
import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/edit_enqlead.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EnquiryDetailPage extends StatelessWidget {
  final FetchEnquiryData Enquiry;
  EnquiryDetailPage({required this.Enquiry});
  @override
  Widget build(BuildContext context) {
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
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
        title: Text(
          'ID:${Enquiry.slno}',
          style: TextStyle(
            fontSize: 24,
            fontFamily: 'roboto',
            color: Color(0xFF3D3E8A),
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28)),
              ),
              height: MediaQuery.of(context).size.height * 0.730,
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.065),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      Enquiry.companyName ?? "",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.raleway(
                          color: Color(0XFFF3D3E8A),
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text("Contact Person: ",
                            style: GoogleFonts.raleway(
                              color: Color(0xfff98A6BE),
                              fontSize: 11,
                            )),
                        SizedBox(
                          width: 5,
                        ),
                        Text('${Enquiry.contactPerson}, ',
                            style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                        SizedBox(
                          width: 5,
                        ),
                        Text('${Enquiry.contactNo}',
                            style: TextStyle(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                                fontFamily: 'Courier'))
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: IntrinsicHeight(
                          child: Container(
                            width: 300,
                            height: 35,
                            child: Text("Address: ${Enquiry.place}",
                                style: GoogleFonts.raleway(
                                  color: Color(0XFFF98A6BE),
                                  fontSize: 11,
                                )),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text(
                          "Status: ",
                          style: GoogleFonts.raleway(
                            color: Color(0XFFF98A6BE),
                            fontSize: 11,
                          ),
                        ),
                        IntrinsicWidth(
                          child: Container(
                            height: 18,
                            decoration: BoxDecoration(
                              color: statusDisplay
                                  .getStatusColor(Enquiry.leadStatus),
                              borderRadius: BorderRadius.circular(9),
                              border: Border.all(
                                color: statusDisplay
                                    .getStatusBorderColor(Enquiry.leadStatus),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '   ${Enquiry.leadStatus}   ',
                                style: TextStyle(
                                  color: Color(0xFFF7B7B7B),
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        if (Enquiry.leadStatus != 'Pending')
                          Text(
                            "Allocated To : ${Enquiry.allocatedTo}      ",
                            style: GoogleFonts.raleway(
                              color: Color(0XFFF98A6BE),
                              fontSize: 11,
                            ),
                          )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Divider(
                    indent: 20,
                    endIndent: 20,
                    color: Color(0xFFFD1D1D1),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Remarks",
                                style: GoogleFonts.raleway(
                                    color: Color(0XFFF2F52A2),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold))),
                        SizedBox(
                          height: 5,
                        ),
                        IntrinsicHeight(
                          child: Container(
                            width: double.infinity,
                            child: Text(
                              Enquiry.remarks ?? "",
                              style: GoogleFonts.raleway(
                                  fontSize: 12, color: Color(0XFFF98A6BE)),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        if ((Enquiry.productType != null &&
                                Enquiry.productType!.isNotEmpty) ||
                            (Enquiry.productName != null &&
                                Enquiry.productName!.isNotEmpty))
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Product",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0XFFF2F52A2),
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  if (Enquiry.productType != null &&
                                      Enquiry.productType!.isNotEmpty)
                                    IntrinsicWidth(
                                      child: Container(
                                        height: 30,
                                        child: Center(
                                          child: Text(
                                            '     ${Enquiry.productType}     ',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xfff919191),
                                            ),
                                          ),
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(32),
                                          color: Color(0xffffEEEEEE),
                                        ),
                                      ),
                                    ),
                                  if (Enquiry.productType != null &&
                                      Enquiry.productType!.isNotEmpty)
                                    SizedBox(width: 10),
                                  if (Enquiry.productName != null &&
                                      Enquiry.productName!.isNotEmpty)
                                    IntrinsicWidth(
                                      child: Container(
                                        height: 30,
                                        child: Center(
                                          child: Text(
                                            '     ${Enquiry.productName}     ',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xfff919191),
                                            ),
                                          ),
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(32),
                                          color: Color(0xffffEEEEEE),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          )
                        else
                          SizedBox.shrink(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                child: Center(
                  child: Text(
                    Enquiry.companyName!.isNotEmpty
                        ? Enquiry.companyName!.substring(0, 1)
                        : "!",
                    style: GoogleFonts.raleway(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 50,
                    ),
                  ),
                ),
                height: MediaQuery.of(context).size.height * 0.113,
                width: MediaQuery.of(context).size.width * 0.241,
                decoration: BoxDecoration(
                    color: Color(0xFFA2BAFF),
                    borderRadius: BorderRadius.circular(18)),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: 50,
        width: 50,
        child: FloatingActionButton(
          onPressed: () {
            showEditEnquiryDialog(
                context,
                Enquiry.contactPerson ?? '',
                Enquiry.contactNo ?? '',
                Enquiry.place ?? '',
                Enquiry.remarks ?? '');
          },
          backgroundColor: Color(0XFFF2F52A2),
          foregroundColor: Colors.white,
          elevation: 10,
          splashColor: Color(0XFFF00AFEF),
          child: Icon(
            Icons.edit,
            size: 20,
          ),
        ),
      ),
    );
  }
}
