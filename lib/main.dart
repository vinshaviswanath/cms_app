import 'package:cms/core/injection_container.dart';
import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_onsite_provider.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:cms/presentation/router/router.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
        ChangeNotifierProvider(create: (context) => sl<FetchOnsiteProvider>()),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale("en"),
        theme: ThemeData(
            snackBarTheme: SnackBarThemeData(
              backgroundColor: Color(0xFFFF2F5FC),
              contentTextStyle: GoogleFonts.raleway(color: Color(0xFFF3D3E8A)),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF00AFEF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    minimumSize: Size(344, 55),
                    textStyle: GoogleFonts.raleway(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 18)))),
      ),
    );
  }
}
