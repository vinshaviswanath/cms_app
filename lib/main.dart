import 'package:cms/core/injection_container.dart';
import 'package:cms/firebase_options.dart';
import 'package:cms/l10n/generated/app_localizations.dart';
import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/logic/apply_leave_provider.dart';
import 'package:cms/presentation/logic/attendance_approval_provider.dart';
import 'package:cms/presentation/logic/attendance_list_propvider.dart';
import 'package:cms/presentation/logic/create_enquiry_provider.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_Enquiry_provider.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_pendingonsite_provider.dart';
import 'package:cms/presentation/logic/flile_upload_provider.dart';
import 'package:cms/presentation/logic/get_attendance_provider.dart';
import 'package:cms/presentation/logic/holidayslist_provider.dart';
import 'package:cms/presentation/logic/leave_balance_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/mpin_authset_provider.dart';
import 'package:cms/presentation/logic/onsite_provider.dart';
import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:cms/presentation/logic/product_provider.dart';
import 'package:cms/presentation/logic/reset_password_provider.dart';
import 'package:cms/presentation/logic/score_provider.dart';
import 'package:cms/presentation/logic/supportproduct_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:cms/presentation/router/router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'core/injection_container.dart' as injection;
import 'presentation/logic/fetch_support_provider.dart';

void main() async {
  injection.prepareSL();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
      overlays: SystemUiOverlay.values);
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
        ChangeNotifierProvider(create: (context) => sl<FetchEnquiryProvider>()),
        ChangeNotifierProvider(
          create: (context) => sl<CreateSupportProvider>(),
        ),
        ChangeNotifierProvider(create: (context) => sl<TokenRefreshProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<CreateEnquiryProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FetchSupportProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<FetchaAllOnsiteProvider>()),
        ChangeNotifierProvider(create: (context) => sl<LeaveBalanceProvider>()),
        ChangeNotifierProvider(create: (context) => sl<ApplyLeaveProvider>()),
        ChangeNotifierProvider(create: (context) => sl<AppliedLeaveProvider>()),
        ChangeNotifierProvider(create: (context) => sl<HolidaysListProvider>()),
        ChangeNotifierProvider(create: (context) => sl<ProductProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<ProductGalleryProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<GetAttendanceProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<SupportProductProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<AttendanceApprovalProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<AttendanceListProvider>()),
        ChangeNotifierProvider(create: (context) => sl<OnsiteProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<FetchPendingOnsiteProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FileUploadProvider>()),
        ChangeNotifierProvider(create: (context) => MpinAuthSetProvider()),
        ChangeNotifierProvider(create: (contex) => sl<ScoreProvider>()),
        ChangeNotifierProvider(create: (context) => sl<FetchLeadProvider>()),
        ChangeNotifierProvider(create: (context) => sl<CreateLeadProvider>()),
        ChangeNotifierProvider(
            create: (context) => sl<ResetPasswordProvider>()),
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
                      fontSize: 18))),
          appBarTheme: AppBarTheme(
            backgroundColor: Color(0xFFF2F5FC),
            titleTextStyle: GoogleFonts.raleway(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3D3E8A),
            ),
          ),
          scaffoldBackgroundColor: Color(0xFFF2F5FC),
          iconTheme: IconThemeData(
            size: 12,
            color: Colors.white,
          ),
          iconButtonTheme: IconButtonThemeData(
            style: ButtonStyle(
              iconColor: WidgetStatePropertyAll(
                Color(0XFFFF707070),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            hintStyle: GoogleFonts.raleway(
              color: Color(0xFFFA9B5C9),
              fontSize: 16,
            ),
          ),
          textTheme: TextTheme(
            bodySmall: GoogleFonts.raleway(
              color: Color(0xFFF98A6BE),
              fontSize: 11,
            ),
            bodyMedium: GoogleFonts.raleway(
                color: Color(0xFFF2F52A2),
                fontSize: 14,
                fontWeight: FontWeight.bold),
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Color(0xFFF00AFEF),
            unselectedItemColor: Colors.grey,
            selectedIconTheme: IconThemeData(
              size: 21,
              color: Color(0xFFF00AFEF),
            ),
            unselectedIconTheme: IconThemeData(
              size: 21,
              color: Colors.grey,
            ),
            selectedLabelStyle: TextStyle(
              fontSize: 11,
              color: Color(0xFFF00AFEF),
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
