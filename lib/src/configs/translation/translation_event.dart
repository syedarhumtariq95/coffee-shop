part of 'translation_bloc.dart';

@immutable
sealed class TranslationEvent {}

class UpdateLocale extends TranslationEvent {
  final LanguageModel languageModel;

  UpdateLocale({required this.languageModel});
}
