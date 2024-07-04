import 'package:cms/domain/entities/login_entities.dart';
import 'package:cms/domain/request/login_request.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/utils/login_validations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFF2F5FC),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xFFF2F5FC),
          title: Text("Login",
              textAlign: TextAlign.justify,
              style: GoogleFonts.raleway(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3D3E8A))),
          centerTitle: true,
          elevation: 0,
        ),
        body: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: 80,
                ),
                Center(
                  child: Container(
                    width: 159,
                    height: 111,
                    child: Image.asset(
                      "assets/images/Manvish_logo.jpeg",
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28)),
                ),
                height: MediaQuery.of(context).size.height * 0.52,
                width: MediaQuery.of(context).size.width * double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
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
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 16),
                              errorStyle: TextStyle(height: 0.2),
                            ),
                            validator: (value) =>
                                LoginValidations.validateEmailmobile(value)),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                        TextFormField(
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
                                          Icons.visibility_outlined,
                                        )
                                      : Icon(Icons.visibility_off_outlined)),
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
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 16),
                              errorStyle: TextStyle(height: 0.2),
                            ),
                            validator: (value) =>
                                LoginValidations.validatePassword(value)),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFF00AFEF),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                minimumSize: Size(344, 55)),
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final username = _usernameController.text;
                                final password = _passwordController.text;

                                final loginprovider =
                                    Provider.of<LoginProvider>(context,
                                        listen: false);
                                LoginEntities? response =
                                    await loginprovider.login(LoginRequest(
                                        username: username,
                                        password: password));
                                if (response != null && response.status == 1) {
                                  SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  await prefs.setString(
                                      'username', response.username ?? '');

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Color(0xFFFF2F5FC),
                                      content: Text(
                                        "Login Succesfully ",
                                        style: GoogleFonts.raleway(
                                            color: Color(0xFFF3D3E8A)),
                                      ),
                                    ),
                                  );
                                  if (prefs.containsKey('username')) {
                                    context.goNamed('bottombar');
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Color(0xFFFF2F5FC),
                                      content: Text(
                                        "Incorrect Username or Password",
                                        style: TextStyle(
                                            color: Color(0xFFF3D3E8A)),
                                      ),
                                    ),
                                  );
                                }
                              }
                            },
                            child: Text("Login",
                                style: GoogleFonts.raleway(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 18))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}
