import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/token_refresh_datasource.dart';
import 'package:cms/data/models/refresh_token.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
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
  double _opacity = 0.0;
  TokenRefreshDatasourceImpl tokenDatasource =
      TokenRefreshDatasourceImpl(client: sl());
  @override
  void initState() {
    super.initState();
    checkToken();
    checkUserLogin();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  Future<void> checkUserLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    Future.delayed(Duration(seconds: 2)).then(
      (value) =>
          isLoggedIn ? context.goNamed('home') : context.goNamed("login"),
    );
  }

  Future<void> checkToken() async {
    await Future.delayed(Duration(seconds: 3));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final tokenExpiry = prefs.getString('tokenExpiry');
    if (token != null &&
        tokenExpiry != null &&
        !tokenDatasource.isTokenExpired(tokenExpiry)) {
      context.goNamed("login");
      print("Token is not expired");
    } else {
      print("Token is expired");
      final tokenrefresh =
          Provider.of<TokenRefreshProvider>(context, listen: false);
      TokenRefreshDtos? response = await tokenrefresh.refreshToken();
      if (response != null && response.status == 1) {
        context.goNamed("login");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(seconds: 2),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width * 0.3,
            child: Image.asset(
              "assets/images/Manvish Logo-HQ .png",
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
