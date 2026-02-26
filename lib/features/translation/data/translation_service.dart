import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';

class TranslationService {
  final _languageIdentifier = LanguageIdentifier(confidenceThreshold: 0.5);
  final Map<String, OnDeviceTranslator> _translators = {};

  Future<String> detectLanguage(String text) async {
    final result = await _languageIdentifier.identifyLanguage(text);
    return result;
  }

  Future<String> translate(String text, String sourceCode, String targetCode) async {
    final key = '${sourceCode}_$targetCode';
    
    if (!_translators.containsKey(key)) {
      _translators[key] = OnDeviceTranslator(
        sourceLanguage: TranslateLanguage.values.firstWhere((l) => l.bcpCode == sourceCode),
        targetLanguage: TranslateLanguage.values.firstWhere((l) => l.bcpCode == targetCode),
      );
    }

    return await _translators[key]!.translateText(text);
  }

  Future<bool> isModelDownloaded(String sourceCode, String targetCode) async {
    final modelManager = OnDeviceTranslatorModelManager();
    final source = TranslateLanguage.values.firstWhere((l) => l.bcpCode == sourceCode);
    final target = TranslateLanguage.values.firstWhere((l) => l.bcpCode == targetCode);
    
    final sourceDownloaded = await modelManager.isModelDownloaded(source.bcpCode);
    final targetDownloaded = await modelManager.isModelDownloaded(target.bcpCode);
    
    return sourceDownloaded && targetDownloaded;
  }

  Future<void> downloadModel(String languageCode) async {
    final modelManager = OnDeviceTranslatorModelManager();
    final language = TranslateLanguage.values.firstWhere((l) => l.bcpCode == languageCode);
    await modelManager.downloadModel(language.bcpCode);
  }

  Future<Set<String>> getDownloadedModels() async {
    final modelManager = OnDeviceTranslatorModelManager();
    final allLanguages = TranslateLanguage.values;
    final downloaded = <String>{};
    
    for (final lang in allLanguages) {
      if (await modelManager.isModelDownloaded(lang.bcpCode)) {
        downloaded.add(lang.bcpCode);
      }
    }
    
    return downloaded;
  }

  Future<void> deleteModel(String languageCode) async {
    final modelManager = OnDeviceTranslatorModelManager();
    await modelManager.deleteModel(languageCode);
  }

  void dispose() {
    _translators.values.forEach((t) => t.close());
    _translators.clear();
    _languageIdentifier.close();
  }
}
