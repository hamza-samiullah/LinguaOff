import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'translation_provider.dart';
import 'widgets/banner_ad_widget.dart';
import 'widgets/language_selector.dart';
import 'history_screen.dart';
import 'model_manager_screen.dart';

class TranslationScreen extends ConsumerStatefulWidget {
  const TranslationScreen({super.key});

  @override
  ConsumerState<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends ConsumerState<TranslationScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(translationProvider);
    final notifier = ref.read(translationProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('LinguaOff'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ModelManagerScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                LanguageSelector(
                  sourceLanguage: state.sourceLanguage,
                  targetLanguage: state.targetLanguage,
                  onSourceChanged: notifier.setSourceLanguage,
                  onTargetChanged: notifier.setTargetLanguage,
                  onSwap: notifier.swapLanguages,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Enter text to translate',
                    border: OutlineInputBorder(),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _controller.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _controller.text.isEmpty
                            ? null
                            : () => notifier.translate(_controller.text),
                        icon: const Icon(Icons.translate),
                        label: const Text('Translate'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: _controller.text.isEmpty
                          ? null
                          : () => notifier.detectAndTranslate(_controller.text),
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text('Auto'),
                    ),
                  ],
                ),
                if (state.isLoading) ...[
                  const SizedBox(height: 16),
                  const Center(child: CircularProgressIndicator()),
                ],
                if (state.error != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: Colors.red.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(state.error!, style: TextStyle(color: Colors.red)),
                    ),
                  ),
                ],
                if (state.translatedText.isNotEmpty && !state.isLoading) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Translation', style: Theme.of(context).textTheme.titleMedium),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.copy),
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: state.translatedText));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Copied to clipboard')),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.share),
                                    onPressed: () {
                                      Share.share(state.translatedText);
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.volume_up),
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(state.translatedText, style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const BannerAdWidget(),
        ],
      ),
    );
  }
}
