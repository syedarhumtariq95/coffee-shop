import '../../../configs/images/images_path.dart';
import '../../../configs/texts/texts.dart';

class LanguageModel {
  String name;
  final String langCode;
  final String imagePath;
  final LangDirection? langDirection;

  LanguageModel({
    required this.name,
    required this.langCode,
    required this.imagePath,
    this.langDirection = LangDirection.ltr,
  });

  static String getName(LanguageModel model) {
    switch (model.langCode) {
      case 'ur':
        return CustomTexts.urdu;
      case 'en':
        return CustomTexts.english;
      case 'hi':
        return CustomTexts.hindi;
      case 'de':
        return CustomTexts.german;
      case 'es':
        return CustomTexts.spanish;
      case 'fr':
        return CustomTexts.french;
      case 'ar':
        return CustomTexts.arabic;
      case 'pt':
        return CustomTexts.portuguese;
      case 'he':
        return CustomTexts.hebrew;
      default:
        return CustomTexts.english; // fallback
    }
  }

  static Map<String, LanguageModel> get languages => {
    'en': LanguageModel(
      name: CustomTexts.english,
      langCode: 'en',
      imagePath: CustomImagesPath.englishPath,
    ),
    'ur': LanguageModel(
      name: CustomTexts.urdu,
      langCode: 'ur',
      langDirection: LangDirection.rtl,
      imagePath: CustomImagesPath.urduPath,
    ),
    'hi': LanguageModel(
      name: CustomTexts.hindi,
      langCode: 'hi',
      imagePath: CustomImagesPath.hindiPath,
    ),
    'de': LanguageModel(
      name: CustomTexts.german,
      langCode: 'de',
      imagePath: CustomImagesPath.germanPath,
    ),
    'es': LanguageModel(
      name: CustomTexts.spanish,
      langCode: 'es',
      imagePath: CustomImagesPath.spanishPath,
    ),
    'fr': LanguageModel(
      name: CustomTexts.french,
      langCode: 'fr',
      imagePath: CustomImagesPath.frenchPath,
    ),
    'ar': LanguageModel(
      name: CustomTexts.arabic,
      langCode: 'ar',
      imagePath: CustomImagesPath.arabicPath,
      langDirection: LangDirection.rtl,
    ),
    'pt': LanguageModel(
      name: CustomTexts.portuguese,
      langCode: 'pt',
      imagePath: CustomImagesPath.portuguesePath,
    ),
    'he': LanguageModel(
      name: CustomTexts.hebrew,
      langCode: 'he',
      imagePath: CustomImagesPath.hebrewPath,
      langDirection: LangDirection.rtl,
    ),
  };
}

enum LangDirection { rtl, ltr }
