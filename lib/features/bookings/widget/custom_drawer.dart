import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class CustomDrawer extends StatelessWidget {
  final VoidCallback onClose;
  final Function(String route) onNavigate;

  const CustomDrawer({
    super.key,
    required this.onClose,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Material(
      color: CoreColors.black,
      borderRadius: const BorderRadius.only(
        // topLeft: Radius.circular(30),
        // bottomLeft: Radius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Close Button
          Padding(
            padding: context.padAllM,
            child: Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: onClose,
                child: SvgPicture.asset(
                  AssetPaths.icClose,
                  color: CoreColors.greenMint,
                  height: context.screenHeight * 0.02,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Header
          Padding(
            padding: context.padHorizontalM,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    AssetPaths.mj,
                    height: context.screenWidth * 0.14,
                  ),
                ),
                SizedBox(width: context.spacingS),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Michael Jackson',
                      style: GoogleFonts.pressStart2p(
                        textStyle: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: CoreColors.offWhite,
                        ),
                      ),
                    ),
                    context.gapS,
                    Text(
                      'MichaelJackson@gmail.com',
                      style: GoogleFonts.pressStart2p(
                        textStyle: textTheme.titleSmall?.copyWith(
                          fontSize: context.scaledFont(8),
                          fontWeight: FontWeight.bold,
                          color: CoreColors.offWhite.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Drawer Items
          drawerItem(
            context,
            textTheme,
            Icons.home_outlined,
            "Home",
            () => onNavigate("/home"),
          ),
          drawerItem(
            context,
            textTheme,
            Icons.person_outline,
            "Profile",
            () => onNavigate(RoutePaths.discoverNewVenture),
          ),
          drawerItem(
            context,
            textTheme,
            Icons.calendar_today,
            "Bookings",
            () => onNavigate("/bookings"),
          ),
          drawerItem(
            context,
            textTheme,
            Icons.info_outline,
            "About Us",
            () => onNavigate("/about"),
          ),
          drawerItem(
            context,
            textTheme,
            Icons.settings_outlined,
            "Settings",
            () => onNavigate("/settings"),
          ),

          const Spacer(),
          Divider(color: CoreColors.greenMint.withOpacity(0.3)),

          Container(
            padding: context.padAllM,
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  color: CoreColors.oxbloodRed.withOpacity(0.6),
                  size: 25,
                ),
                SizedBox(width: context.spacingM),
                Text(
                  'Logout',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.bodySmall?.copyWith(
                      color: CoreColors.oxbloodRed,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: context.spacingM),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context,
    TextTheme textTheme,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: context.padAllM,
        child: Row(
          children: [
            Icon(icon, color: CoreColors.offWhite.withOpacity(0.6), size: 25),
            SizedBox(width: context.spacingM),
            Text(
              title,
              style: GoogleFonts.pressStart2p(
                textStyle: textTheme.bodySmall?.copyWith(
                  color: CoreColors.offWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
