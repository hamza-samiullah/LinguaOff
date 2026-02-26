import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/translation_service.dart';
import '../data/database_helper.dart';
import '../domain/translation.dart';
import 'widgets/interstitial_ad_manager.dart';

final translationServiceProvider = Provider((ref) => TranslationService());
final databaseProvider = Provider((ref) => DatabaseHelper.instance);

class TranslationState {
  final String sourceText;
  final String translatedText;
  final String sourceLanguage;
  final String targetLanguage;
  final bool isLoading;
  final String? error;

  TranslationState({
    this.sourceText = '',
    this.translatedText = '',
    this.sourceLanguage = 'en',
    this.targetLanguage = 'es',
    this.isLoading = false,
    this.error,
  });

  TranslationState copyWith({
    String? sourceText,
    String? translatedText,
    String? sourceLanguage,
    String? targetLanguage,
    bool? isLoading,
    String? error,
  }) {
    return TranslationState(
      sourceText: sourceText ?? this.sourceText,
      translatedText: translatedText ?? this.translatedText,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class TranslationNotifier extends StateNotifier<TranslationState> {
  final TranslationService _service;
  final DatabaseHelper _db;

  TranslationNotifier(this._service, this._db) : super(TranslationState());

  void setSourceLanguage(String code) {
    state = state.copyWith(sourceLanguage: code);
  }

  void setTargetLanguage(String code) {
    state = state.copyWith(targetLanguage: code);
  }

  void swapLanguages() {
    state = state.copyWith(
      sourceLanguage: state.targetLanguage,
      targetLanguage: state.sourceLanguage,
      sourceText: state.translatedText,
      translatedText: state.sourceText,
    );
  }

  Future<void> translate(String text) async {
    if (text.isEmpty) return;

    state = state.copyWith(isLoading: true, error: null, sourceText: text);

    try {
      final translated = await _service.translate(
        text,
        state.sourceLanguage,
        state.targetLanguage,
      );

      state = state.copyWith(translatedText: translated, isLoading: false);

      await _db.insertTranslation(Translation(
        sourceText: text,
        translatedText: translated,
        sourceLanguage: state.sourceLanguage,
        targetLanguage: state.targetLanguage,
        timestamp: DateTime.now(),
      ));

      InterstitialAdManager.instance.incrementTranslationCount();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> detectAndTranslate(String text) async {
    if (text.isEmpty) return;

    state = state.copyWith(isLoading: true, error: null, sourceText: text);

    try {
      final detected = await _service.detectLanguage(text);
      state = state.copyWith(sourceLanguage: detected);

      final translated = await _service.translate(
        text,
        detected,
        state.targetLanguage,
      );

      state = state.copyWith(translatedText: translated, isLoading: false);

      await _db.insertTranslation(Translation(
        sourceText: text,
        translatedText: translated,
        sourceLanguage: detected,
        targetLanguage: state.targetLanguage,
        timestamp: DateTime.now(),
      ));

      InterstitialAdManager.instance.incrementTranslationCount();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final translationProvider = StateNotifierProvider<TranslationNotifier, TranslationState>((ref) {
  return TranslationNotifier(
    ref.watch(translationServiceProvider),
    ref.watch(databaseProvider),
  );
});
