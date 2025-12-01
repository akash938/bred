import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velora/core/constants/asset_paths.dart';
import 'package:velora/core/constants/core_colors.dart';
import 'package:velora/core/constants/route_paths.dart';
import 'package:velora/core/extensions/context_extentions.dart';
import 'package:velora/core/theme/custom_theme/text_theme.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with SingleTickerProviderStateMixin {
  bool agreeTerms = false;
  bool passwordVisible = false;
  bool isLoading = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController businessController = TextEditingController();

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
    businessController.dispose();
    _illustratorController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final business = businessController.text.trim();

    if (email.isEmpty || password.isEmpty || business.isEmpty) {
      showMessage("Please fill all fields");
      return;
    }

    setState(() => isLoading = true);

    try {
      UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await userCredential.user?.sendEmailVerification();
      context.push(RoutePaths.signin);

      showMessage("Sign-up successful! Verify your email before signing in.");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        showMessage('The password is too weak.');
      } else if (e.code == 'email-already-in-use') {
        showMessage('The account already exists for that email.');
      } else if (e.code == 'invalid-email') {
        showMessage('The email address is invalid.');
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: context.padHorizontalM,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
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
                Text(
                  'SignUp',
                  style: GoogleFonts.pressStart2p(
                    textStyle: textTheme.headlineLarge?.copyWith(
                      fontSize: context.scaledFont(22),
                      color: CoreColors.offWhite,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                context.gapM,
                textFormField(context, textTheme, hint: "Email"),
                context.gapS,
                textFormField(
                  context,
                  textTheme,
                  hint: "Password",
                  isPassword: true,
                  passwordVisible: passwordVisible,
                  onEyeTap: () {
                    setState(() => passwordVisible = !passwordVisible);
                  },
                ),
                context.gapS,
                textFormField(context, textTheme, hint: "Business Name"),
                context.gapS,
                _dropdownField(context, textTheme),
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
                    onPressed: isLoading ? null : _signUp,
                    child: isLoading
                        ? const CircularProgressIndicator(color: CoreColors.black)
                        : Text(
                      "Sign Up",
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
                      "Already Have Account? ",
                      style: GoogleFonts.pressStart2p(
                        fontSize: context.scaledFont(9),
                        textStyle: textTheme.bodySmall?.copyWith(
                          color: CoreColors.offWhite,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push(RoutePaths.signin),
                      child: Text(
                        "Sign In",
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
                context.gapL,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textFormField(
      BuildContext context,
      TextTheme textTheme, {
        required String hint,
        bool isPassword = false,
        bool passwordVisible = false,
        VoidCallback? onEyeTap,
      }) {
    TextEditingController controller;

    if (hint == "Email") {
      controller = emailController;
    } else if (hint == "Password") {
      controller = passwordController;
    } else {
      controller = businessController;
    }

    return Container(
      height: context.inputFieldHeight,
      padding: EdgeInsets.symmetric(horizontal: context.spacingM),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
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

  Widget _dropdownField(BuildContext context, TextTheme textTheme) {
    return Container(
      height: context.inputFieldHeight,
      padding: EdgeInsets.symmetric(horizontal: context.spacingM),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Country",
            style: GoogleFonts.pressStart2p(
              fontSize: context.scaledFont(9),
              textStyle: textTheme.bodySmall?.copyWith(
                color: CoreColors.offWhite,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          const Icon(Icons.arrow_drop_down, color: Colors.white),
        ],
      ),
    );
  }
}
