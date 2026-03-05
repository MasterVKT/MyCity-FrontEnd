import 'package:flutter/material.dart';

typedef CommentsGetter = List<String> Function();
typedef CommentSubmitter = void Function(String comment);

class CommentThread {
  const CommentThread._();

  static Future<void> openBottomSheet({
    required BuildContext context,
    required CommentsGetter getComments,
    required CommentSubmitter onSubmit,
    String title = 'Commentaires',
    String emptyText = 'Aucun commentaire pour le moment.',
  }) async {
    final controller = TextEditingController();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final comments = getComments();

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SizedBox(
                height: 430,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$title (${comments.length})',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: comments.isEmpty
                          ? Center(child: Text(emptyText))
                          : ListView.builder(
                              itemCount: comments.length,
                              itemBuilder: (context, index) {
                                return Card.outlined(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: ListTile(
                                    leading: const CircleAvatar(
                                      child: Icon(Icons.person_outline),
                                    ),
                                    title: const Text('Citoyen'),
                                    subtitle: Text(comments[index]),
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: controller,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Écrire un commentaire...',
                      ),
                    ),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: () {
                        final value = controller.text.trim();
                        if (value.isEmpty) {
                          return;
                        }
                        onSubmit(value);
                        controller.clear();
                        setModalState(() {});
                      },
                      child: const Text('Publier'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Widget actionButton({
    required int count,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.comment_outlined),
      label: Text('$count'),
    );
  }

  static Widget preview({
    required List<String> comments,
    String title = 'Derniers commentaires',
    int maxItems = 2,
  }) {
    if (comments.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        ...comments.take(maxItems).map(
              (comment) => Card.outlined(
                margin: const EdgeInsets.only(bottom: 6),
                child: ListTile(
                  dense: true,
                  leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                  title: const Text('Citoyen'),
                  subtitle: Text(comment),
                ),
              ),
            ),
      ],
    );
  }
}
