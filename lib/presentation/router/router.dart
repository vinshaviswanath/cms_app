import 'package:cms/presentation/views/create_Lead_screen/create_lead.dart';
import 'package:cms/presentation/views/fetch_lead_screen/fetch_lead.dart';
import 'package:cms/presentation/views/fetch_support_screen/fetch_support.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendnace.dart';
import 'package:cms/presentation/views/home_screen/bottom_navigation.dart';
import 'package:cms/presentation/views/home_screen/home_screen.dart';
import 'package:cms/presentation/views/loginscreen/login_screen.dart';
import 'package:cms/presentation/views/product_type_screen/product_type.dart';
import 'package:cms/presentation/views/splashscreen/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../views/fetch_allonsite.dart/fetch_allonsite.dart';

class AppRouter {
  static final GoRouter router = GoRouter(routes: <GoRoute>[
    GoRoute(
      path: "/",
      name: "splashscreen",
      builder: (BuildContext context, GoRouterState state) {
        return Splashscreen();
      },
    ),
    GoRoute(
      path: "/login",
      name: "login",
      builder: (BuildContext context, GoRouterState state) {
        return LoginPage();
      },
    ),
    GoRoute(
      path: "/home",
      name: "home",
      builder: (BuildContext context, GoRouterState state) {
        return Homescreen();
      },
    ),
    GoRoute(
      path: "/createlead",
      name: "createlead",
      builder: (BuildContext context, GoRouterState state) {
        final defaultProductTypeId = 1;
        return CreateLead(
          productTypeId: defaultProductTypeId,
          productTypeName: '',
          productName: '',
        );
      },
    ),
    GoRoute(
      path: "/fetchlead",
      name: "fetchlead",
      builder: (BuildContext context, GoRouterState state) {
        return FetchLead();
      },
    ),
    GoRoute(
      path: "/fetchsupport",
      name: "fetchsupport",
      builder: (BuildContext context, GoRouterState state) {
        return Fetchsupport();
      },
    ),
    GoRoute(
      path: "/productypes",
      name: "productypes",
      builder: (BuildContext context, GoRouterState state) {
        return ProductTypesPage();
      },
    ),
    GoRoute(
      path: "/bottombar",
      name: "bottombar",
      builder: (BuildContext context, GoRouterState state) {
        return CustomBottomBar();
      },
    ),
    GoRoute(
      path: "/fetchonsite",
      name: "fetchonsite",
      builder: (BuildContext context, GoRouterState state) {
        return FetchAllOnsite();
      },
    ),
    GoRoute(
      path: "/attendance",
      name: "attendance",
      builder: (BuildContext context, GoRouterState state) {
        return AttendancePage();
      },
    ),
  ]);
}
