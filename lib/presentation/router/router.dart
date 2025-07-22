import 'package:cms/presentation/views/create_enquiry_screen/create_enquiry.dart';
import 'package:cms/presentation/views/create_lead_screen/create_lead.dart';
import 'package:cms/presentation/views/create_support_screen/create_support.dart';
import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/EnquiryLead_detailpage.dart';
import 'package:cms/presentation/views/fetch_Lead_Enquiry_screen/fetch_EnquiryLead.dart';
import 'package:cms/presentation/views/fetch_allonsite.dart/check_in_screen/check_in.dart';
import 'package:cms/presentation/views/fetch_support_screen/fetch_support.dart';
import 'package:cms/presentation/views/fetch_support_screen/support_detailpage.dart';
import 'package:cms/presentation/views/get_attendence_screen/applied_leave_screen/applied_leaves.dart';
import 'package:cms/presentation/views/get_attendence_screen/applied_leave_screen/leave_detailpage.dart';
import 'package:cms/presentation/views/get_attendence_screen/apply_leave_screen/apply_leave.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_approval_screen.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_list_screen/attendance_list_detailpage.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_list_screen/attendance_list_screen.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance_detail_screen/attendance_detailpage.dart';
import 'package:cms/presentation/views/get_attendence_screen/holidays/holidays_list.dart';
import 'package:cms/presentation/views/get_attendence_screen/leave_balance_screen/leave_balance.dart';
import 'package:cms/presentation/views/home_screen/bottom_navigation.dart';
import 'package:cms/presentation/views/home_screen/home_screen.dart';
import 'package:cms/presentation/views/home_screen/myscore_detailpage.dart';
import 'package:cms/presentation/views/loginscreen/login_addpin_screen.dart';
import 'package:cms/presentation/views/loginscreen/login_screen.dart';
import 'package:cms/presentation/views/loginscreen/reset_pswd_screen.dart';
import 'package:cms/presentation/views/product_gallery/product_seeall_widget.dart';
import 'package:cms/presentation/views/product_type_screen/product_type.dart';
import 'package:cms/presentation/views/products_screen.dart/products.dart';
import 'package:cms/presentation/views/splashscreen/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/data/product_typelist_data.dart';
import '../views/fetch_allonsite.dart/fetch_allonsite.dart';
import '../views/home_screen/changepin_screen.dart';
import '../views/product_gallery/product_gallerydetail.dart';
import '../views/product_gallery/product_gallerylist.dart';

