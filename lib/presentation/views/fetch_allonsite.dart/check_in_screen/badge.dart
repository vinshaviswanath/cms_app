// import 'package:flutter/material.dart';

// class AvatarBadge extends StatefulWidget {
//   final List<Map<String, dynamic>> RandomImages;
//   final int index;
//   const AvatarBadge({Key? key, required this.RandomImages, required this.index})
//       : super(key: key);

//   @override
//   State<AvatarBadge> createState() => _AvatarBadgeState();
// }

// class _AvatarBadgeState extends State<AvatarBadge> {
//   @override
//   void initState() {
//     print("init random...............................${widget.RandomImages}");

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           for (int i = 0; i < widget.RandomImages.length; i++)
//             Align(
//               widthFactor: 0.5,
//               child: CircleAvatar(
//                 radius: 10,
//                 backgroundColor: Colors.white,
//                 child: CircleAvatar(
//                   radius: 50,
//                   backgroundImage: NetworkImage(
//                       "http://manvish.mnets.in/GetImage.aspx?EmpID=${widget.RandomImages[widget.index]['EmpID'][i]}"),
//                 ),
//               ),
//             )
//         ],
//       ),
//     );
//   }
// }
