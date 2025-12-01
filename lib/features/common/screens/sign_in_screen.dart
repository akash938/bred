import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> with SingleTickerProviderStateMixin {
  bool agreeTerms = false;
  bool passwordVisible = false;
  bool isLoading = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // illustrator animation
  late final AnimationController _illustratorController;
  late final Animation<double> _heartbeatAnimation;

  @override
  void initState() {
    super.initState();

    // illustrator animation
    _illustratorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _heartbeatAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _illustratorController, curve: Curves.easeInOut),
    );

    // Repeat animation in a heartbeat manner
    _illustratorController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _illustratorController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _illustratorController.forward();
      }
    });

    _illustratorController.forward();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _illustratorController.dispose();
    super.dispose();
  }

  Future<void> _signin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showMessage("Please fill all fields");
      return;
    }

    setState(() => isLoading = true);

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!userCredential.user!.emailVerified) {
        showMessage("Please verify your email before signing in.");
        return;
      }

      context.go(RoutePaths.bookingHome);
      showMessage("Sign-in successful!");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showMessage('No user found for this email.');
      } else if (e.code == 'wrong-password') {
        showMessage('Incorrect password.');
      } else if (e.code == 'invalid-email') {
        showMessage('Invalid email format.');
      } else if (e.code == 'user-disabled') {
        showMessage('This account has been disabled.');
      } else if (e.code == 'too-many-requests') {
        showMessage('Too many attempts. Try again later.');
      } else {
        showMessage('Error: ${e.message}');
      }
    } catch (e) {
      showMessage('Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: context.padHorizontalM,
          child: SizedBox(
            height: context.screenHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                context.gapS,
                // Heartbeat Animated Image
                ScaleTransition(
                  scale: _heartbeatAnimation,
                  child: Container(
                    height: context.screenHeight * 0.4,
                    child: Image.asset(
                      AssetPaths.loginIllustrator,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      'SignIn',
                      style: GoogleFonts.pressStart2p(
                        textStyle: textTheme.headlineLarge?.copyWith(
                          fontSize: context.scaledFont(22),
                          color: CoreColors.offWhite,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    context.gapM,
                    textFormField(emailController, context, textTheme, hint: "Email"),
                    context.gapS,
                    textFormField(
                      passwordController,
                      context,
                      textTheme,
                      hint: "Password",
                      isPassword: true,
                      passwordVisible: passwordVisible,
                      onEyeTap: () {
                        setState(() => passwordVisible = !passwordVisible);
                      },
                    ),
                    context.gapM,
                    SizedBox(
                      width: double.infinity,
                      height: context.buttonHeight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CoreColors.offWhite,
                          disabledBackgroundColor: CoreColors.offWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        onPressed: () => isLoading ? null : _signin(),
                        child: isLoading
                            ? const CircularProgressIndicator(color: CoreColors.black)
                            : Text(
                          "Sign In",
                          style: GoogleFonts.pressStart2p(
                            textStyle: textTheme.bodyLarge?.copyWith(
                              color: CoreColors.black,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don’t Have Account? ",
                          style: GoogleFonts.pressStart2p(
                            fontSize: context.scaledFont(9),
                            textStyle: textTheme.bodySmall?.copyWith(
                              color: CoreColors.offWhite,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.push(RoutePaths.signup),
                          child: Text(
                            "Sign Up",
                            style: GoogleFonts.pressStart2p(
                              textStyle: textTheme.bodySmall?.copyWith(
                                fontSize: context.scaledFont(10),
                                color: CoreColors.greenMint,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                context.gapL,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textFormField(
      TextEditingController controller,
      BuildContext context,
      TextTheme textTheme, {
        required String hint,
        bool isPassword = false,
        bool passwordVisible = false,
        VoidCallback? onEyeTap,
      }) {
    return Container(
      height: context.inputFieldHeight,
      padding: EdgeInsets.symmetric(horizontal: context.spacingM),
      decoration: BoxDecoration(
        color:  CoreColors.darkGrey,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: CoreColors.oxbloodRed,
                  selectionColor: CoreColors.oxbloodRed.withOpacity(0.4),
                  selectionHandleColor: CoreColors.oxbloodRed,
                ),
              ),
              child: TextFormField(
                cursorErrorColor: CoreColors.oxbloodRed,
                controller: controller,
                obscureText: isPassword && !passwordVisible,
                style: GoogleFonts.pressStart2p(
                  textStyle: textTheme.bodySmall?.copyWith(
                    color: CoreColors.offWhite,
                    decoration: TextDecoration.none,
                  ),
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: GoogleFonts.pressStart2p(
                    fontSize: context.scaledFont(9),
                    textStyle: textTheme.bodySmall?.copyWith(
                      color: CoreColors.offWhite.withOpacity(0.3),
                      decoration: TextDecoration.none,
                    ),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          if (isPassword)
            GestureDetector(
              onTap: onEyeTap,
              child: Icon(
                passwordVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.white54,
              ),
            ),
        ],
      ),
    );
  }
}
