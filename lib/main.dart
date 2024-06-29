import 'package:cms/core/injection_container.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:cms/presentation/views/splashscreen/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/injection_container.dart' as injection;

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
      ],
      child:
          MaterialApp(debugShowCheckedModeBanner: false, home: Splashscreen()),
    );
  }
}
