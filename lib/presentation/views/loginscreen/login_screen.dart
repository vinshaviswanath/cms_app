import 'package:cms/data/data_sources/response.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/views/loginscreen/login_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logic/mpin_authset_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool visibility = false;
  final LocalAuthentication _localAuthentication = LocalAuthentication();
  bool isAuthComplete = false;
  bool isPinSet = false;
  final pinController = TextEditingController();
  String? storedPin;
  bool pinError = false;
  String? pinErrorMessage = "";
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadStoredPin();
      _loadAuth();
    });
  }

  void _loadStoredPin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      storedPin = prefs.getString('pin');
      isPinSet = prefs.getString('pin') != null;
    });
  }

  void _loadAuth() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isAuthComplete = prefs.getBool('isAuthenticated') ?? false;
    });
  }

  void _checkPinInFeild(String value) async {
    SharedPreferences prefs2 = await SharedPreferences.getInstance();
    final token2 = prefs2.getString("token2");
    print("old token token2......${token2}");

    final loginprovider = Provider.of<LoginProvider>(context, listen: false);
    final check = await loginprovider.loginWithPin();

    if (pinController.text == storedPin) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            duration: Duration(seconds: 2),
            elevation: 3,
            width: MediaQuery.of(context).size.width * 0.6,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.white,
            content: Row(
              children: [
                Text(
                  "${loginprovider.serverMessage}!",
                  style: GoogleFonts.raleway(
                      fontSize: 13, color: Color(0xFF3B3434)),
                ),
              ],
            )),
      );

      if (check!) {
        context.goNamed("home");
      } else {
        _showErrorDialog(loginprovider.serverMessage ?? "");
      }
    } else {
      setState(() {
        pinError = true;
        pinErrorMessage = "Invalid MPIN. Try again!";
      });

      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          pinError = false;
          pinErrorMessage = "";
        });
      });
    }
  }

  Future<bool> _checkAuthentication() async {
    try {
      bool authenticate = await _localAuthentication.authenticate(
        options: const AuthenticationOptions(
          biometricOnly: true,
          useErrorDialogs: true,
          stickyAuth: true,
        ),
        localizedReason: 'Verify it\'s you',
      );

      if (authenticate) {
        final loginprovider =
            Provider.of<LoginProvider>(context, listen: false);

        final check = await loginprovider.loginWithBio();
        if (check!) {
          context.goNamed("home");
        }
      }
      return authenticate;
    } on NoInternetException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
      return false;
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("An unexpected error occurred")),
      );
      return false;
    }
  }

  double _calculateContainerHeight(BuildContext context) {
    final provider = Provider.of<MpinAuthSetProvider>(context, listen: false);
    double normalHeight = MediaQuery.of(context).size.height * 0.65;
    double pinBioSetHeight = MediaQuery.of(context).size.height * 0.45;
    if (provider.showUsernamePassword) {
      return normalHeight;
    } else if (isPinSet && isAuthComplete) {
      return normalHeight; // 0.48
    } else if (isPinSet || isAuthComplete) {
      return pinBioSetHeight; // 0.30
    } else {
      return normalHeight;
    }
  }

  double _calculateSizedboxHeight(BuildContext context) {
    final provider = Provider.of<MpinAuthSetProvider>(context, listen: false);
    double normalHeight = MediaQuery.of(context).size.height * 0.040;
    double pinBioSetHeight = MediaQuery.of(context).size.height * 0.200;
    if (provider.showUsernamePassword) {
      return normalHeight;
    } else if (isPinSet && isAuthComplete) {
      return normalHeight; // 0.48
    } else if (isPinSet || isAuthComplete) {
      return pinBioSetHeight;
    } else {
      return normalHeight;
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MpinAuthSetProvider>(context, listen: true);
    return Scaffold(
        backgroundColor: Color(0xFFF2F5FC),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 70),
                  child: Text("Login",
                      style: GoogleFonts.raleway(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3D3E8A))),
                ),
              ),
              Column(
                children: [
                  SizedBox(
                    height: 140,
                  ),
                  Center(
                    child: Container(
                      width: 180,
                      height: 140,
                      child: Image.asset(
                        "assets/images/Manvish Logo-HQ .png",
                      ),
                    ),
                  ),
                  SizedBox(height: _calculateSizedboxHeight(context)),
                  Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(28),
                            topRight: Radius.circular(28)),
                      ),
                      height: _calculateContainerHeight(context),
                      child: Padding(
                          padding: const EdgeInsets.all(30),
                          child: provider.showUsernamePassword
                              ? LoginFields()
                              : isPinSet || isAuthComplete
                                  ? SingleChildScrollView(
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            SizedBox(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.045),
                                            if (isPinSet)
                                              Column(
                                                children: [
                                                  isPinSet && isAuthComplete
                                                      ? Text(
                                                          "Enter MPIN",
                                                          style: GoogleFonts
                                                              .raleway(
                                                                  fontSize: 16,
                                                                  color: Color(
                                                                      0XFFF3D3E8A)),
                                                        )
                                                      : Text("Login with MPIN",
                                                          style: GoogleFonts
                                                              .raleway(
                                                                  fontSize: 16,
                                                                  color: Color(
                                                                      0XFFF3D3E8A))),
                                                  isAuthComplete && isPinSet
                                                      ? SizedBox(
                                                          height: 10,
                                                        )
                                                      : SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.030),
                                                  Container(
                                                    width: 330,
                                                    child: PinCodeTextField(
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ],
                                                      appContext: context,
                                                      animationType:
                                                          AnimationType.slide,
                                                      showCursor: false,
                                                      pinTheme: PinTheme(
                                                          shape:
                                                              PinCodeFieldShape
                                                                  .box,
                                                          fieldWidth: 70,
                                                          fieldHeight: 40,
                                                          selectedColor: Color(
                                                              0XFFF3D3E8A),
                                                          inactiveColor:
                                                              Color(0xFF707070),
                                                          activeColor: pinError
                                                              ? Colors.red
                                                              : Color(
                                                                  0xfff3D3E8A)),
                                                      keyboardType:
                                                          TextInputType.number,
                                                      textStyle:
                                                          GoogleFonts.raleway(
                                                        color: pinError
                                                            ? Colors.red
                                                            : Color(
                                                                0xfff3D3E8A),
                                                        fontSize: 22,
                                                      ),
                                                      length: 4,
                                                      onCompleted: (value) {
                                                        pinController.text =
                                                            value;
                                                        _checkPinInFeild(value);
                                                      },
                                                    ),
                                                  ),
                                                  SizedBox(height: 5),
                                                  if (pinError)
                                                    Text(
                                                      "$pinErrorMessage",
                                                      style:
                                                          GoogleFonts.raleway(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  Colors.red),
                                                    )
                                                ],
                                              ),
                                            if (isPinSet)
                                              GestureDetector(
                                                  onTap: () async {
                                                    provider
                                                        .viewUsernameandPassword();
                                                    SharedPreferences prefs =
                                                        await SharedPreferences
                                                            .getInstance();
                                                    await prefs.remove("pin");
                                                  },
                                                  child: Center(
                                                    child: Text(
                                                      "Forgot pin?",
                                                      style:
                                                          GoogleFonts.raleway(
                                                              fontSize: 12,
                                                              color: Color(
                                                                  0XFFF3D3E8A)),
                                                    ),
                                                  )),
                                            SizedBox(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.020),
                                            if (isPinSet && isAuthComplete)
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Container(
                                                      height: 1,
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width *
                                                              0.38,
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSecondaryContainer),
                                                  Text("Or",
                                                      style:
                                                          GoogleFonts.raleway(
                                                        color: Theme.of(context)
                                                            .colorScheme
                                                            .onPrimaryContainer,
                                                        fontSize: 14,
                                                      )),
                                                  Container(
                                                    height: 1,
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.38,
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onSecondaryContainer,
                                                  ),
                                                ],
                                              ),
                                            isAuthComplete && isPinSet
                                                ? SizedBox(
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.030)
                                                : SizedBox(),
                                            if (isAuthComplete)
                                              Column(children: [
                                                isAuthComplete && isPinSet
                                                    ? SizedBox()
                                                    : Text(
                                                        "Login with Touch ID",
                                                        style:
                                                            GoogleFonts.raleway(
                                                                fontSize: 16,
                                                                color: Color(
                                                                    0xfff3D3E8A)),
                                                      ),
                                                isAuthComplete && isPinSet
                                                    ? SizedBox()
                                                    : SizedBox(
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                      ),
                                                InkWell(
                                                  onTap: () {
                                                    _checkAuthentication();
                                                  },
                                                  child: Container(
                                                    height: 90,
                                                    width: 85,
                                                    child: Image.asset(
                                                        "assets/images/Fingerprint.png"),
                                                  ),
                                                ),
                                                isAuthComplete && isPinSet
                                                    ? SizedBox(height: 40)
                                                    : SizedBox(),
                                                isAuthComplete && isPinSet
                                                    ? RichText(
                                                        textAlign:
                                                            TextAlign.center,
                                                        text: TextSpan(
                                                            style: GoogleFonts.raleway(
                                                                fontSize: 12,
                                                                color: Theme.of(
                                                                        context)
                                                                    .colorScheme
                                                                    .onPrimaryContainer),
                                                            children: [
                                                              TextSpan(
                                                                  text:
                                                                      "Use your Touch ID for faster,easier\n"),
                                                              TextSpan(
                                                                  text:
                                                                      "access to your account")
                                                            ]))
                                                    : SizedBox()
                                              ])
                                          ]),
                                    )
                                  : LoginFields())),
                ],
              ),
            ],
          ),
        ));
  }
}
