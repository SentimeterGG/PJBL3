import 'dart:async';

import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';
import 'package:jawara/l10n/app_localizations.dart';
import 'package:jawara/selector.dart';
import 'package:jawara/signup.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<StatefulWidget> createState() => _SignInScreen();
}

class _SignInScreen extends State<SignInScreen> {
  bool obscure = true;
  bool isLoading = false;
  String testUser = "Joseph Bradshaw";
  String testPassword = "idk12345678";
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  Future<void> delaySecond(int seconds, VoidCallback onSuccess) async {
    await Future.delayed(Duration(seconds: seconds));
    onSuccess.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    child: FittedBox(
                      fit: BoxFit.contain, // keeps aspect ratio
                      child: Image.asset('assets/logo.png'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Theme.of(context).textTheme.titleMediumText(
                    AppLocalizations.of(context)!.signInText,
                  ),
                  const SizedBox(height: 8),
                  Theme.of(context).textTheme.bodyMediumText(
                    AppLocalizations.of(context)!.signInSubText,
                    style: TextTheme.of(context).bodySmall,
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: usernameController,
                    style: TextTheme.of(context).bodySmall,
                    decoration: InputDecoration(hintText: 'Username'),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: passwordController,
                    style: TextTheme.of(context).bodySmall,
                    obscureText: obscure,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      suffixIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: IconButton(
                          icon: Icon(
                            obscure
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                          ),
                          onPressed: () {
                            setState(() => obscure = !obscure);
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      child: Theme.of(context).textTheme.bodySmallText(
                        AppLocalizations.of(context)!.forgetPass,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              setState(() => isLoading = true);
                              if (_formKey.currentState!.validate()) {
                                final username = usernameController.text.trim();
                                final password = passwordController.text.trim();
                                if (username == testUser &&
                                    password == testPassword) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppLocalizations.of(
                                          context,
                                        )!.signInSuccess,
                                      ),
                                    ),
                                  );
                                  delaySecond(2, () {
                                    if (!mounted) return;
                                    Navigator.pushReplacement(
                                      context,
                                      PageRouteBuilder(
                                        transitionDuration: const Duration(
                                          milliseconds: 600,
                                        ),
                                        pageBuilder: (_, animation, _) =>
                                            const LanguageSelector(),
                                        transitionsBuilder:
                                            (_, animation, _, child) {
                                              final fadeOut =
                                                  Tween<double>(
                                                    begin: 1,
                                                    end: 0,
                                                  ).animate(
                                                    CurvedAnimation(
                                                      parent: animation,
                                                      curve: const Interval(
                                                        0.0,
                                                        0.5,
                                                      ),
                                                    ),
                                                  );

                                              final fadeIn =
                                                  Tween<double>(
                                                    begin: 0,
                                                    end: 1,
                                                  ).animate(
                                                    CurvedAnimation(
                                                      parent: animation,
                                                      curve: const Interval(
                                                        0.5,
                                                        1.0,
                                                      ),
                                                    ),
                                                  );

                                              return Stack(
                                                children: [
                                                  FadeTransition(
                                                    opacity: fadeOut,
                                                    child: Container(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  FadeTransition(
                                                    opacity: fadeIn,
                                                    child: child,
                                                  ),
                                                ],
                                              );
                                            },
                                      ),
                                    );
                                  });
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppLocalizations.of(
                                          context,
                                        )!.signInFailed,
                                      ),
                                    ),
                                  );
                                }
                              }
                              if (mounted) {
                                setState(() => isLoading = false);
                              }
                            },
                      child: Theme.of(context).textTheme.bodyMediumText(
                        AppLocalizations.of(context)!.signInText,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Theme.of(context).textTheme.bodyMediumText(
                    'Or',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Note: In a real app, use asset images instead of network for better performance
                        Image.asset('assets/googleLogo.png', height: 24),
                        SizedBox(width: 16),
                        Theme.of(context).textTheme.bodyMediumText(
                          AppLocalizations.of(context)!.signInGoogle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/FaceLogo.png', height: 24),
                        SizedBox(width: 16),
                        Theme.of(context).textTheme.bodyMediumText(
                          AppLocalizations.of(context)!.signInFace,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Theme.of(context).textTheme.bodyMediumText(
                        AppLocalizations.of(context)!.dontHaveAcc,
                        style: TextStyle(color: Colors.grey),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, _) =>
                                  SignUpScreen(),
                              transitionsBuilder:
                                  (context, animation, _, child) {
                                    final tween = Tween(
                                      begin: const Offset(1, 0),
                                      end: Offset.zero,
                                    ).chain(CurveTween(curve: Curves.easeOut));

                                    return SlideTransition(
                                      position: animation.drive(tween),
                                      child: child,
                                    );
                                  },
                              transitionDuration: Duration(milliseconds: 500),
                            ),
                          );
                        },
                        child: Theme.of(context).textTheme.bodyMediumText(
                          AppLocalizations.of(context)!.signUpText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
