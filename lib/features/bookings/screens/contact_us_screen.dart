import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoAnimation;
  late Animation<double> _socialAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _servicesAnimation;
  late Animation<double> _imageAnimation;

  // Heartbeat animation
  late AnimationController _heartbeatController;
  late Animation<double> _heartbeatAnimation;

  @override
  void initState() {
    super.initState();

    // Fade and staggered animations
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _logoAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.0, 0.3)));
    _socialAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.3, 0.5)));
    _textAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.5, 0.7)));
    _servicesAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.7, 0.85)));
    _imageAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.85, 1.0)));
    _controller.forward();

    // Heartbeat animation
    _heartbeatController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );

    _heartbeatAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _heartbeatController, curve: Curves.easeInOut),
    );

    _heartbeatController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _heartbeatController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _heartbeatController.forward();
      }
    });

    _heartbeatController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _heartbeatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Container(
              color: CoreColors.black,
              width: context.screenWidth,
              padding: context.padHorizontalM,
              child: Column(
                children: [
                  FadeTransition(
                    opacity: _logoAnimation,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: SizedBox(
                        height: context.screenWidth * 0.45,
                        width: context.screenWidth * 0.45,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image(
                              image: AssetImage(AssetPaths.abstractOverlap),
                            ),
                            // Heartbeat effect on 'bred'
                            ScaleTransition(
                              scale: _heartbeatAnimation,
                              child: Text(
                                'bred',
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.headlineLarge?.copyWith(
                                    fontSize: context.scaledFont(25),
                                    color: CoreColors.oxbloodRed,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeTransition(
                    opacity: _socialAnimation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        socialConnect(
                          context,
                          textTheme,
                          icon: AssetPaths.icInstagram,
                        ),
                        SizedBox(width: context.spacingS),
                        socialConnect(
                          context,
                          textTheme,
                          icon: AssetPaths.icLinkedIn,
                        ),
                        SizedBox(width: context.spacingS),
                        socialConnect(context, textTheme, icon: AssetPaths.icX),
                        SizedBox(width: context.spacingS),
                        socialConnect(
                          context,
                          textTheme,
                          icon: AssetPaths.icYoutube,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeTransition(
                    opacity: _textAnimation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Invite potential\npartners to\nengage with a\nvision of\nfuture success,\nnot just an\nemail address.',
                          style: GoogleFonts.pressStart2p(
                            textStyle: textTheme.titleSmall?.copyWith(
                              color: CoreColors.offWhite,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        SizedBox(width: context.spacingM),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: CoreColors.offWhite,
              width: context.screenWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  context.gapM,
                  FadeTransition(
                    opacity: _servicesAnimation,
                    child: Padding(
                      padding: context.padHorizontalM,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                'SERVICES',
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.headlineLarge?.copyWith(
                                    fontSize: context.scaledFont(28),
                                    color: CoreColors.black,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                              SizedBox(width: context.spacingS),
                              Container(
                                height: context.screenWidth * 0.09,
                                width: context.screenWidth * 0.17,
                                padding: context.padAllS,
                                decoration: BoxDecoration(
                                  color: CoreColors.oxbloodRed,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: SvgPicture.asset(
                                  AssetPaths.icArrowRightBottom,
                                  color: CoreColors.offWhite,
                                ),
                              ),
                            ],
                          ),
                          context.gapM,
                          Align(
                            alignment: Alignment.topLeft,
                            child: customText(
                              context,
                              textTheme,
                              text: 'MACHINE LEARNING',
                            ),
                          ),
                          context.gapS,
                          Align(
                            alignment: Alignment.topRight,
                            child: customText(
                              context,
                              textTheme,
                              text: 'NATURAL LANGUAGE',
                            ),
                          ),
                          context.gapS,
                          customText(context, textTheme, text: 'PROCESSING'),
                          context.gapS,
                          Align(
                            alignment: Alignment.topLeft,
                            child: customText(
                              context,
                              textTheme,
                              text: 'COMPUTER VISION',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  FadeTransition(
                    opacity: _imageAnimation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Container(
                            height: context.screenHeight * 0.2,
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(12),
                                topLeft: Radius.circular(12),
                              ),
                              child: Image.asset(
                                AssetPaths.faceless,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: context.screenHeight * 0.2,
                            child: Image.asset(
                              AssetPaths.expandedElements,
                              fit: BoxFit.contain,
                              height: context.screenWidth,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget customText(
    BuildContext context,
    TextTheme textTheme, {
    required String text,
  }) {
    return Text(
      text,
      style: GoogleFonts.pressStart2p(
        textStyle: textTheme.headlineLarge?.copyWith(
          color: CoreColors.black,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }

  Widget socialConnect(
    BuildContext context,
    TextTheme textTheme, {
    required String icon,
  }) {
    return Container(
      padding: context.padAllS,
      height: context.screenWidth * 0.11,
      width: context.screenWidth * 0.11,
      decoration: BoxDecoration(
        border: Border.all(color: CoreColors.offWhite),
        borderRadius: BorderRadius.circular(25),
      ),
      child: SvgPicture.asset(
        icon,
        color: CoreColors.offWhite,
        fit: BoxFit.cover,
      ),
    );
  }
}
