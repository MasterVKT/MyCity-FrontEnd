import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune_model.dart';
import 'commune_state.dart';

class CommuneSelectionPage extends StatelessWidget {
  const CommuneSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final communeState = context.watch<CommuneState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choisir votre commune'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sélectionnez la commune à utiliser dans l\'application.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            ...kAvailableCommunes.map(
              (commune) => Card.outlined(
                child: RadioListTile<CommuneId>(
                  value: commune.id,
                  groupValue: communeState.selectedCommune,
                  title: Text(commune.displayName),
                  onChanged: (value) async {
                    if (value == null) {
                      return;
                    }
                    await context.read<CommuneState>().setCommune(value);
                  },
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: communeState.selectedCommune == null
                  ? null
                  : () {
                      Navigator.pushReplacementNamed(context, '/');
                    },
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Continuer'),
            ),
          ],
        ),
      ),
    );
  }
}
