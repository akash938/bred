import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

import '../widget/custom_card.dart';

class DiscoverNewVenture extends StatefulWidget {
  const DiscoverNewVenture({super.key});

  @override
  State<DiscoverNewVenture> createState() => _DiscoverNewVentureState();
}

class _DiscoverNewVentureState extends State<DiscoverNewVenture>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> cases = [
    {
      "date": "02 Jul 2023",
      "read": "5 min read",
      "title": "DIGITAL\nTRANSFORMATION\nOF A LARGE\nTELEMATIC SERVICE",
      "bg": AssetPaths.greyBg1,
    },
    {
      "date": "12 Jun 2023",
      "read": "4 min read",
      "title": "AI POWERED\nPLATFORM\nFOR A\nPRODUCT\nCOMPANY",
      "bg": AssetPaths.greyBg2,
    },
    {
      "date": "02 Jul 2023",
      "read": "5 min read",
      "title": "DIGITAL\nTRANSFORMATION\nOF A LARGE\nTELEMATIC SERVICE",
      "bg": AssetPaths.greyBg3,
    },
    {
      "title": "SEE ALL\nUSE\nCASES",
      "useCasesCount": "15+",
      "bgColor": CoreColors.greenMint,
      "isGreenBlock": true,
    },
  ];

  late final AnimationController controller;
  late final List<Animation<Offset>> cardAnimations;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1400),
    );


    cardAnimations = List.generate(cases.length, (index) {
      final start = index * 0.1;
      final end = start + 0.6;
      return Tween<Offset>(
        begin: Offset(1, 0), 
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: controller,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    // Simulate loading for 1 second
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
      controller.forward(); // start animations after loading
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget customText(
      BuildContext context,
      TextTheme textTheme, {
        required String text,
        required Color color,
      }) {
    return Align(
      alignment: Alignment.topLeft,
      child: Text(
        text,
        style: GoogleFonts.pressStart2p(
          textStyle: textTheme.headlineLarge?.copyWith(
            fontSize: context.scaledFont(28),
            color: color,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      // Show loading indicator
      return Scaffold(
        backgroundColor: CoreColors.black,
        body: Center(
          child: CircularProgressIndicator(
            color: CoreColors.greenMint,
          ),
        ),
      );
    }

    final textTheme = AppTextTheme.baseTextTheme;

    return SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Padding(
            padding: context.padHorizontalM,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Bred Cases',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.headlineLarge?.copyWith(
                      color: CoreColors.offWhite,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: CoreColors.offWhite,
                  child: SvgPicture.asset(
                    AssetPaths.icX,
                    color: CoreColors.oxbloodRed,
                  ),
                ),
              ],
            ),
          ),
          context.gapM,
          // Animated Case Cards
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: cases.length,
            itemBuilder: (context, index) {
              final item = cases[index];
              return AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  return FractionalTranslation(
                    translation: cardAnimations[index].value,
                    child: Opacity(
                      opacity: controller.value >= (index * 0.1) ? 1 : 0,
                      child: child,
                    ),
                  );
                },
                child: CustomCard(item: item),
              );
            },
          ),
          SizedBox(
            height: context.screenHeight,
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Image.asset(
                        AssetPaths.greenDot,
                        fit: BoxFit.cover,
                        width: context.screenWidth,
                      ),
                      Padding(
                        padding: context.padAllM,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: context.padAllS,
                                  color: CoreColors.black,
                                  child: Text(
                                    'SEE',
                                    style: GoogleFonts.pressStart2p(
                                      textStyle: textTheme.headlineLarge
                                          ?.copyWith(
                                        fontSize: context.scaledFont(25),
                                        color: CoreColors.greenMint,
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: context.spacingL),
                                Container(
                                  padding: context.padAllS,
                                  color: CoreColors.black,
                                  child: Text(
                                    'MORE',
                                    style: GoogleFonts.pressStart2p(
                                      textStyle: textTheme.headlineLarge
                                          ?.copyWith(
                                        fontSize: context.scaledFont(25),
                                        color: CoreColors.greenMint,
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            context.gapS,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    context.go('/contact');
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: CoreColors.black,
                                    side: BorderSide(
                                      color: CoreColors.offWhite,
                                    ),
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: CoreColors.offWhite,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Padding(
                                      padding: context.padAllM,
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: CoreColors.black,
                                      ),
                                    ),
                                  ),
                                ),
                                context.gapS,
                                ElevatedButton(
                                  onPressed: () {
                                    context.push(RoutePaths.bookingContact);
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
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Image.asset(
                        AssetPaths.greenBg,
                        fit: BoxFit.cover,
                        width: context.screenWidth,
                      ),
                      Padding(
                        padding: context.padAllM,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                context.gapM,
                                customText(
                                  context,
                                  textTheme,
                                  text: 'DIGITAL',
                                  color: CoreColors.white,
                                ),
                                context.gapS,
                                customText(
                                  context,
                                  textTheme,
                                  text: 'TRANSFORMATION',
                                  color: CoreColors.white,
                                ),
                                context.gapS,
                                customText(
                                  context,
                                  textTheme,
                                  text: 'OF A LARGE',
                                  color: CoreColors.greenMint,
                                ),
                                context.gapS,
                                customText(
                                  context,
                                  textTheme,
                                  text: 'TELEMATIC',
                                  color: CoreColors.white,
                                ),
                                context.gapS,
                                customText(
                                  context,
                                  textTheme,
                                  text: 'SERVICE',
                                  color: CoreColors.white,
                                ),
                              ],
                            ),
                            Padding(
                              padding: context.padVerticalM,
                              child: Row(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      context.go('/contact');
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.timer,
                                          color: CoreColors.black,
                                        ),
                                        SizedBox(width: context.spacingS),
                                        Text(
                                          'Contact Us',
                                          style: GoogleFonts.pressStart2p(
                                            textStyle: textTheme.bodySmall
                                                ?.copyWith(
                                              color: CoreColors.black,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: context.spacingM),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: CoreColors.greenMint,
                                    ),
                                    onPressed: () {},
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.person,
                                          color: CoreColors.black,
                                        ),
                                        SizedBox(width: context.spacingS),
                                        Text(
                                          'Writer',
                                          style: GoogleFonts.pressStart2p(
                                            textStyle: textTheme.bodySmall
                                                ?.copyWith(
                                              color: CoreColors.black,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
