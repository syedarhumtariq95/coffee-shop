part of 'translation_bloc.dart';

@immutable
sealed class TranslationState {}

final class TranslationInitial extends TranslationState {}

final class LocaleUpdated extends TranslationState {
  final LanguageModel languageModel;

  LocaleUpdated({required this.languageModel});
}