class AppRouter {
  static final router = GoRouter(initialLocation: "/", routes: [
    GoRoute(
      path: "/",
      name: "splashscreen",
      builder: (context, state) {
        return Splashscreen();
      },
    ),
    GoRoute(
      path: "/login",
      name: "login",
      builder: (context, state) {
        return LoginPage();
      },
    ),
    GoRoute(
      path: "/addpin",
      name: "addpin",
      builder: (context, state) {
        return AddPinPage();
      },
    ),
    GoRoute(
        name: "changepin",
        path: "/ChangePinPage",
        builder: (context, state) {
          return ChangePinPage();
        }),
    GoRoute(
      path: "/resetpwd",
      name: "resetpwd",
      builder: (context, state) {
        return ResetPassword();
      },
    ),
    ShellRoute(
        navigatorKey: GlobalKey<NavigatorState>(),
        builder: (context, state, child) {
          return CustomBottomBar(child: child);
        },
        routes: [
          GoRoute(
              name: "home",
              path: "/homepage",
              pageBuilder: (context, state) {
                final token = state.uri.queryParameters['token'] ?? '';
                return NoTransitionPage(
                  child: Homescreen(
                    token: token,
                    key: state.pageKey,
                  ),
                );
              },
              routes: [
                GoRoute(
                  name: "products",
                  path: "productspage",
                  pageBuilder: (context, state) {
                    final productTypeId = state.extra as Map<String, dynamic>;
                    final productTypeName = state.extra as Map<String, dynamic>;
                    return CustomTransitionPage(
                      child: ProductsPage(
                          productTypeId: productTypeId['id'] ?? "",
                          productTypeName: productTypeName['name'] ?? ""),
                    );
                  },
                ),
                GoRoute(
                  name: "createEnquiry",
                  path: "createEnquiry",
                  pageBuilder: (context, state) {
                    final productTypeName = state.extra as Map<String, dynamic>;
                    final productName = state.extra as Map<String, dynamic>;
                    final productTypeid = state.extra as Map<String, dynamic>;
                    final productid = state.extra as Map<String, dynamic>;
                    return CustomTransitionPage(
                      child: CreateEnquiry(
                          productTypeName: productTypeName['typename'],
                          productName: productName['name'],
                          productTypeid: productTypeid['typeid'],
                          productid: productid['id']),
                    );
                  },
                ),
                GoRoute(
                  name: "createLead",
                  path: "createLeads",
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(child: CreateLead());
                  },
                ),
                GoRoute(
                  name: "createsupport",
                  path: "createsupport",
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(child: CreateSupport());
                  },
                ),
                GoRoute(
                  path: "productypes",
                  name: "productypes",
                  pageBuilder: (BuildContext context, GoRouterState state) {
                    return CustomTransitionPage(child: ProductTypesPage());
                  },
                ),
                GoRoute(
                  path: "productgallery",
                  name: "productgallery",
                  pageBuilder: (BuildContext context, GoRouterState state) {
                    return CustomTransitionPage(child: ProductGalleryList());
                  },
                ),
                GoRoute(
                  name: "productgallerytype",
                  path: "productgallerytypePage",
                  pageBuilder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>;
                    final productid = state.extra as Map<String, dynamic>;
                    final ProductTypeListData productTypeListData =
                        extra['productGalleryTypeListData'];

                    return CustomTransitionPage(
                      child: ProductGalleryType(
                          productid: productid['productid'],
                          productTypeListData: productTypeListData),
                    );
                  },
                ),
                GoRoute(
                    name: "productgallerydetail",
                    path: "productgallerydetailPage",
                    pageBuilder: (context, state) {
                      final productid = state.extra as Map<String, dynamic>;
                      return CustomTransitionPage(
                        child: ProductGalleryDetail(
                            productid: productid['productid']),
                      );
                    }),
                GoRoute(
                  name: "myscoredetail",
                  path: "myscoredetailPage",
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(child: MyScoreDetailPage());
                  },
                )
              ]),
          GoRoute(
              path: "/fetchleadenq",
              name: "fetchleadenq",
              builder: (context, state) {
                return FetchEnquiryLead(
                  key: state.pageKey,
                );
              },
              routes: [
                GoRoute(
                  name: "EnquiryDetail",
                  path: "EnquiryDetailpage",
                  pageBuilder: (context, state) {
                    final lead = state.extra as Map<String, dynamic>;
                    return CustomTransitionPage(
                        child: EnquiryDetailPage(
                      Enquiry: lead['leads'],
                      edit: lead['edit'],
                      id: lead['id'],
                    ));
                  },
                ),
              ]),
          GoRoute(
              path: "/fetchsupport",
              name: "fetchsupport",
              builder: (context, state) {
                return Fetchsupport(
                  key: state.pageKey,
                );
              },
              routes: [
                GoRoute(
                  name: "supportdetail",
                  path: "supportdetailpage",
                  pageBuilder: (context, state) {
                    final supports = state.extra as Map<String, dynamic>;
                    return CustomTransitionPage(
                      child: SupportDetailPage(support: supports['supports']),
                    );
                  },
                ),
              ]),
          GoRoute(
              path: "/fetchonsite",
              name: "fetchonsite",
              pageBuilder: (context, state) {
                return CustomTransitionPage(
                  child: FetchAllOnsite(
                    key: state.pageKey,
                    profileImages: [],
                  ),
                );
              },
              routes: [
                GoRoute(
                  name: "checkin",
                  path: "checkinpage",
                  pageBuilder: (context, state) {
                    final allonsite = state.extra as Map<String, dynamic>;
                    return CustomTransitionPage(
                      child: CheckInPage(onsite: allonsite['allonsites']),
                    );
                  },
                ),
              ]),
          GoRoute(
            path: "/attendance",
            name: "attendance",
            pageBuilder: (context, state) {
              return CustomTransitionPage(
                child: AttendancePage(
                  key: state.pageKey,
                ),
              );
            },
            routes: [
              GoRoute(
                name: "leavedetail",
                path: "leavedetail",
                pageBuilder: (context, state) {
                  final leave = state.extra as Map<String, dynamic>;
                  return CustomTransitionPage(
                    child: LeaveDetailpage(leavedetail: leave['leaves']),
                  );
                },
              ),
              GoRoute(
                name: "attendancelist",
                path: "attendancelist",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(child: AttendanceListPage());
                },
              ),
              GoRoute(
                name: "attendancelistdetail",
                path: "attendancelistdetail",
                pageBuilder: (context, state) {
                  final attendancedetail = state.extra as Map<String, dynamic>;
                  return CustomTransitionPage(
                    child: AttendanceListDetailpage(
                        leavedetail: attendancedetail['attendancelistdetail']),
                  );
                },
              ),
              GoRoute(
                name: "holidays",
                path: "holidays",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(child: HolidaysPage());
                },
              ),
              GoRoute(
                name: "applyleave",
                path: "applyleave",
                pageBuilder: (context, state) {
                  final productid = state.extra as int? ?? 0;
                  return CustomTransitionPage(
                      child: ApplyLeave(
                    productid: productid,
                  ));
                },
              ),
              GoRoute(
                name: "attendanceapproval",
                path: "attendanceapproval",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                      child: AttendanceApproval(leaveType: "", date: ""));
                },
              ),
              GoRoute(
                name: "attendancedetail",
                path: "attendancedetail",
                pageBuilder: (context, state) {
                  final date = state.extra as Map<String, dynamic>;
                  final checkin = state.extra as Map<String, dynamic>;
                  final checkout = state.extra as Map<String, dynamic>;
                  final workinghrs = state.extra as Map<String, dynamic>;
                  final latein = state.extra as Map<String, dynamic>;
                  final earlyout = state.extra as Map<String, dynamic>;
                  return CustomTransitionPage(
                    child: AttendanceDetailPage(
                      date: date['date'],
                      checkIn: checkin['checkin'],
                      checkOut: checkout['checkout'],
                      workingHours: workinghrs['wrknghrs'],
                      latein: latein['LateIn'],
                      earlyout: earlyout['earlyout'],
                    ),
                  );
                },
              ),
              GoRoute(
                path: "appliedleavepage",
                name: "appliedleave",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(child: AppliedLeavesPage());
                },
              ),
              GoRoute(
                path: "leavebalancepage",
                name: "leavebalance",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(child: LeaveBalancePage());
                },
              )
            ],
          )
        ])
  ]);
}

