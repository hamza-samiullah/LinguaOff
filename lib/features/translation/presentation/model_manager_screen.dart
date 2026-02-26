import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/translation_provider.dart';

final downloadedModelsProvider = FutureProvider<Set<String>>((ref) async {
  return await ref.watch(translationServiceProvider).getDownloadedModels();
});

class ModelManagerScreen extends ConsumerWidget {
  const ModelManagerScreen({super.key});

  static const availableLanguages = {
    'en': 'English',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
    'it': 'Italian',
    'pt': 'Portuguese',
    'ru': 'Russian',
    'zh': 'Chinese',
    'ja': 'Japanese',
    'ko': 'Korean',
    'ar': 'Arabic',
    'hi': 'Hindi',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modelsAsync = ref.watch(downloadedModelsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Language Models'),
      ),
      body: modelsAsync.when(
        data: (downloadedModels) {
          return ListView.builder(
            itemCount: availableLanguages.length,
            itemBuilder: (context, index) {
              final entry = availableLanguages.entries.elementAt(index);
              final isDownloaded = downloadedModels.contains(entry.key);

              return ListTile(
                leading: Icon(
                  isDownloaded ? Icons.check_circle : Icons.download,
                  color: isDownloaded ? Colors.green : Colors.grey,
                ),
                title: Text(entry.value),
                subtitle: Text(isDownloaded ? 'Downloaded (~35MB)' : 'Not downloaded'),
                trailing: isDownloaded
                    ? IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteModel(context, ref, entry.key, entry.value),
                      )
                    : ElevatedButton(
                        onPressed: () => _downloadModel(context, ref, entry.key, entry.value),
                        child: const Text('Download'),
                      ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _downloadModel(BuildContext context, WidgetRef ref, String code, String name) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('Downloading $name'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('This may take a few minutes...'),
          ],
        ),
      ),
    );

    try {
      await ref.read(translationServiceProvider).downloadModel(code);
      ref.invalidate(downloadedModelsProvider);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$name downloaded successfully')),
      );
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Download failed: $e')),
      );
    }
  }

  void _deleteModel(BuildContext context, WidgetRef ref, String code, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete $name'),
        content: const Text('Remove this language model?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(translationServiceProvider).deleteModel(code);
              ref.invalidate(downloadedModelsProvider);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
