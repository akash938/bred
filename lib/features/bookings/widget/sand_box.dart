import 'package:flutter/material.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class SandBox extends StatefulWidget {
  const SandBox({super.key});

  @override
  State<SandBox> createState() => _SandBoxState();
}

class _SandBoxState extends State<SandBox> {
  double _margin = 0;
  double _opacity = 0;
  double _width = 200;
  Color _color = Colors.red.shade900;
  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      backgroundColor: CoreColors.black,
      body: AnimatedContainer(
        duration: Duration(seconds: 2),
        color: _color,
        width: _width,
        margin: EdgeInsets.all(_margin),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // ElevatedButton(
            //   onPressed: () {
            //     setState(() {
            //       _margin = 50;
            //     });
            //   },
            //   child: Text('Animate M4rgin'),
            // ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _width = 500;
                });
              },
              child: Text('Animate Width'),
            ),
            // ElevatedButton(
            //   onPressed: () {
            //     setState(() {
            //       _color = Colors.black;
            //     });
            //   },
            //   child: Text('Animate Color'),
            // ),
            // ElevatedButton(
            //   onPressed: () {
            //     setState(() {
            //       _color = Colors.black;
            //       _width = 300;
            //       _margin = 50;
            //     });
            //   },
            //   child: Text('Animate All'),
            // ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _color = Colors.orange.shade900;
                  _width = 200;
                  _margin = 0;
                });
              },
              child: Text('Animate RemoveAll'),
            ),
            // SizedBox(height: context.screenHeight * 0.09,),
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(seconds: 1),
              builder: (BuildContext context, dynamic _val, Widget? child) {
                return Opacity(
                  opacity: _val,
                  child: Padding(
                    padding: EdgeInsets.only(top: _val * 20),
                    child: child,
                  ),
                );
              },
              child: Text(
                'Hello World',
                style: textTheme.headlineMedium?.copyWith(
                  color: CoreColors.oxbloodRed,
                ),
              ),
            ),

            //Animation by Tween,
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(seconds: 2),
              builder: (BuildContext context, dynamic _val, Widget? child) {
                return Opacity(
                  opacity: _val,
                  child: Padding(padding: EdgeInsets.only(bottom: _val * 25),
                  child: child,),
                );
              },
              child: Text(
                "Micheal Jackson",
                style: textTheme.headlineLarge?.copyWith(
                  color: CoreColors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