// class AppRouter {
//   AppRouter._();
//   static String initR = "/";
//   static final _rootNavigatorKey = GlobalKey<NavigatorState>();
//   static final _rootNavigatorHome =
//       GlobalKey<NavigatorState>(debugLabel: "shellHome");
//   static final _rootNavigatorleadlist =
//       GlobalKey<NavigatorState>(debugLabel: "shellAlllead");
//   static final _rootNavigatorsupportlist =
//       GlobalKey<NavigatorState>(debugLabel: "shellAllsupport");

//   static final _rootNavigatoronsitelist =
//       GlobalKey<NavigatorState>(debugLabel: "shellAllonsite");
//   static final _rootNavigatorattendance =
//       GlobalKey<NavigatorState>(debugLabel: "shellAttendance");

//   static final GoRouter router = GoRouter(
//       initialLocation: initR,
//       navigatorKey: _rootNavigatorKey,
//       routes: <RouteBase>[
//         StatefulShellRoute.indexedStack(
//             builder: (context, state, navigationShell) {
//               return CustomBottomBar(navigationShell: navigationShell);
//             },
//             branches: <StatefulShellBranch>[
//               StatefulShellBranch(navigatorKey: _rootNavigatorHome, routes: [
//                 //
//                 GoRoute(
//                     name: "home",
//                     path: "/homepage",
//                     builder: (context, state) {
//                       final token = state.uri.queryParameters['token'] ?? '';
//                       return Homescreen(
//                         token: token,
//                         key: state.pageKey,
//                       );
//                     },
//                     routes: [
//                       GoRoute(
//                         name: "products",
//                         path: "productspage",
//                         pageBuilder: (context, state) {
//                           final productTypeId =
//                               state.extra as Map<String, dynamic>;
//                           final productTypeName =
//                               state.extra as Map<String, dynamic>;
//                           return CustomTransitionPage(
//                             child: ProductsPage(
//                                 productTypeId: productTypeId['id'] ?? "",
//                                 productTypeName: productTypeName['name'] ?? ""),
//                           );
//                         },
//                       ),
//                       GoRoute(
//                         name: "createEnquiry",
//                         path: "createEnquiry",
//                         pageBuilder: (context, state) {
//                           final productTypeName =
//                               state.extra as Map<String, dynamic>;
//                           final productName =
//                               state.extra as Map<String, dynamic>;
//                           final productTypeid =
//                               state.extra as Map<String, dynamic>;
//                           final productid = state.extra as Map<String, dynamic>;
//                           return CustomTransitionPage(
//                             child: CreateEnquiry(
//                                 productTypeName: productTypeName['typename'],
//                                 productName: productName['name'],
//                                 productTypeid: productTypeid['typeid'],
//                                 productid: productid['id']),
//                           );
//                         },
//                       ),
//                       GoRoute(
//                         name: "createLead",
//                         path: "createLeads",
//                         pageBuilder: (context, state) {
//                           return CustomTransitionPage(child: CreateLead());
//                         },
//                       ),
//                       GoRoute(
//                         name: "createsupport",
//                         path: "createsupport",
//                         pageBuilder: (context, state) {
//                           return CustomTransitionPage(child: CreateSupport());
//                         },
//                       ),
//                       GoRoute(
//                         path: "productypes",
//                         name: "productypes",
//                         pageBuilder:
//                             (BuildContext context, GoRouterState state) {
//                           return CustomTransitionPage(
//                               child: ProductTypesPage());
//                         },
//                       ),
//                       GoRoute(
//                         path: "productgallery",
//                         name: "productgallery",
//                         pageBuilder:
//                             (BuildContext context, GoRouterState state) {
//                           return CustomTransitionPage(
//                               child: ProductGalleryList());
//                         },
//                       ),
//                       GoRoute(
//                         name: "productgallerytype",
//                         path: "productgallerytypePage",
//                         pageBuilder: (context, state) {
//                           final extra = state.extra as Map<String, dynamic>;
//                           final productid = state.extra as Map<String, dynamic>;
//                           final ProductTypeListData productTypeListData =
//                               extra['productGalleryTypeListData'];

