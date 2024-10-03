import 'package:cms/core/injection_container.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  double _opacity = 0.0;
  late TokenRefreshProvider tokenRefreshProvider;
  @override
  void initState() {
    super.initState();
    checkToken();
    // checkUserLogin();
    tokenRefreshProvider = sl<TokenRefreshProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  // Future<void> checkUserLogin() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  //   Future.delayed(Duration(seconds: 2)).then(
  //     (value) =>
  //         isLoggedIn ? context.goNamed('home') : context.goNamed("login"),
  //   );
  // }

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
