import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @onBoardingButtonText.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Start'**
  String get onBoardingButtonText;

  /// No description provided for @onBoardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn Javanese the Fun Way'**
  String get onBoardingTitle;

  /// No description provided for @onBoardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your progress as you grow more confident in recognizing and understanding Javanese.'**
  String get onBoardingSubtitle;

  /// No description provided for @signInText.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get signInText;

  /// No description provided for @signInSubText.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start your journey!'**
  String get signInSubText;

  /// No description provided for @signInGoogle.
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get signInGoogle;

  /// No description provided for @signInFace.
  ///
  /// In en, this message translates to:
  /// **'Login with Facebook'**
  String get signInFace;

  /// No description provided for @signInSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login successfully'**
  String get signInSuccess;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Invalid username or password'**
  String get signInFailed;

  /// No description provided for @signUpText.
  ///
  /// In en, this message translates to:
  /// **'Join Us'**
  String get signUpText;

  /// No description provided for @signUpSubText.
  ///
  /// In en, this message translates to:
  /// **'Learn, grow, and explore with us'**
  String get signUpSubText;

  /// No description provided for @signUpGoogle.
  ///
  /// In en, this message translates to:
  /// **'Join with Google'**
  String get signUpGoogle;

  /// No description provided for @signUpFace.
  ///
  /// In en, this message translates to:
  /// **'Join with Facebook'**
  String get signUpFace;

  /// No description provided for @forgetPass.
  ///
  /// In en, this message translates to:
  /// **'Forget Password?'**
  String get forgetPass;

  /// No description provided for @dontHaveAcc.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have account? '**
  String get dontHaveAcc;

  /// No description provided for @haveAcc.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get haveAcc;

  /// No description provided for @pickYourJava.
  ///
  /// In en, this message translates to:
  /// **'Pick Your Java\nProvince'**
  String get pickYourJava;

  /// No description provided for @eastJava.
  ///
  /// In en, this message translates to:
  /// **'East Java'**
  String get eastJava;

  /// No description provided for @centralJava.
  ///
  /// In en, this message translates to:
  /// **'Central Java'**
  String get centralJava;

  /// No description provided for @westJava.
  ///
  /// In en, this message translates to:
  /// **'West Java'**
  String get westJava;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
