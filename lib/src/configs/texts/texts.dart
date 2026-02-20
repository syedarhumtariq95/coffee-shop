import '../../../l10n/app_localizations.dart';
import '../dependency_injection/dependency_injection.dart';
import '../dependency_injection/navigation_service.dart';

class CustomTexts {
  static AppLocalizations get _locale =>
      AppLocalizations.of(DI.i<NavigationService>().getContext()!)!;

  /// Onboarding Screen
  static String get exploreScan => _locale.exploreScan;

  static String get eatHealthy => _locale.eatHealthy;

  /// Auth Screen
  static String get getStarted => _locale.getStarted;

  static String get get => _locale.get;

  static String get started => _locale.started;

  static String get now => _locale.now;

  static String get createAn => _locale.createAn;

  static String get business => _locale.business;

  static String get individual => _locale.individual;

  static String get firstName => _locale.firstName;

  static String get lastName => _locale.lastName;

  static String get email => _locale.email;

  static String get dateOf => _locale.dateOf;

  static String get phoneNumber => _locale.phoneNumber;

  static String get register => _locale.register;

  /// Otp Verification Screen
  static String get otpVerification => _locale.otpVerification;

  static String get otp => _locale.otp;

  static String get verification => _locale.verification;

  static String get weSent => _locale.weSent;

  static String get resendOTP => _locale.resendOTP;

  static String get otpVerify => _locale.otpVerify;

  /// Settings Screen
  static String get hi => _locale.hi;

  static String get iHope => _locale.iHope;

  static String get updateProfile => _locale.updateProfile;

  static String get languages => _locale.languages;

  /// Gallery Screen
  static String get healthyAnd => _locale.healthyAnd;

  static String get delicious => _locale.delicious;

  static String get food => _locale.food;

  static String get lastResult => _locale.lastResult;

  static String get fresh => _locale.fresh;

  static String get recommendedFor => _locale.recommendedFor;

  static String get consumeSoon => _locale.consumeSoon;

  static String get bestIf => _locale.bestIf;

  static String get noSticker => _locale.noSticker;

  static String get noStickerFound => _locale.noStickerFound;

  static String get notFresh => _locale.notFresh;

  static String get notRecommended => _locale.notRecommended;

  /// Details Screen
  static String get foodResult => _locale.foodResult;

  ///Camera Screen
  static String get takePhoto => _locale.takePhoto;

  static String get chooseFrom => _locale.chooseFrom;

  /// Language Screen
  static String get youSelected => _locale.youSelected;

  static String get allLanguages => _locale.allLanguages;

  static String get arabic => _locale.arabic;

  static String get english => _locale.english;

  static String get hindi => _locale.hindi;

  static String get spanish => _locale.spanish;

  static String get german => _locale.german;

  static String get urdu => _locale.urdu;

  static String get french => _locale.french;

  static String get hebrew => _locale.hebrew;

  static String get portuguese => _locale.portuguese;

  static String get search => _locale.search;

  static String get save => _locale.save;

  static String get confirm => _locale.confirm;

  static String get areYou => _locale.areYou;

  static String get updateLanguage => _locale.updateLanguage;

  static String get language => _locale.language;

  static String get update => _locale.update;

  static String get profile => _locale.profile;

  static String get updateYour => _locale.updateYour;

  static String get userGuide => _locale.userGuide;

  static String get user => _locale.user;

  static String get guide => _locale.guide;

  static String get trustYour => _locale.trustYour;

  static String get exploreScanAnd => _locale.exploreScanAnd;

  static String get healthy => _locale.healthy;

  static String get eat => _locale.eat;

  static String get john => _locale.john;

  static String get doe => _locale.doe;

  static String get previousEye => _locale.previousEye;

  static String get readings => _locale.readings;

  static String get fetchingData => _locale.fetchingData;

  static String get iAgree => _locale.iAgree;

  static String get noResults => _locale.noResults;

  static String get background => _locale.background;

  static String get imageUpload => _locale.imageUpload;

  static String get imageUploadProgress => _locale.imageUploadProgress;

  static String get close => _locale.close;

  static String get viewResults => _locale.viewResults;

  static String get opening => _locale.opening;

  static String get camera => _locale.camera;

  static String get gallery => _locale.gallery;

  static String get pleaseWait => _locale.pleaseWait;

  static String get pleaseEnterFirst => _locale.pleaseEnterFirst;

  static String get pleaseEnterLast => _locale.pleaseEnterLast;

  static String get emailPlaceholder => _locale.emailPlaceholder;

  static String get pleaseEnterBirthDate => _locale.pleaseEnterBirthDate;

  static String get after => _locale.after;

  static String get seconds => _locale.seconds;

  static String get howToScan => _locale.howToScan;

  static String get youCanClickAdd => _locale.youCanClickAdd;

  static String get aPopup => _locale.aPopup;

  static String get afterThisCamera => _locale.afterThisCamera;

  static String get howToCheck => _locale.howToCheck;

  static String get youCanClickGallery => _locale.youCanClickGallery;

  static String get howToUpdateProfile => _locale.howToUpdateProfile;

  static String get youCanClickUpdate => _locale.youCanClickUpdate;

  static String get nowUpdate => _locale.nowUpdate;

  static String get errorInitializing => _locale.errorInitializing;

  static String get imageCaptured => _locale.imageCaptured;

  static String get errorCapturing => _locale.errorCapturing;

  static String get pleaseSetEyeD => _locale.pleaseSetEyeD;

  static String get scan => _locale.scan;

  static String get toSee => _locale.toSee;

  static String get eyeDSticker => _locale.eyeDSticker;

  /// coffee
  static String get fallInLove => _locale.fallInLove;
  static String get welomeToOur => _locale.welomeToOur;
  static String get coffeeinblissful => _locale.coffeeinblissful;
  static String get delight => _locale.delight;
  static String get everycup => _locale.everycup;
  static String get startedNow => _locale.startedNow;
  static String get location => _locale.location;
  static String get selectLocation => _locale.selectLocation;
  static String get searchCoffee => _locale.searchCoffee;
  static String get detail => _locale.detail;
  static String get caffemoche => _locale.caffemoche;
  static String get ice => _locale.ice;
  static String get number => _locale.number;
  static String get numberr => _locale.numberr;
  static String get description => _locale.description;
  static String get text => _locale.text;
  static String get size => _locale.size;
  static String get prices => _locale.prices;
  static String get price => _locale.price;
  static String get buy => _locale.buy;
  static String get order => _locale.order;
  static String get deliver => _locale.deliver;
  static String get pickup => _locale.pickup;
  static String get deliveryaddress => _locale.deliveryaddress;
  static String get ji => _locale.ji;
  static String get kpg => _locale.kpg;
  static String get editaddress => _locale.editaddress;
  static String get addnote => _locale.addnote;
  static String get discount => _locale.discount;
  static String get payment => _locale.payment;
  static String get deliveryfee => _locale.deliveryfee;
  static String get fees => _locale.fees;
  static String get feess => _locale.feess;
  static String get cash => _locale.cash;
  static String get minutes => _locale.minutes;
  static String get deliveryto => _locale.deliveryto;
  static String get sutoyo => _locale.sutoyo;
  static String get delivered => _locale.delivered;
  static String get wewill => _locale.wewill;
  static String get personal => _locale.personal;
  static String get brooklyn => _locale.brooklyn;
  static String get cart => _locale.cart;
  static String get cartempty => _locale.cartempty;
  static String get favourite => _locale.favourite;
  static String get notification => _locale.notification;
}
