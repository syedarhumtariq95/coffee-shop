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

  /// No description provided for @exploreScan.
  ///
  /// In en, this message translates to:
  /// **'Explore, Scan and Eat Healthy!'**
  String get exploreScan;

  /// No description provided for @eatHealthy.
  ///
  /// In en, this message translates to:
  /// **'Eat Healthy and tasty food with us.'**
  String get eatHealthy;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started now'**
  String get getStarted;

  /// No description provided for @get.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get get;

  /// No description provided for @started.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get started;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get now;

  /// No description provided for @createAn.
  ///
  /// In en, this message translates to:
  /// **'Create an account or log in to explore about our app'**
  String get createAn;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @individual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get individual;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @dateOf.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOf;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @weSent.
  ///
  /// In en, this message translates to:
  /// **'we sent OTP to your'**
  String get weSent;

  /// No description provided for @resendOTP.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOTP;

  /// No description provided for @otpVerify.
  ///
  /// In en, this message translates to:
  /// **'OTP Verify'**
  String get otpVerify;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi!'**
  String get hi;

  /// No description provided for @iHope.
  ///
  /// In en, this message translates to:
  /// **'I hope you are well'**
  String get iHope;

  /// No description provided for @updateProfile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateProfile;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @healthyAnd.
  ///
  /// In en, this message translates to:
  /// **'Healthy and'**
  String get healthyAnd;

  /// No description provided for @delicious.
  ///
  /// In en, this message translates to:
  /// **'Delicious'**
  String get delicious;

  /// No description provided for @food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get food;

  /// No description provided for @lastResult.
  ///
  /// In en, this message translates to:
  /// **'Last Result'**
  String get lastResult;

  /// No description provided for @fresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get fresh;

  /// No description provided for @consumeSoon.
  ///
  /// In en, this message translates to:
  /// **'Consume Soon'**
  String get consumeSoon;

  /// No description provided for @notFresh.
  ///
  /// In en, this message translates to:
  /// **'Not Fresh'**
  String get notFresh;

  /// No description provided for @noStickerFound.
  ///
  /// In en, this message translates to:
  /// **'No Sticker Found'**
  String get noStickerFound;

  /// No description provided for @noSticker.
  ///
  /// In en, this message translates to:
  /// **'No Sticker'**
  String get noSticker;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFrom.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFrom;

  /// No description provided for @pleaseSet.
  ///
  /// In en, this message translates to:
  /// **'Please set the Sticker in the frame for the result'**
  String get pleaseSet;

  /// No description provided for @bestIf.
  ///
  /// In en, this message translates to:
  /// **'Best if consumed shortly'**
  String get bestIf;

  /// No description provided for @recommendedFor.
  ///
  /// In en, this message translates to:
  /// **'Recommended for consumption'**
  String get recommendedFor;

  /// No description provided for @notRecommended.
  ///
  /// In en, this message translates to:
  /// **'Not recommended for consumption'**
  String get notRecommended;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @youSelected.
  ///
  /// In en, this message translates to:
  /// **'You Selected'**
  String get youSelected;

  /// No description provided for @allLanguages.
  ///
  /// In en, this message translates to:
  /// **'All Languages'**
  String get allLanguages;

  /// No description provided for @foodResult.
  ///
  /// In en, this message translates to:
  /// **'Food result'**
  String get foodResult;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @urdu.
  ///
  /// In en, this message translates to:
  /// **'Urdu'**
  String get urdu;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @hebrew.
  ///
  /// In en, this message translates to:
  /// **'Hebrew'**
  String get hebrew;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search Coffee'**
  String get search;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @updateLanguage.
  ///
  /// In en, this message translates to:
  /// **'Update Language'**
  String get updateLanguage;

  /// No description provided for @areYou.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change the language of the app ?'**
  String get areYou;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @updateYour.
  ///
  /// In en, this message translates to:
  /// **'Update your profile'**
  String get updateYour;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @userGuide.
  ///
  /// In en, this message translates to:
  /// **'User guide ?'**
  String get userGuide;

  /// No description provided for @trustYour.
  ///
  /// In en, this message translates to:
  /// **'Trust your food'**
  String get trustYour;

  /// No description provided for @exploreScanAnd.
  ///
  /// In en, this message translates to:
  /// **'Explore, Scan and'**
  String get exploreScanAnd;

  /// No description provided for @eat.
  ///
  /// In en, this message translates to:
  /// **'Eat'**
  String get eat;

  /// No description provided for @healthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy!'**
  String get healthy;

  /// No description provided for @john.
  ///
  /// In en, this message translates to:
  /// **'John'**
  String get john;

  /// No description provided for @doe.
  ///
  /// In en, this message translates to:
  /// **'Doe'**
  String get doe;

  /// No description provided for @previousEye.
  ///
  /// In en, this message translates to:
  /// **'Previous eyeD'**
  String get previousEye;

  /// No description provided for @readings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get readings;

  /// No description provided for @fetchingData.
  ///
  /// In en, this message translates to:
  /// **'Fetching Data...'**
  String get fetchingData;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @guide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guide;

  /// No description provided for @iAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree this terms & Conditions'**
  String get iAgree;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background Upload'**
  String get background;

  /// No description provided for @imageUpload.
  ///
  /// In en, this message translates to:
  /// **'Image Upload'**
  String get imageUpload;

  /// No description provided for @imageUploadProgress.
  ///
  /// In en, this message translates to:
  /// **'Image Upload In Progress'**
  String get imageUploadProgress;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @viewResults.
  ///
  /// In en, this message translates to:
  /// **'View Results'**
  String get viewResults;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get opening;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get pleaseWait;

  /// No description provided for @pleaseEnterFirst.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get pleaseEnterFirst;

  /// No description provided for @pleaseEnterLast.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseEnterLast;

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'**********@gmail.com'**
  String get emailPlaceholder;

  /// No description provided for @pleaseEnterBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Please select your birth date'**
  String get pleaseEnterBirthDate;

  /// No description provided for @after.
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get after;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @howToScan.
  ///
  /// In en, this message translates to:
  /// **'How To Scan Food?'**
  String get howToScan;

  /// No description provided for @youCanClickAdd.
  ///
  /// In en, this message translates to:
  /// **'Step 1: you can click on add button in bottom navigation.'**
  String get youCanClickAdd;

  /// No description provided for @aPopup.
  ///
  /// In en, this message translates to:
  /// **'Step 2: A popup will appear, you can click on take photo button.'**
  String get aPopup;

  /// No description provided for @afterThisCamera.
  ///
  /// In en, this message translates to:
  /// **'Step 3: After this camera screen will be open so you can capture the picture and get the reading.'**
  String get afterThisCamera;

  /// No description provided for @howToCheck.
  ///
  /// In en, this message translates to:
  /// **'How To Check Previous eyeD Readings?'**
  String get howToCheck;

  /// No description provided for @youCanClickGallery.
  ///
  /// In en, this message translates to:
  /// **'Step 1: You can click on the gallery icon on a home page to go to the Previous eyeD Readings Page'**
  String get youCanClickGallery;

  /// No description provided for @howToUpdateProfile.
  ///
  /// In en, this message translates to:
  /// **'How To Update Profile?'**
  String get howToUpdateProfile;

  /// No description provided for @youCanClickUpdate.
  ///
  /// In en, this message translates to:
  /// **'Step 1: You can click on Update profile button on home page to come to the Update Profile Page'**
  String get youCanClickUpdate;

  /// No description provided for @nowUpdate.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Now Update profile page will appear you can update your profile here.'**
  String get nowUpdate;

  /// No description provided for @errorInitializing.
  ///
  /// In en, this message translates to:
  /// **'Error initializing camera: '**
  String get errorInitializing;

  /// No description provided for @imageCaptured.
  ///
  /// In en, this message translates to:
  /// **'Image captured successfully!'**
  String get imageCaptured;

  /// No description provided for @errorCapturing.
  ///
  /// In en, this message translates to:
  /// **'Error capturing image: '**
  String get errorCapturing;

  /// No description provided for @pleaseSetEyeD.
  ///
  /// In en, this message translates to:
  /// **'Please set the eyeD sticker in the frame for better results'**
  String get pleaseSetEyeD;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @eyeDSticker.
  ///
  /// In en, this message translates to:
  /// **'eyeD sticker'**
  String get eyeDSticker;

  /// No description provided for @toSee.
  ///
  /// In en, this message translates to:
  /// **'to see if your food is good'**
  String get toSee;

  /// No description provided for @fallInLove.
  ///
  /// In en, this message translates to:
  /// **'Fall in love with'**
  String get fallInLove;

  /// No description provided for @welomeToOur.
  ///
  /// In en, this message translates to:
  /// **'welcome to over cozy coffee corner, where'**
  String get welomeToOur;

  /// No description provided for @everycup.
  ///
  /// In en, this message translates to:
  /// **'every cup is a delightful for you.'**
  String get everycup;

  /// No description provided for @coffeeinblissful.
  ///
  /// In en, this message translates to:
  /// **'Coffee in Blissful'**
  String get coffeeinblissful;

  /// No description provided for @startedNow.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get startedNow;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @searchCoffee.
  ///
  /// In en, this message translates to:
  /// **'Search Coffee'**
  String get searchCoffee;

  /// No description provided for @detail.
  ///
  /// In en, this message translates to:
  /// **'Detail'**
  String get detail;

  /// No description provided for @caffemoche.
  ///
  /// In en, this message translates to:
  /// **'Caffe Mocha'**
  String get caffemoche;

  /// No description provided for @ice.
  ///
  /// In en, this message translates to:
  /// **'Ice/Hot'**
  String get ice;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'4.8'**
  String get number;

  /// No description provided for @numberr.
  ///
  /// In en, this message translates to:
  /// **'(230)'**
  String get numberr;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @prices.
  ///
  /// In en, this message translates to:
  /// **'\$ 4.53'**
  String get prices;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buy;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @deliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver'**
  String get deliver;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get pickup;

  /// No description provided for @deliveryaddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get deliveryaddress;

  /// No description provided for @ji.
  ///
  /// In en, this message translates to:
  /// **'JI. Kpg Sutoyo'**
  String get ji;

  /// No description provided for @kpg.
  ///
  /// In en, this message translates to:
  /// **'Kpg, Sutoyo No, 620, Bilzen, Tanjungbalai,'**
  String get kpg;

  /// No description provided for @editaddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get editaddress;

  /// No description provided for @addnote.
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get addnote;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment Summary'**
  String get payment;

  /// No description provided for @deliveryfee.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee'**
  String get deliveryfee;

  /// No description provided for @fees.
  ///
  /// In en, this message translates to:
  /// **'\$2.0'**
  String get fees;

  /// No description provided for @feess.
  ///
  /// In en, this message translates to:
  /// **'\$1.0'**
  String get feess;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash/Wallet'**
  String get cash;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'10 minutes left'**
  String get minutes;

  /// No description provided for @deliveryto.
  ///
  /// In en, this message translates to:
  /// **'Delivery to'**
  String get deliveryto;

  /// No description provided for @sutoyo.
  ///
  /// In en, this message translates to:
  /// **'JI, Kpg Sutoyo'**
  String get sutoyo;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered your order'**
  String get delivered;

  /// No description provided for @wewill.
  ///
  /// In en, this message translates to:
  /// **'we will deliver your goods to you in the shortes possible time.'**
  String get wewill;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'1 Discount is Applies'**
  String get discount;

  /// No description provided for @brooklyn.
  ///
  /// In en, this message translates to:
  /// **'Brooklyn Simmons'**
  String get brooklyn;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal Courier'**
  String get personal;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @cartempty.
  ///
  /// In en, this message translates to:
  /// **'Cart is Empty'**
  String get cartempty;

  /// No description provided for @favourite.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get favourite;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notification;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here'**
  String get text;

  /// No description provided for @delight.
  ///
  /// In en, this message translates to:
  /// **'Delight!'**
  String get delight;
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
