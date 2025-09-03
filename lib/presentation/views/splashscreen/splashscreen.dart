import 'package:cms/core/injection_container.dart';
import 'package:cms/presentation/logic/mpin_authset_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  double _opacity = 0.0;
  late MpinAuthSetProvider mpinAuthSetProvider;

  late TokenRefreshProvider tokenRefreshProvider;

  @override
  void initState() {
    super.initState();
    mpinAuthSetProvider = sl<MpinAuthSetProvider>();

    _checkAuthStatus();

    checkToken();
    tokenRefreshProvider = sl<TokenRefreshProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  Future<void> _checkAuthStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? _userName = prefs.getString("userName");
    await mpinAuthSetProvider.checkAuthStatus();
    await mpinAuthSetProvider.checkMpinStatus();
    if (mpinAuthSetProvider.isMpinSet || mpinAuthSetProvider.isAuthenticated) {
      context.goNamed("login");
    } else if (_userName != null && _userName.isNotEmpty) {
      SharedPreferences preferences = await SharedPreferences.getInstance();

      final tokenValue = preferences.getString('access_token');
      context.goNamed(
        'home',
        queryParameters: {'token': tokenValue},
      );
    } else {
      context.goNamed("login");
    }
  }

  Future<void> checkToken() async {
    await Future.delayed(Duration(seconds: 3));
    tokenRefreshProvider.refreshToken();
    context.goNamed("login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(seconds: 3),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width * 0.3,
            child: Image.asset(
              "assets/images/CMS-Manvish Logo new.png",
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
