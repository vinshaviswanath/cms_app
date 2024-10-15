import 'package:cms/presentation/logic/mpin_authset_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddPinPage extends StatefulWidget {
  @override
  _AddPinPageState createState() => _AddPinPageState();
}

class _AddPinPageState extends State<AddPinPage> {
  final _enterpinController = TextEditingController();
  final _confirmpinController = TextEditingController();

  void _setPin() async {
    if (_enterpinController.text.length != 4 ||
        _confirmpinController.text.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            width: MediaQuery.of(context).size.width * 0.8,
            duration: Duration(seconds: 2),
            elevation: 3,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            backgroundColor:
                Theme.of(context).colorScheme.onSecondary.withOpacity(0.7),
            behavior: SnackBarBehavior.floating,
            content: Text('Please enter 4-digit PIN')),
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
              'PIN Set Successfully....!',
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
              style:
                  GoogleFonts.raleway(fontSize: 13, color: Color(0xfff3D3E8A)),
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
            "Enter 4-Digit Login PIN",
            style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xfff2F52A2)),
          ),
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
          centerTitle: true,
        ),
        backgroundColor: Color(0xffffF2F5FC),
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
                  child: Column(children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                    Padding(
                      padding: const EdgeInsets.only(right: 262),
                      child: Text(
                        "Enter PIN",
                        style: GoogleFonts.raleway(
                          color: Color(0xfff3D3E8A),
                          fontSize: 16,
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
                        controller: _enterpinController,
                        keyboardType: TextInputType.number,
                        cursorColor: Color(0xFF707070),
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
                        //   onComplete: (value) {},
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                    Padding(
                      padding: const EdgeInsets.only(right: 244),
                      child: Text(
                        "Confirm Pin",
                        style: GoogleFonts.raleway(
                          color: Color(0xfff3D3E8A),
                          fontSize: 16,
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
                        controller: _confirmpinController,
                        keyboardType: TextInputType.number,
                        textStyle: GoogleFonts.raleway(
                          color: Color(0xfff3D3E8A),
                          fontSize: 22,
                        ),
                        length: 4,
                        cursorColor: Color(0xFF707070),
                        pinTheme: PinTheme(
                            fieldWidth: 80,
                            inactiveColor: Color(0xFF707070),
                            selectedColor:
                                Theme.of(context).colorScheme.onSurface,
                            activeColor:
                                Theme.of(context).colorScheme.onSurface),
                        //onComplete: (value) {}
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
                      onPressed: () {
                        _setPin();
                        Provider.of<MpinAuthSetProvider>(context, listen: false)
                            .checkMpinStatus();
                      },
                      child: Text(
                        'Save',
                        style: GoogleFonts.raleway(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(height: 30),
                    ),
                    Text(
                      "Please ensure your MPIN to be as per below policies",
                      style: GoogleFonts.raleway(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xfff3D3E8A)),
                    ),
                  ])),
            ],
          ),
        ));
  }
}
