import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';
import 'package:jawara/l10n/app_localizations.dart';
import 'package:jawara/signin.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<StatefulWidget> createState() => _SignUpScreen();
}

class _SignUpScreen extends State<SignUpScreen> {
  bool obscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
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
                AppLocalizations.of(context)!.signUpText,
              ),
              const SizedBox(height: 8),
              Theme.of(context).textTheme.bodyMediumText(
                AppLocalizations.of(context)!.signUpSubText,
                style: TextTheme.of(context).bodySmall,
              ),
              const SizedBox(height: 32),
              TextField(
                style: TextTheme.of(context).bodySmall,
                decoration: InputDecoration(hintText: 'Username'),
              ),
              const SizedBox(height: 16),
              TextField(
                style: TextTheme.of(context).bodySmall,
                decoration: InputDecoration(hintText: 'Email'),
              ),
              const SizedBox(height: 16),
              StatefulBuilder(
                builder: (context, setState) {
                  return TextField(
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
                  );
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {},
                  child: Theme.of(context).textTheme.bodyMediumText(
                    AppLocalizations.of(context)!.signUpText,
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
                      AppLocalizations.of(context)!.signUpGoogle,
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
                      AppLocalizations.of(context)!.signUpFace,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Theme.of(context).textTheme.bodyMediumText(
                    AppLocalizations.of(context)!.haveAcc,
                    style: TextStyle(color: Colors.grey),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, _) =>
                              SignInScreen(),
                          transitionsBuilder: (context, animation, _, child) {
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
                      AppLocalizations.of(context)!.signInText,
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
