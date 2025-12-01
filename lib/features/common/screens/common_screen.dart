import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/features/bookings/widget/hero_animation.dart';
import 'package:velora/features/bookings/widget/sand_box.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class CommonScreen extends StatefulWidget {
  const CommonScreen({super.key});

  @override
  State<CommonScreen> createState() => _CommonScreenState();
}

class _CommonScreenState extends State<CommonScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  final List<String> texts = ["CREATE", "INSPIRE", "DESIGN", "EVOLVE"];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.search_rounded,
    Icons.favorite_rounded,
    Icons.person_rounded,
  ];

  final List<Color> backgroundColors = [
    CoreColors.deepMidnightBlue,
    CoreColors.oxbloodRed.withOpacity(0.6),  
    CoreColors.darkRoyalPurple, 
    CoreColors.deepTealCyan, 
    
  ];

  final List<Color> textColors = [
    CoreColors.greenMint,
    CoreColors.softGlowingBlue,  
    CoreColors.mutedYellow, 
    CoreColors.softLilacPurple, 
  ];

  int currentIndex = 0;
  int currentCharIndex = 0;
  String displayText = "";
  late Color bgColor;
  late Color txtColor;

  @override
  void initState() {
    super.initState();
    bgColor = backgroundColors[0];
    txtColor = textColors[0];
    _startTyping();
  }

  void _startTyping() async {
    final text = texts[currentIndex];
    for (int i = 0; i <= text.length; i++) {
      await Future.delayed(const Duration(milliseconds: 150));
      setState(() {
        displayText = text.substring(0, i);
      });
    }

    await Future.delayed(const Duration(milliseconds: 700));

    // Move to next
    setState(() {
      currentIndex = (currentIndex + 1) % texts.length;
    });

    // Smooth color transitions
    final nextBg = backgroundColors[currentIndex];
    final nextTxt = textColors[currentIndex];
    await _animateColors(nextBg, nextTxt);

    displayText = "";
    _startTyping();
  }

  Future<void> _animateColors(Color newBg, Color newTxt) async {
    const steps = 30;
    for (int i = 0; i <= steps; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      setState(() {
        bgColor = Color.lerp(bgColor, newBg, i / steps)!;
        txtColor = Color.lerp(txtColor, newTxt, i / steps)!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '',
            style: GoogleFonts.pressStart2p(
              textStyle: textTheme.headlineLarge?.copyWith(
                color: txtColor,
                fontSize: context.scaledFont(30),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            displayText,
            style: GoogleFonts.pressStart2p(
              textStyle: textTheme.headlineLarge?.copyWith(
                color: txtColor,
                fontSize: context.scaledFont(30),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                height: context.screenHeight * .24,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: context.padHorizontalM,
                  child: Column(
                    children: [
                      context.gapS,
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              width: context.screenWidth,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: CoreColors.transparent,
                                  shadowColor: CoreColors.transparent,
                                  side: const BorderSide(
                                    color: CoreColors.minimalDarkGrey,
                                    width: 1,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                onPressed: () {
                                  context.push(RoutePaths.signup);
                                },

                                child: Padding(
                                  padding: context.padVerticalM,
                                  child: Text(
                                    'SignUp',
                                    style: GoogleFonts.pressStart2p(
                                      textStyle: textTheme.bodySmall?.copyWith(
                                        color: CoreColors.white,
                                        fontSize: context.scaledFont(10),

                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: context.screenHeight * 0.07,
                            width: context.screenHeight * 0.08,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CoreColors.transparent,
                                shadowColor: CoreColors.transparent,
                                side: const BorderSide(
                                  color: CoreColors.minimalDarkGrey,
                                  width: 1,
                                ),
                                shape: CircleBorder(),
                              ),
                              onPressed: () {
                                context.push(RoutePaths.signin);
                              },

                              child: Text(
                                'SignIn',
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.bodySmall?.copyWith(
                                    fontSize: context.scaledFont(9),
                                    color: CoreColors.cyberGreen,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      context.gapS,
                      Container(
                        width: context.screenWidth,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CoreColors.white,
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AssetPaths.google,
                                height: context.screenWidth * 0.05,
                                width: context.screenWidth * 0.05,
                              ),
                              SizedBox(width: context.spacingS),
                              Text(
                                "Continue With Google",
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.bodySmall?.copyWith(
                                    color: CoreColors.black,
                                    fontSize: context.scaledFont(10),

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      context.gapS,
                      Container(
                        width: context.screenWidth,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CoreColors.white,
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AssetPaths.apple,
                                height: context.screenWidth * 0.07,
                                width: context.screenWidth * 0.07,
                              ),
                              SizedBox(width: context.spacingXS),
                              Text(
                                "Continue With Apple",
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.bodySmall?.copyWith(
                                    color: CoreColors.black,
                                    fontSize: context.scaledFont(10),

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