//                           return CustomTransitionPage(
//                             child: ProductGalleryType(
//                                 productid: productid['productid'],
//                                 productTypeListData: productTypeListData),
//                           );
//                         },
//                       ),
//                       GoRoute(
//                           name: "productgallerydetail",
//                           path: "productgallerydetailPage",
//                           pageBuilder: (context, state) {
//                             final productid =
//                                 state.extra as Map<String, dynamic>;
//                             return CustomTransitionPage(
//                               child: ProductGalleryDetail(
//                                   productid: productid['productid']),
//                             );
//                           }),
//                       GoRoute(
//                         name: "myscoredetail",
//                         path: "myscoredetailPage",
//                         pageBuilder: (context, state) {
//                           return CustomTransitionPage(
//                               child: MyScoreDetailPage());
//                         },
//                       )
//                     ]),
//               ]),
//               StatefulShellBranch(
//                   navigatorKey: _rootNavigatorleadlist,
//                   routes: [
//                     GoRoute(
//                         path: "/fetchleadenq",
//                         name: "fetchleadenq",
//                         builder: (context, state) {
//                           return FetchEnquiryLead(
//                             key: state.pageKey,
//                           );
//                         },
//                         routes: [
//                           GoRoute(
//                             name: "EnquiryDetail",
//                             path: "EnquiryDetailpage",
//                             pageBuilder: (context, state) {
//                               final lead = state.extra as Map<String, dynamic>;
//                               return CustomTransitionPage(
//                                   child: EnquiryDetailPage(
//                                 Enquiry: lead['leads'],
//                                 edit: lead['edit'],
//                                 id: lead['id'],
//                               ));
//                             },
//                           ),
//                         ]),
//                   ]),
//               StatefulShellBranch(
//                   navigatorKey: _rootNavigatorsupportlist,
//                   routes: [
//                     GoRoute(
//                         path: "/fetchsupport",
//                         name: "fetchsupport",
//                         builder: (context, state) {
//                           return Fetchsupport(
//                             key: state.pageKey,
//                           );
//                         },
//                         routes: [
//                           GoRoute(
//                             name: "supportdetail",
//                             path: "supportdetailpage",
//                             pageBuilder: (context, state) {
//                               final supports =
//                                   state.extra as Map<String, dynamic>;
//                               return CustomTransitionPage(
//                                 child: SupportDetailPage(
//                                     support: supports['supports']),
//                               );
//                             },
//                           ),
//                         ]),
//                   ]),
//               StatefulShellBranch(
//                   navigatorKey: _rootNavigatoronsitelist,
//                   routes: [
//                     GoRoute(
//                         path: "/fetchonsite",
//                         name: "fetchonsite",
//                         pageBuilder: (context, state) {
//                           return CustomTransitionPage(
//                             child: FetchAllOnsite(
//                               key: state.pageKey,
//                               profileImages: [],
//                             ),
//                           );
//                         },
//                         routes: [
//                           GoRoute(
//                             name: "checkin",
//                             path: "checkinpage",
//                             pageBuilder: (context, state) {
//                               final allonsite =
//                                   state.extra as Map<String, dynamic>;
//                               return CustomTransitionPage(
//                                 child: CheckInPage(
//                                     onsite: allonsite['allonsites']),
//                               );
//                             },
//                           ),
//                         ]),
//                   ]),
//               StatefulShellBranch(
//                   navigatorKey: _rootNavigatorattendance,
//                   routes: [
//                     GoRoute(
//                       path: "/attendance",
//                       name: "attendance",
//                       pageBuilder: (context, state) {
//                         return CustomTransitionPage(
//                           child: AttendancePage(
//                             key: state.pageKey,
//                           ),
//                         );
//                       },
//                       routes: [
//                         GoRoute(
//                           name: "leavedetail",
//                           path: "leavedetail",
//                           pageBuilder: (context, state) {
//                             final leave = state.extra as Map<String, dynamic>;
//                             return CustomTransitionPage(
//                               child:
//                                   LeaveDetailpage(leavedetail: leave['leaves']),
//                             );
//                           },
//                         ),
//                         GoRoute(
//                           name: "attendancelist",
//                           path: "attendancelist",
//                           pageBuilder: (context, state) {
//                             return CustomTransitionPage(
//                                 child: AttendanceListPage());
//                           },
//                         ),
//                         GoRoute(
//                           name: "attendancelistdetail",
//                           path: "attendancelistdetail",
//                           pageBuilder: (context, state) {
//                             final attendancedetail =
//                                 state.extra as Map<String, dynamic>;
//                             return CustomTransitionPage(
//                               child: AttendanceListDetailpage(
//                                   leavedetail:
//                                       attendancedetail['attendancelistdetail']),
//                             );
//                           },
//                         ),
//                         GoRoute(
//                           name: "holidays",
//                           path: "holidays",
//                           pageBuilder: (context, state) {
//                             return CustomTransitionPage(child: HolidaysPage());
//                           },
//                         ),
//                         GoRoute(
//                           name: "applyleave",
//                           path: "applyleave",
//                           pageBuilder: (context, state) {
//                             final productid = state.extra as int? ?? 0;
//                             return CustomTransitionPage(
//                                 child: ApplyLeave(
//                               productid: productid,
//                             ));
//                           },
//                         ),
//                         GoRoute(
//                           name: "attendanceapproval",
//                           path: "attendanceapproval",
//                           pageBuilder: (context, state) {
//                             return CustomTransitionPage(
//                                 child: AttendanceApproval(
//                                     leaveType: "", date: ""));
//                           },
//                         ),
//                         GoRoute(
//                           name: "attendancedetail",
//                           path: "attendancedetail",
//                           pageBuilder: (context, state) {
//                             final date = state.extra as Map<String, dynamic>;
//                             final checkin = state.extra as Map<String, dynamic>;
//                             final checkout =
//                                 state.extra as Map<String, dynamic>;
//                             final workinghrs =
//                                 state.extra as Map<String, dynamic>;
//                             final latein = state.extra as Map<String, dynamic>;
//                             final earlyout =
//                                 state.extra as Map<String, dynamic>;
//                             return CustomTransitionPage(
//                               child: AttendanceDetailPage(
//                                 date: date['date'],
//                                 checkIn: checkin['checkin'],
//                                 checkOut: checkout['checkout'],
//                                 workingHours: workinghrs['wrknghrs'],
//                                 latein: latein['LateIn'],
//                                 earlyout: earlyout['earlyout'],
//                               ),
//                             );
//                           },
//                         ),
//                         GoRoute(
//                           path: "appliedleavepage",
//                           name: "appliedleave",
//                           pageBuilder: (context, state) {
//                             return CustomTransitionPage(
//                                 child: AppliedLeavesPage());
//                           },
//                         ),
//                         GoRoute(
//                           path: "leavebalancepage",
//                           name: "leavebalance",
//                           pageBuilder: (context, state) {
//                             return CustomTransitionPage(
//                                 child: LeaveBalancePage());
//                           },
//                         )
//                       ],
//                     )
//                   ]),
//             ]),
//         //
//         GoRoute(
//           path: "/",
//           name: "splashscreen",
//           builder: (context, state) {
//             return Splashscreen();
//           },
//         ),
//         //
//         GoRoute(
//           path: "/login",
//           name: "login",
//           builder: (context, state) {
//             return LoginPage();
//           },
//         ),
//         //
//         GoRoute(
//           path: "/addpin",
//           name: "addpin",
//           builder: (context, state) {
//             return AddPinPage();
//           },
//         ),
//         //
//         GoRoute(
//             name: "changepin",
//             path: "/ChangePinPage",
//             builder: (context, state) {
//               return ChangePinPage();
//             }),
//         //
//         GoRoute(
//           path: "/resetpwd",
//           name: "resetpwd",
//           builder: (context, state) {
//             return ResetPassword();
//           },
//         )
//       ]);
// }

class CustomTransitionPage<T> extends Page<T> {
  final Widget child;

  CustomTransitionPage({
    required this.child,
    LocalKey? key,
    RouteSettings? settings,
  }) : super(key: key, name: settings?.name);

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    );
  }
}
