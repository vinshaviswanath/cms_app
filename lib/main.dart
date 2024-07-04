import 'package:cms/core/injection_container.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_onsite_provider.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:cms/presentation/views/create_Lead_screen/create_lead.dart';
import 'package:cms/presentation/views/fetch_onsite.dart/fetch_onsite.dart';
import 'package:cms/presentation/views/home_screen/bottom_navigation.dart';
import 'package:cms/presentation/views/home_screen/home_screen.dart';
import 'package:cms/presentation/views/loginscreen/login_screen.dart';
import 'package:cms/presentation/views/product_type_screen/product_type.dart';
import 'package:cms/presentation/views/splashscreen/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/injection_container.dart' as injection;
import 'presentation/views/fetch_lead_screen/fetch_lead.dart';
import 'presentation/views/fetch_support_screen/fetch_support.dart';

void main() {
  injection.prepareSL();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => sl<LoginProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FetchLeadProvider>()),
        ChangeNotifierProvider(
          create: (context) => sl<CreateSupportProvider>(),
        ),
        ChangeNotifierProvider(create: (context) => sl<TokenRefreshProvider>()),
        ChangeNotifierProvider(create: (context) => sl<CreateLeadProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FetchSupportProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FetchOnsiteProvider>()),
      ],
      child: MaterialApp.router(
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }

  final GoRouter _router = GoRouter(routes: <GoRoute>[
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
        return CreateLead();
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
        return FetchOnsite();
      },
    ),
  ]);
}
