import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'dart:async';

import '../utilities/app_routes.dart';
import '../utilities/text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInBack);
    _controller.forward();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, homeScreenRoute);
      // Navigator.pushReplacement(context, FadeRoute(page: const HomeScreen()));
    });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,

        child: FadeTransition(
          opacity: _animation,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  'assets/animation/Animation - 1748341888448.json',
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                ),
                // ScaleTransition(
                //   scale: _animation,
                //   child: Icon(
                //     Icons.note_alt_outlined,
                //     size: 100,
                //     color: Colors.white,
                //   ),
                // ),
                const SizedBox(height: 20),
                Text(
                  'NoteEase',
                  style: mainHeadingText().copyWith(
                    color: Colors.deepOrangeAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your Personal Notes, AnyTime',
                  style: subHeadingText(color: Colors.deepOrangeAccent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class FadeRoute extends PageRouteBuilder {
//   final Widget page;
//
//   FadeRoute({required this.page})
//     : super(
//         pageBuilder: (context, animation, secondaryAnimation) => page,
//         transitionDuration: const Duration(milliseconds: 700),
//         transitionsBuilder:
//             (context, animation, secondaryAnimation, child) =>
//                 FadeTransition(opacity: animation, child: child),
//       );
// }
