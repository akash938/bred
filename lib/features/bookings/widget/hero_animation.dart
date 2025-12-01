import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/features/bookings/data/trip_models.dart';
import 'package:velora/features/bookings/widget/detail_page.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class HeroAnimation extends StatefulWidget {
  const HeroAnimation({super.key});

  @override
  State<HeroAnimation> createState() => _HeroAnimationState();
}

class _HeroAnimationState extends State<HeroAnimation> {
  List<Trip> trips = [
    Trip(image: 'asstes/bluthon.jpeg', price: 2000, title: 'Bali', nights: 2),
    Trip(
      image: 'asstes/glass_backie.jpeg',
      price: 2000,
      title: 'Goa',
      nights: 3,
    ),
    Trip(
      image: 'asstes/Blacksurfer.jpeg',
      price: 200000,
      title: 'NewYork',
      nights: 7,
    ),
    Trip(
      image: 'asstes/Samron.jpeg',
      price: 20000,
      title: 'Kashmir',
      nights: 4,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      backgroundColor: CoreColors.minimalDarkGrey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: CoreColors.transparent,
        title: Text("Deadtrip",style: GoogleFonts.pressStart2p(
          textStyle: textTheme.bodyLarge?.copyWith(
           color: CoreColors.offWhite,
           fontWeight:  FontWeight.bold
          )
        ),),centerTitle: true,
      ),
      body: ListView.separated(
        // padding: context.padHorizontalM,
        itemCount: trips.length,
        itemBuilder: (context, index) {
          final trip = trips[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DetailPage(trip: trip)),
            ),
            child: TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(seconds: 1),
              builder: (BuildContext context, dynamic val, Widget? child) { 
                return Opacity(
                  opacity: val,
                child: Padding(padding: EdgeInsetsGeometry.only(left: val * 20,right: val * 20),child: child,),
                );
               },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.symmetric(
                    horizontal: BorderSide(
                      color: CoreColors.offWhite
                    ),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Hero(
                      tag: 'location-image-${trip.image}',
                      child: Image.asset(
                        trip.image,
                        fit: BoxFit.cover,
                        height: context.screenWidth * 0.13,
                        width: context.screenWidth * 0.13,
                      ),
                    ),
                  ),
                  title: Text('${trip.nights} Nights',style: GoogleFonts.pressStart2p(textStyle: textTheme.labelLarge)?.copyWith(color: CoreColors.offWhite),),
                  subtitle: Text(trip.title,style: GoogleFonts.pressStart2p(textStyle: textTheme.titleSmall)?.copyWith(color: CoreColors.offWhite,fontSize: context.scaledFont(10))),
              
                  trailing: Text('\$ ${trip.price.toString()}',style: GoogleFonts.pressStart2p(textStyle: textTheme.titleSmall)?.copyWith(color: CoreColors.offWhite,fontSize: context.scaledFont(10))),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            height: 5,
            color: CoreColors.transparent,
          );
        },
      ),
    );
  }
}
