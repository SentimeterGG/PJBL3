// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onBoardingButtonText => 'Let\'s Start';

  @override
  String get onBoardingTitle => 'Learn Javanese the Fun Way';

  @override
  String get onBoardingSubtitle => 'Track your progress as you grow more confident in recognizing and understanding Javanese.';

  @override
  String get signInText => 'Login';

  @override
  String get signInSubText => 'Let\'s start your journey!';

  @override
  String get signInGoogle => 'Login with Google';

  @override
  String get signInFace => 'Login with Facebook';

  @override
  String get signInSuccess => 'Login successfully';

  @override
  String get signInFailed => 'Invalid username or password';

  @override
  String get signUpText => 'Join Us';

  @override
  String get signUpSubText => 'Learn, grow, and explore with us';

  @override
  String get signUpGoogle => 'Join with Google';

  @override
  String get signUpFace => 'Join with Facebook';

  @override
  String get forgetPass => 'Forget Password?';

  @override
  String get dontHaveAcc => 'Don\'t have account? ';

  @override
  String get haveAcc => 'Already have an account? ';

  @override
  String get pickYourJava => 'Pick Your Java\nProvince';

  @override
  String get eastJava => 'East Java';

  @override
  String get centralJava => 'Central Java';

  @override
  String get westJava => 'West Java';
}
