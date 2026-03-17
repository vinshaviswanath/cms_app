import 'package:cms/data/data_sources/response.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/request/login_request.dart';
import '../../../utils/login_validations.dart';
import '../../logic/login_provider.dart';

class LoginFields extends StatefulWidget {
  const LoginFields({super.key});
  @override
  State<LoginFields> createState() => _LoginFieldsState();
}

class _LoginFieldsState extends State<LoginFields> {
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool visibility = false;
  void _showErrorDialog(String message, String imagepath) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.onPrimary,
          title: Image.asset(imagepath,
              height: MediaQuery.of(context).size.height * 0.160,
              width: MediaQuery.of(context).size.height * 0.260),
          content: Text(
            textAlign: TextAlign.center,
            message,
            style: GoogleFonts.raleway(
              fontSize: 14,
              color: Color(0xFF3D3E8A),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                'OK',
                style: GoogleFonts.raleway(
                  fontSize: 14,
                  color: Color(0xFF3D3E8A),
                ),
              ),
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
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
                //  key: const ValueKey('login_username_field'),
              controller: _usernameController,
              decoration: InputDecoration(
                fillColor: Color(0xFFF4F5F7),
                filled: true,
                suffixIcon: Icon(
                  Icons.person_outlined,
                  color: Color(0xFFF98A6BE),
                ),
                hintText: "Username",
                hintStyle: GoogleFonts.raleway(
                    fontSize: 14, color: Color(0xFFF98A6BE)),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(17)),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: BorderSide(
                    color: Colors.red,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: BorderSide(
                    color: Colors.red,
                  ),
                ),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                errorStyle: TextStyle(height: 0.2),
              ),
              validator: (value) =>
                  LoginValidations.validateEmailmobile(value)),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          TextFormField(
    //   key: const ValueKey('login_password_field'),
              obscureText: !visibility,
              controller: _passwordController,
              decoration: InputDecoration(
                fillColor: Color(0xFFF4F5F7),
                filled: true,
                suffixIcon: IconButton(
                    color: Color(0xFFF98A6BE),
                    onPressed: () {
                      setState(() {
                        visibility = !visibility;
                      });
                    },
                    icon: visibility
                        ? Icon(
                            color: Color(0xFFF98A6BE),
                            Icons.visibility_outlined,
                          )
                        : Icon(
                            Icons.visibility_off_outlined,
                            color: Color(0xFFF98A6BE),
                          )),
                hintText: "Password",
                hintStyle: GoogleFonts.raleway(
                    fontSize: 14, color: Color(0xFFF98A6BE)),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(17)),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: BorderSide(
                    color: Colors.red,
                  ),
                ),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                errorStyle: TextStyle(height: 0.2),
              ),
              validator: (value) => LoginValidations.validatePassword(value)),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          ElevatedButton(
        //     key: const ValueKey('login_button'),
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final username = _usernameController.text;
                final password = _passwordController.text;

                final loginprovider =
                    Provider.of<LoginProvider>(context, listen: false);
                try {
                  final check = await loginprovider.login(
                      LoginRequest(username: username, password: password));

                  if (check == null) {
                    _showErrorDialog("Error:Invalid Username or Password",
                        "assets/images/Daco_4438595.png");
                  } else {
                    // final tokenValue = loginprovider.token ?? '';
                    SharedPreferences preferences =
                        await SharedPreferences.getInstance();

                    final tokenValue = preferences.getString('access_token');
                    context.goNamed(
                      'home',
                      queryParameters: {'token': tokenValue},
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(loginprovider.serverMessage ?? ""),
                      ),
                    );
                  }
                } on NoInternetException catch (e) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.message)));
                }
              }
            },
            child: Text(
              "Login",
            ),
          ),
          TextButton(
          //   key: const ValueKey('forgot_password_button'),
              onPressed: () {
                context.pushNamed("resetpwd");
              },
              child: Text(
                "Forgot Password",
                style: GoogleFonts.raleway(
                    fontSize: 12, color: Color.fromARGB(255, 94, 105, 122)),
              )),
        ],
      ),
    );
  }
}
