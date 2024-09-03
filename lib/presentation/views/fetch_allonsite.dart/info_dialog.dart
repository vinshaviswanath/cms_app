import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OnsiteDialogbox extends StatelessWidget {
  const OnsiteDialogbox({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final allonsiteProvider = context.read<FetchaAllOnsiteProvider>();

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 172,
        width: 200,
        child: Column(
          children: [
            // buildFilterOption(
            //   context: context,
            //   icon: Icons.event_note,
            //   color: Theme.of(context).colorScheme.secondaryContainer,
            //   text: 'Search by Date',
            //   onTap: () {
            //     supportProvider.setFilter('Date');

            //     context.pop();
            //   },
            // ),
            // Divider(
            //   endIndent: 10,
            //   indent: 10,
            // ),
            buildFilterOption(
              context: context,
              icon: Icons.check_circle_outline_outlined,
              color: Color(0xFF6AB26A),
              text: 'Complete',
              onTap: () {
                allonsiteProvider.setFilter('Complete');

                context.pop();
              },
            ),
            Divider(
              endIndent: 10,
              indent: 10,
            ),
            buildFilterOption(
              context: context,
              icon: Icons.back_hand_rounded,
              color: Color(0XFFFEC3333),
              text: 'On Hold',
              onTap: () {
                allonsiteProvider.setFilter('On Hold');

                context.pop();
              },
            ),
            Divider(
              endIndent: 10,
              indent: 10,
            ),
            buildFilterOption(
              context: context,
              icon: Icons.timelapse_rounded,
              color: Color(0XFFCEA851),
              text: 'Pending',
              onTap: () {
                allonsiteProvider.setFilter('Pending');

                context.pop();
              },
            ),
            Divider(
              endIndent: 10,
              indent: 10,
            ),
            buildFilterOption(
              context: context,
              icon: Icons.close_rounded,
              color: Color(0xFF8F8F8F),
              text: 'Cancelled',
              onTap: () {
                allonsiteProvider.setFilter('Cancelled');

                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFilterOption({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(width: 10),
          Icon(icon, color: color, size: 15),
          SizedBox(width: 5),
          Text(
            text,
            style: GoogleFonts.raleway(fontSize: 15, color: Color(0XFFF707070)),
          ),
        ],
      ),
    );
  }
}
