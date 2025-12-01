import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';
import '../../../core/constants/asset_paths.dart';
import '../../../core/constants/core_colors.dart';
import '../../../core/constants/route_paths.dart';

class CustomCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const CustomCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    if (item["isGreenBlock"] == true) {
      return Stack(
        children: [
          Container(
            height: context.screenHeight * 0.3,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: item["bgColor"],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: context.padAllM,
                  child: Column(
                    children: [
                      Text(
                        "Over • ${item["useCasesCount"]} Use Cases",
                        style: GoogleFonts.pressStart2p(
                          textStyle: textTheme.bodySmall?.copyWith(
                            color: CoreColors.black.withOpacity(0.6),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      context.gapL,
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          item["title"],
                          style: GoogleFonts.pressStart2p(
                            textStyle: textTheme.titleLarge?.copyWith(
                              color: CoreColors.black,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: context.padAllM,
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: ElevatedButton(
                      onPressed: () {
                        context.push(RoutePaths.bookingContact);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CoreColors.black,
                        side: BorderSide(color: CoreColors.black, width: 2),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: CoreColors.black,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding: context.padAllM,
                          child: Icon(
                            Icons.arrow_forward,
                            color: CoreColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          //Positioned machine hand
          Positioned(
            right: context.screenWidth * 0.1,
            bottom: context.screenWidth * 0.039,
            child: Image.asset(
              AssetPaths.machineHand,
              height: context.screenHeight * 0.25,
              fit: BoxFit.contain,
            ),
          ),
        ],);
    }

    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        height: context.screenHeight * 0.25,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(item["bg"]),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withOpacity(0.85),
                Colors.black.withOpacity(0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    "${item["date"]}  •  ${item["read"]}",
                    style: GoogleFonts.pressStart2p(
                      textStyle: textTheme.bodySmall?.copyWith(
                        color: CoreColors.offWhite.withOpacity(0.6),
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  context.gapM,
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      item["title"],
                      style: GoogleFonts.pressStart2p(
                        textStyle: textTheme.bodyLarge?.copyWith(
                          color: CoreColors.offWhite,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: context.padAllS,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Text(
                    "New Case",
                    style: GoogleFonts.pressStart2p(
                      textStyle: textTheme.bodyLarge?.copyWith(
                        color: CoreColors.black,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
