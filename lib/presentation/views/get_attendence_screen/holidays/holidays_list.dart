import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../data/models/data/holidayslist_data.dart';
import '../../../logic/holidayslist_provider.dart';

class HolidaysPage extends StatefulWidget {
  @override
  _HolidaysPageState createState() => _HolidaysPageState();
}

class _HolidaysPageState extends State<HolidaysPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HolidaysListProvider>(context, listen: false).fetchHolidays();
    });
  }

  DateTime parseCustomDate(String dateStr) {
    try {
      return DateFormat('dd-MMM-yyyy').parse(dateStr);
    } catch (e) {
      throw FormatException('Invalid date format', dateStr);
    }
  }

  List<HolidaysListData> sortHolidaysByDate(List<HolidaysListData> holidays) {
    holidays.sort((a, b) {
      DateTime dateA = parseCustomDate(a.date ?? '');
      DateTime dateB = parseCustomDate(b.date ?? '');
      return dateA.compareTo(dateB);
    });
    return holidays;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Holidays'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
              child: Stack(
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
                child: Consumer<HolidaysListProvider>(
                  builder: (context, provider, child) {
                    final holidays = provider.holiday?.data ?? [];
                    final sortedHolidays = sortHolidaysByDate(holidays);

                    if (sortedHolidays.isEmpty) {
                      return Center(child: Text('No holidays available.'));
                    }

                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            Table(
                              border: TableBorder(
                                horizontalInside: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                verticalInside: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                top: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                bottom: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                left: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                right: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                              ),
                              columnWidths: {
                                0: FlexColumnWidth(0.15),
                                1: FlexColumnWidth(0.3),
                                2: FlexColumnWidth(0.3),
                                3: FlexColumnWidth(0.15),
                              },
                              children: [
                                TableRow(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Sl No',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Date',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Holiday',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Day',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                  ],
                                ),
                                ...sortedHolidays.asMap().entries.map((entry) {
                                  int index =
                                      entry.key + 1; // For serial number
                                  HolidaysListData holiday = entry.value;
                                  DateTime date =
                                      parseCustomDate(holiday.date ?? '');
                                  return TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(index.toString(),
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                            DateFormat('dd-MMM-yyyy')
                                                .format(date),
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(holiday.reason ?? '',
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                            DateFormat('EEEE')
                                                .format(date)
                                                .substring(0, 3),
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }
}
