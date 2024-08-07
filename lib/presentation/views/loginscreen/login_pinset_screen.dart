import 'package:flutter/material.dart';
import 'package:flutter_pin_code_fields/flutter_pin_code_fields.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PinSettingPage extends StatefulWidget {
  @override
  _PinSettingPageState createState() => _PinSettingPageState();
}

class _PinSettingPageState extends State<PinSettingPage> {
  final _enterpinController = TextEditingController();
  final _confirmpinController = TextEditingController();

  void _setPin() async {
    if (_enterpinController.text.length != 4 ||
        _confirmpinController.text.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a 4-digit PIN')),
      );
      return;
    }

    if (_enterpinController.text == _confirmpinController.text) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('pin', _confirmpinController.text);
      //await prefs.setBool('isMpinSet', true);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PIN set successfully')),
      );
      return;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PINs do not match')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFF2F5FC),
        body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 70),
                child: Text(
                  "Enter 4-Digit Login PIN",
                  style: GoogleFonts.raleway(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D3E8A),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Container(
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onPrimary,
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
                          color: Color(0xFF3D3E8A),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Container(
                      width: 340,
                      child: PinCodeFields(
                        animation: Animations.slideInDown,
                        padding: EdgeInsets.only(bottom: 15),
                        controller: _enterpinController,
                        keyboardType: TextInputType.number,
                        textStyle: GoogleFonts.raleway(
                          color: Color(0xFF3D3E8A),
                          fontSize: 22,
                        ),
                        length: 4,
                        onComplete: (value) {},
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                    Padding(
                      padding: const EdgeInsets.only(right: 244),
                      child: Text(
                        "Confirm Pin",
                        style: GoogleFonts.raleway(
                          color: Color(0xFF3D3E8A),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Container(
                      width: 340,
                      child: PinCodeFields(
                          animation: Animations.slideInDown,
                          padding: EdgeInsets.only(bottom: 15),
                          controller: _confirmpinController,
                          keyboardType: TextInputType.number,
                          textStyle: GoogleFonts.raleway(
                            color: Color(0xFF3D3E8A),
                            fontSize: 22,
                          ),
                          length: 4,
                          onComplete: (value) {}),
                    ),
                    SizedBox(height: 40),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          minimumSize: Size(344, 55)),
                      onPressed: _setPin,
                      child: Text(
                        'Save',
                        style: GoogleFonts.raleway(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimary),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(height: 30),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        "Please ensure your MPIN to be as per below policies",
                        style: GoogleFonts.raleway(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF3D3E8A),
                        ),
                      ),
                    ),
                  ])),
            ],
          ),
        ));
  }
}
