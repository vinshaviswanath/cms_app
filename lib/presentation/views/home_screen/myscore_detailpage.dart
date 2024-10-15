import 'package:cms/data/models/data/team_score_data.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../logic/score_provider.dart';

class MyScoreDetailPage extends StatefulWidget {
  const MyScoreDetailPage({super.key});

  @override
  State<MyScoreDetailPage> createState() => _MyScoreDetailPageState();
}

class _MyScoreDetailPageState extends State<MyScoreDetailPage> {
  @override
  void initState() {
    super.initState();
    Provider.of<ScoreProvider>(context, listen: false).myscore();
    Provider.of<ScoreProvider>(context, listen: false).teamscore();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: const MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            context.pop(context);
          },
        ),
        backgroundColor: const Color(0xFFF2F5FC),
        title: Row(
          children: [
            const SizedBox(width: 30),
            Text(
              'Score Cards',
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF3D3E8A),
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
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Score Card",
                      style: GoogleFonts.raleway(
                          color: const Color(0xff3D3E8A),
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Consumer<ScoreProvider>(
                      builder: (context, myscoreprovider, child) {
                        final myscore = myscoreprovider.myscores?.data;
                        if (myscore != null && myscore.isNotEmpty) {
                          return Container(
                            width: MediaQuery.of(context).size.width * 0.94,
                            height: 90,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 244, 249, 252),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: myscore.length,
                              itemBuilder: (context, index) {
                                final mydata = myscore[index];
                                return Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: const Color(0xffDFDFDF),
                                            width: 1,
                                          ),
                                        ),
                                        child: Tooltip(
                                          message: mydata.info,
                                          decoration: BoxDecoration(
                                            border: Border.all(width: .05),
                                            color: Colors
                                                .white, // Background color of the tooltip
                                            borderRadius: BorderRadius.circular(
                                                4), // Optional: rounded corners
                                          ),
                                          textStyle: GoogleFonts.raleway(
                                            color: Color(0xfff3D3E8A),
                                            fontSize:
                                                10, // Optional: customize font size
                                          ),
                                          child: CircleAvatar(
                                            radius: 24,
                                            backgroundColor:
                                                const Color(0xffFFEBE9),
                                            child: Text(
                                              '${mydata.perc}%',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                    const SizedBox(height: 5),
                    Consumer<ScoreProvider>(
                      builder: (context, teamscoreprovider, child) {
                        final teamscore = teamscoreprovider.teamscores?.data;
                        if (teamscore != null && teamscore.isNotEmpty) {
                          final Map<String, List<TeamScoreData>> uniqueTeams =
                              {};
                          for (var score in teamscore) {
                            final name = score.name ?? "";
                            if (uniqueTeams.containsKey(name)) {
                              uniqueTeams[name]!.add(score);
                            } else {
                              uniqueTeams[name] = [score];
                            }
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "My Team",
                                style: GoogleFonts.raleway(
                                  color: const Color(0xff3D3E8A),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: ListView.builder(
                                  itemCount: uniqueTeams.length,
                                  itemBuilder: (context, index) {
                                    final name =
                                        uniqueTeams.keys.elementAt(index);
                                    final scores = uniqueTeams[name]!;
                                    final firstScore = scores.first;

                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.94,
                                            height: 125,
                                            decoration: BoxDecoration(
                                              color: const Color.fromARGB(
                                                  255, 244, 249, 252),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Column(children: [
                                              Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: CircleAvatar(
                                                      radius: 24,
                                                      backgroundImage: firstScore
                                                                  .empId !=
                                                              null
                                                          ? NetworkImage(
                                                              'http://manvish.mnets.in/GetImage.aspx?EmpID=${firstScore.empId}')
                                                          : null,
                                                      backgroundColor:
                                                          Colors.grey[200],
                                                      child: firstScore.empId ==
                                                              null
                                                          ? Icon(Icons.person,
                                                              color: Colors
                                                                  .grey[800])
                                                          : null,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "${scores.first.name}",
                                                        style:
                                                            GoogleFonts.raleway(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: const Color(
                                                              0xFF3D3E8A),
                                                        ),
                                                      ),
                                                      Text(
                                                        "${scores.first.desg}",
                                                        style:
                                                            GoogleFonts.raleway(
                                                          fontSize: 11,
                                                          color: Color(
                                                              0xfff98A6BE),
                                                        ),
                                                      ),
                                                      const SizedBox(height: 5),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 5),
                                              Consumer<ScoreProvider>(
                                                builder: (context,
                                                    teamscoreprovider, child) {
                                                  final teamscore1 = teamscore!
                                                      .where((element) =>
                                                          element.name ==
                                                          scores.first.name)
                                                      .toList();
                                                  if (teamscore1 != null &&
                                                      teamscore1.isNotEmpty) {
                                                    return SizedBox(
                                                      height: 50,
                                                      child: ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount:
                                                            teamscore1.length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          final score =
                                                              teamscore1[index];

                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8.0),
                                                            child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: const Color(
                                                                          0xfffDFDFDF),
                                                                      width: 1,
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      Tooltip(
                                                                    message: score
                                                                        .info,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      border: Border.all(
                                                                          width:
                                                                              .05),
                                                                      color: Colors
                                                                          .white, // Background color of the tooltip
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              4), // Optional: rounded corners
                                                                    ),
                                                                    textStyle:
                                                                        GoogleFonts
                                                                            .raleway(
                                                                      color: Color(
                                                                          0xfff3D3E8A),
                                                                      fontSize:
                                                                          10, // Optional: customize font size
                                                                    ),
                                                                    child:
                                                                        CircleAvatar(
                                                                      radius:
                                                                          24,
                                                                      backgroundColor:
                                                                          const Color(
                                                                              0xfffFFEBE9),
                                                                      child:
                                                                          Text(
                                                                        '${score.perc}%',
                                                                        style:
                                                                            const TextStyle(
                                                                          fontSize:
                                                                              16,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    );
                                                  } else {
                                                    return SizedBox();
                                                  }
                                                },
                                              ),
                                            ]),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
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
