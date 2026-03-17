import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logic/reset_password_provider.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  TextEditingController usernameController = TextEditingController();
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        toolbarHeight: 70,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(),
          child: Text(
            "Reset Password",
          ),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onPrimary,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                      Text(
                        "Enter the Username associated with your account and we will send an email with instructions to reset your password",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.raleway(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF98A6BE)),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.04,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Username",
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Form(
                            key: _formKey,
                            child: TextFormField(
                              controller: usernameController,
                              decoration: InputDecoration(
                                fillColor: Color(0xFFF4F5F7),
                                filled: true,
                                hintText: "Enter Username",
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
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 16, horizontal: 16),
                                errorStyle: TextStyle(height: 0.2),
                              ),
                            )),
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          minimumSize: const Size(344, 55),
                        ),
                        onPressed: () async {
                          if (usernameController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Enter username!!"),
                              ),
                            );
                          } else {
                            final resetPasswordProvider =
                                Provider.of<ResetPasswordProvider>(context,
                                    listen: false);

                            final check = await resetPasswordProvider
                                .resetPassword(usernameController.text);

                            if (check!) {
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              await prefs.remove("pin");
                              await prefs.remove("isAuthenticated");
                              await prefs.remove("userName");
                              await prefs.remove("bottomSheetShown");
                              final email = (resetPasswordProvider
                                          .resetpassword?.data?.isNotEmpty ??
                                      false)
                                  ? resetPasswordProvider
                                      .resetpassword!.data![0].email
                                  : null;

                              final maskedEmail = email != null
                                  ? email.replaceRange(2, email.indexOf('@'),
                                      '*' * (email.indexOf('@') - 2))
                                  : '';

                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  content: dialogContent(context, email ?? ""),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text(
                                    resetPasswordProvider.serverMessage ?? ""),
                              ));
                            }
                          }
                        },
                        child: Text(
                          'Send',
                          style: GoogleFonts.raleway(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget dialogContent(BuildContext context, String email) {
    String maskedEmail = maskEmail(email);

    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            "Mail Sent",
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(
            height: 5,
          ),
          Image.asset("assets/images/mail sent.png"),
          SizedBox(
            height: 5,
          ),
          Text(
            "We have sent password recovery instructions to $maskedEmail. Kindly verify.",
            textAlign: TextAlign.center,
            style: GoogleFonts.raleway(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFFF98A6BE),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          ElevatedButton(
            onPressed: () {
              context.pop();
              context.goNamed("login");
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(180, 40),
            ),
            child: Text(
              "Go to Login",
              style: GoogleFonts.raleway(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String maskEmail(String email) {
    final emailParts = email.split('@');
    final maskedName =
        emailParts[0].substring(0, 2) + '*' * (emailParts[0].length - 2);
    final maskedDomain = emailParts[1].replaceRange(
        1, emailParts[1].indexOf('.'), '*' * (emailParts[1].indexOf('.') - 1));
    return "$maskedName@$maskedDomain";
  }
}
