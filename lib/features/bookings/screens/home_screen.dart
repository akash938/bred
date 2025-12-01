import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';
import 'package:velora/features/bookings/widget/custom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  bool showDrawer = false;

  late final AnimationController _controller;
  late final Animation<double> _titleAnimation;
  late final Animation<double> _subtitleAnimation;
  late final Animation<double> _lowerTextsAnimation;
  late final Animation<double> _buttonsAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Separate animations with staggered intervals
    _titleAnimation = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.3, curve: Curves.easeOut)),
    );
    _subtitleAnimation = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.5, curve: Curves.easeOut)),
    );
    _lowerTextsAnimation = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.7, curve: Curves.easeOut)),
    );
    _buttonsAnimation = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.6, 1.0, curve: Curves.easeOut)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;

    return Stack(
      children: [
        /// MAIN SCREEN
        SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Image.asset(
                      AssetPaths.holdLight,
                      fit: BoxFit.cover,
                      width: context.screenWidth,
                    ),
                    Padding(
                      padding: context.padAllM,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Top Row (Title + Menu)
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _titleAnimation.value),
                                child: Opacity(
                                  opacity: _controller.value >= 0.0 ? 1 : 0,
                                  child: child,
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Bred',
                                  style: GoogleFonts.pressStart2p(
                                    textStyle: textTheme.headlineLarge?.copyWith(
                                      fontSize: context.scaledFont(25),
                                      color: CoreColors.greenMint,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => setState(() => showDrawer = true),
                                  child: SvgPicture.asset(
                                    AssetPaths.icMenu,
                                    height: context.screenHeight * 0.04,
                                    color: CoreColors.offWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Subtitle
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _subtitleAnimation.value),
                                child: Opacity(
                                  opacity: _controller.value >= 0.2 ? 1 : 0,
                                  child: child,
                                ),
                              );
                            },
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'The power of Data\nAnalysis & Software\nDevelopment\nCombined',
                                style: GoogleFonts.pressStart2p(
                                  textStyle: textTheme.bodyMedium?.copyWith(
                                    color: CoreColors.greenMint,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// LOWER HALF
              Expanded(
                child: Container(
                  width: context.screenWidth,
                  decoration: const BoxDecoration(color: CoreColors.black),
                  child: Padding(
                    padding: context.padAllM,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Lower texts
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _lowerTextsAnimation.value),
                              child: Opacity(
                                opacity: _controller.value >= 0.4 ? 1 : 0,
                                child: child,
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              context.gapM,
                              customText(context, textTheme, text: 'DATA SCIENCE'),
                              context.gapS,
                              customText(context, textTheme, text: 'AND AI'),
                              context.gapS,
                              customText(context, textTheme, text: 'PRODUCT'),
                              context.gapS,
                              customText(context, textTheme, text: 'DEVELOPMENT'),
                              context.gapS,
                              customText(context, textTheme, text: 'COMPANY'),
                            ],
                          ),
                        ),

                        // Buttons + Divider
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _buttonsAnimation.value),
                              child: Opacity(
                                opacity: _controller.value >= 0.6 ? 1 : 0,
                                child: child,
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.push(RoutePaths.bookingContact);
                                      },
                                      child: Padding(
                                        padding: context.padVerticalM,
                                        child: Text(
                                          'Contact Us',
                                          style: GoogleFonts.pressStart2p(
                                            textStyle: textTheme.bodyMedium?.copyWith(
                                              color: CoreColors.black,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  context.gapS,
                                  ElevatedButton(
                                    onPressed: () {
                                      context.push(RoutePaths.discoverNewVenture);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: CoreColors.black,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Padding(
                                        padding: context.padAllM,
                                        child: Icon(
                                          Icons.arrow_forward,
                                          color: CoreColors.offWhite,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              context.gapM,
                              dottedDivider(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Drawer Overlay
        if (showDrawer) ...[
          GestureDetector(
            onTap: () => setState(() => showDrawer = false),
            child: Container(
              width: context.screenWidth,
              height: context.screenWidth,
              color: CoreColors.black.withOpacity(0.3),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: context.screenWidth * 0.75,
                height: context.screenHeight,
                child: SafeArea(
                  child: CustomDrawer(
                    onClose: () => setState(() => showDrawer = false),
                    onNavigate: (String route) {
                      setState(() => showDrawer = false);
                      context.push(route);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget customText(
      BuildContext context,
      TextTheme textTheme, {
        required String text,
      }) {
    return Align(
      alignment: Alignment.topLeft,
      child: Text(
        text,
        style: GoogleFonts.pressStart2p(
          textStyle: textTheme.headlineLarge?.copyWith(
            fontSize: context.scaledFont(32),
            color: CoreColors.offWhite,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }

  Widget dottedDivider() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            (constraints.constrainWidth() / 6).floor(),
                (index) => Container(
              width: 3,
              height: 1,
              color: CoreColors.offWhite,
            ),
          ),
        );
      },
    );
  }
}
