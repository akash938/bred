import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/extensions/context_extentions.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
      context.go('/common');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoreColors.black,
      body: Align(
        alignment: Alignment.center,
        child: Image.asset(AssetPaths.logo, height: context.screenHeight * 0.3),
      ),
    );
  }
}
