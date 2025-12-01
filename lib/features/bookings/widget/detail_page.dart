import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/features/bookings/data/trip_models.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class DetailPage extends StatefulWidget {
  final Trip trip;
  const DetailPage({super.key, required this.trip});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      appBar: AppBar(backgroundColor: CoreColors.transparent, elevation: 0),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: context.screenHeight * 0.5,
            width: context.screenWidth,
            child: Hero(
              tag: 'location-image-${widget.trip.image}',
              child: Image.asset(widget.trip.image, fit: BoxFit.cover),
            ),
          ),
          context.gapS,
          Padding(
            padding: context.padHorizontalM,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Place: ${widget.trip.title}',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.bodyLarge?.copyWith(
                      fontSize: context.scaledFont(20),
                      color: CoreColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                context.gapM,
                Text(
                  'Nights: ${widget.trip.nights}',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.bodyLarge?.copyWith(
                      color: CoreColors.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                context.gapS,
                Text(
                  'Price: \$ ${widget.trip.price}',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.bodyLarge?.copyWith(
                      color: CoreColors.minimalDarkGrey,
                      fontWeight: FontWeight.bold,
                    ),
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
