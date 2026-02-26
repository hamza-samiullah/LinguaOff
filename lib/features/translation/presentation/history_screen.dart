import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database_helper.dart';
import '../domain/translation.dart';

final historyProvider = FutureProvider<List<Translation>>((ref) async {
  return await DatabaseHelper.instance.getTranslations();
});

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Translation History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => _showClearDialog(context, ref),
          ),
        ],
      ),
      body: historyAsync.when(
        data: (translations) {
          if (translations.isEmpty) {
            return const Center(child: Text('No translation history'));
          }
          return ListView.builder(
            itemCount: translations.length,
            itemBuilder: (context, index) {
              final translation = translations[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  title: Text(translation.sourceText),
                  subtitle: Text(translation.translatedText),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          translation.isFavorite ? Icons.star : Icons.star_border,
                          color: translation.isFavorite ? Colors.amber : null,
                        ),
                        onPressed: () => _toggleFavorite(ref, translation),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: translation.translatedText));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Copied')),
                          );
                        },
                      ),
                    ],
                  ),
                  onLongPress: () => _showDeleteDialog(context, ref, translation),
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

  void _toggleFavorite(WidgetRef ref, Translation translation) async {
    await DatabaseHelper.instance.toggleFavorite(translation.id!, !translation.isFavorite);
    ref.invalidate(historyProvider);
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref, Translation translation) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Translation'),
        content: const Text('Remove this translation from history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await DatabaseHelper.instance.deleteTranslation(translation.id!);
              ref.invalidate(historyProvider);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showClearDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text('Delete all translation history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.invalidate(historyProvider);
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}
