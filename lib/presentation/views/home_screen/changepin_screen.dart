import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePinPage extends StatefulWidget {
  const ChangePinPage({super.key});

  @override
  State<ChangePinPage> createState() => _ChangePinPageState();
}

class _ChangePinPageState extends State<ChangePinPage> {
  final _currentpinController = TextEditingController();
  final _enterpinController = TextEditingController();
  final _confirmpinController = TextEditingController();
  String? storedPin;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadStoredPin();
    });
  }

  // @override
  // void dispose() {
  //   _currentpinController.dispose();
  //   _enterpinController.dispose();
  //   _confirmpinController.dispose();
  //   super.dispose();
  // }

  void _loadStoredPin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      storedPin = prefs.getString('pin');
    });
  }

  void _changePin() async {
    if (_currentpinController.text != storedPin) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          width: MediaQuery.of(context).size.width * 0.8,
          backgroundColor: Color(0xfffF2F5FC),
          duration: Duration(seconds: 2),
          elevation: 3,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          behavior: SnackBarBehavior.floating,
          content: Text('Current pin is not matching',
              style: GoogleFonts.raleway(
                  fontSize: 13, color: Color.fromARGB(255, 184, 20, 9))),
        ),
      );
      return;
    }

    if (_enterpinController.text.length != 4 ||
        _confirmpinController.text.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            width: MediaQuery.of(context).size.width * 0.8,
            backgroundColor: Color(0xfffF2F5FC),
            duration: Duration(seconds: 2),
            elevation: 3,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Please enter 4-digit PIN',
              style: GoogleFonts.raleway(
                  fontSize: 13, color: Color.fromARGB(255, 184, 20, 9)),
            )),
      );
      return;
    }

    if (_enterpinController.text == _confirmpinController.text) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('pin', _confirmpinController.text);
      //await prefs.setBool('isMpinSet', true);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            duration: Duration(seconds: 2),
            elevation: 3,
            width: MediaQuery.of(context).size.width * 0.6,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Color(0xfffF2F5FC),
            content: Text(
              'PIN Change Successfully....!',
              style:
                  GoogleFonts.raleway(fontSize: 13, color: Color(0xfff3D3E8A)),
            )),
      );
      return;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            duration: Duration(seconds: 2),
            elevation: 3,
            width: MediaQuery.of(context).size.width * 0.6,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Color(0xfffF2F5FC),
            content: Text(
              'PIN is not matched....!',
              style: GoogleFonts.raleway(
                  fontSize: 13, color: Color.fromARGB(255, 184, 20, 9)),
            )),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          title: Text(
            "Change Login PIN",
            style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xfff3D3E8A)),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            style: Theme.of(context).iconButtonTheme.style?.copyWith(
                    iconColor: MaterialStatePropertyAll(
                  Color(0xFF3D3E8A),
                )),
            onPressed: () {
              context.pop();
            },
          ),
        ),
        backgroundColor: Color(0xfffF2F5FC),
        body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(28),
                          topRight: Radius.circular(28))),
                  height: MediaQuery.of(context).size.height * 0.875,
                  width: MediaQuery.of(context).size.width * double.infinity,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.08),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 30),
                            child: Text(
                              "Current Pin",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff3D3E8A),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 340,
                          child: PinCodeTextField(
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            appContext: context,
                            animationType: AnimationType.slide,
                            cursorColor: Color(0xFF707070),
                            controller: _currentpinController,
                            keyboardType: TextInputType.number,
                            textStyle: GoogleFonts.raleway(
                              color: Color(0xfff3D3E8A),
                              fontSize: 22,
                            ),
                            length: 4,
                            pinTheme: PinTheme(
                              fieldWidth: 80,
                              inactiveColor: Color(0xFF707070),
                              selectedColor:
                                  Theme.of(context).colorScheme.onSurface,
                              activeColor: Color(0xfff3D3E8A),
                            ),
                            // onComplete: (value) {},
                          ),
                        ),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.05),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 30),
                            child: Text(
                              "New PIN",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff3D3E8A),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 340,
                          child: PinCodeTextField(
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            appContext: context,
                            animationType: AnimationType.slide,
                            cursorColor: Color(0xFF707070),
                            controller: _enterpinController,
                            keyboardType: TextInputType.number,
                            textStyle: GoogleFonts.raleway(
                              color: Color(0xfff3D3E8A),
                              fontSize: 22,
                            ),
                            length: 4,
                            pinTheme: PinTheme(
                              fieldWidth: 80,
                              inactiveColor: Color(0xFF707070),
                              selectedColor:
                                  Theme.of(context).colorScheme.onSurface,
                              activeColor: Color(0xfff3D3E8A),
                            ),
                            // onComplete: (value) {},
                          ),
                        ),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.05),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 30),
                            child: Text(
                              "Confirm New Pin",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff3D3E8A),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 340,
                          child: PinCodeTextField(
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            appContext: context,
                            cursorColor: Color(0xFF707070),
                            animationType: AnimationType.slide,
                            controller: _confirmpinController,
                            keyboardType: TextInputType.number,
                            textStyle: GoogleFonts.raleway(
                              color: Color(0xfff3D3E8A),
                              fontSize: 22,
                            ),
                            length: 4,
                            //onComplete: (value) {}
                            pinTheme: PinTheme(
                                fieldWidth: 80,
                                inactiveColor: Color(0xFF707070),
                                selectedColor:
                                    Theme.of(context).colorScheme.onSurface,
                                activeColor: Color(0xfff3D3E8A)),
                          ),
                        ),
                        SizedBox(height: 40),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xfff00AFEF),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              minimumSize: Size(344, 55)),
                          onPressed: _changePin,
                          child: Text(
                            'Save',
                            style: GoogleFonts.raleway(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        // SizedBox(height: 30),
                        // Text(
                        //   "Please ensure your MPIN to be as per below policies",
                        //   style: GoogleFonts.raleway(
                        //       fontSize: 12,
                        //       fontWeight: FontWeight.w600,
                        //       color: Color(0xfff3D3E8A)),
                        // ),
                      ])),
            ],
          ),
        ));
  }
}
