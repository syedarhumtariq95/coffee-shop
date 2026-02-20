import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../ui/models/languages/language.dart';

part 'translation_event.dart';

part 'translation_state.dart';

class TranslationBloc extends Bloc<TranslationEvent, TranslationState> {
  TranslationBloc() : super(TranslationInitial()) {
    on<UpdateLocale>((event, emit) {
      emit(LocaleUpdated(languageModel: event.languageModel));
    });
  }
}
