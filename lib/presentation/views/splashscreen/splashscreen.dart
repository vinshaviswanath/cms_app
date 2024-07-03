import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/token_refresh_datasource.dart';
import 'package:cms/data/models/refresh_token.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:cms/presentation/views/loginscreen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  TokenRefreshDatasourceImpl tokenDatasource =
      TokenRefreshDatasourceImpl(client: sl());
  @override
  void initState() {
    super.initState();
    checkToken();
    checkUserLogin();
  }

  Future<void> checkToken() async {
    await Future.delayed(Duration(seconds: 3));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final tokenExpiry = prefs.getString('tokenExpiry');
    if (token != null &&
        tokenExpiry != null &&
        !tokenDatasource.isTokenExpired(tokenExpiry)) {
      context.pushNamed("login");
      print("Token is not expired");
    } else {
      print("Token is expired");
      final tokenrefresh =
          Provider.of<TokenRefreshProvider>(context, listen: false);
      TokenRefreshDtos? response = await tokenrefresh.refreshToken();
      if (response != null && response.status == 1) {
        context.pushNamed("login");
      }
    }
  }

  Future<void> checkUserLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    Future.delayed(Duration(seconds: 2)).then(
      (value) =>
          isLoggedIn ? context.pushNamed('home') : context.pushNamed('login'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Image.asset("assets/images/Manvish_logo.jpeg"),
      nextScreen: LoginPage(),
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: Colors.white,
      duration: 3000,
    );
  }
}






  //             onPressed: () {
  //               logout(context);
  //               context.pop();
  //             },
         
         
  // Future<void> logout(BuildContext context) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setBool('isLoggedIn', false);
  //   prefs.remove('username');
  //   context.pushNamed("login");
  // }
