import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';
import 'messages.dart';

class AdminProcedure {
  final String id;
  final String title;
  final String service;
  final List<String> steps;
  final List<String> documents;
  final String recipientId;

  const AdminProcedure({
    required this.id,
    required this.title,
    required this.service,
    required this.steps,
    required this.documents,
    required this.recipientId,
  });
}

final Map<CommuneId, List<AdminProcedure>> kProceduresByCommune = {
  CommuneId.douala2e: const [
    AdminProcedure(
      id: 'proc_d2_1',
      title: 'Acte de naissance',
      service: 'État Civil',
      steps: [
        'Retirer le formulaire au guichet État Civil',
        'Déposer le dossier complet',
        'Suivre le traitement sous 72h',
      ],
      documents: ['Pièce d’identité', 'Certificat médical de naissance'],
      recipientId: 'ec_d2',
    ),
    AdminProcedure(
      id: 'proc_d2_2',
      title: 'Autorisation d’occupation temporaire',
      service: 'Urbanisme',
      steps: [
        'Demande écrite au service urbanisme',
        'Visite de conformité',
        'Retrait de l’autorisation',
      ],
      documents: ['Demande signée', 'Plan de localisation'],
      recipientId: 'ur_d2',
    ),
  ],
  CommuneId.douala5e: const [
    AdminProcedure(
      id: 'proc_d5_1',
      title: 'Permis de construire',
      service: 'Urbanisme',
      steps: [
        'Constituer le dossier technique',
        'Dépôt au guichet urbanisme',
        'Instruction et notification',
      ],
      documents: ['Titre foncier', 'Plan de masse', 'Pièce d’identité'],
      recipientId: 'ur_d5',
    ),
    AdminProcedure(
      id: 'proc_d5_2',
      title: 'Attestation de résidence',
      service: 'Affaires Sociales',
      steps: [
        'Retrait de la fiche de demande',
        'Validation quartier',
        'Signature et retrait en mairie',
      ],
      documents: ['CNI', 'Justificatif de domicile'],
      recipientId: 'as_d5',
    ),
  ],
};

class AdminProceduresPage extends StatefulWidget {
  const AdminProceduresPage({super.key});

  @override
  State<AdminProceduresPage> createState() => _AdminProceduresPageState();
}

class _AdminProceduresPageState extends State<AdminProceduresPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final procedures =
        kProceduresByCommune[communeId] ?? const <AdminProcedure>[];
    final filtered = procedures.where((procedure) {
      final q = _query.toLowerCase();
      return q.isEmpty ||
          procedure.title.toLowerCase().contains(q) ||
          procedure.service.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Guide des démarches')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher une démarche',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final procedure = filtered[index];
                return Card.outlined(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(procedure.title),
                    subtitle: Text(procedure.service),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AdminProcedureDetailPage(procedure: procedure),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AdminProcedureDetailPage extends StatelessWidget {
  final AdminProcedure procedure;

  const AdminProcedureDetailPage({super.key, required this.procedure});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(procedure.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              procedure.service,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Étapes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...procedure.steps.map((step) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text('• $step'),
                )),
            const SizedBox(height: 12),
            const Text(
              'Documents requis',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...procedure.documents.map((document) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text('• $document'),
                )),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                final communeId =
                    context.read<CommuneState>().selectedCommune ??
                        CommuneId.douala2e;
                final recipients =
                    kRecipientsByCommune[communeId] ?? const <Recipient>[];
                Recipient? preselected;
                for (final recipient in recipients) {
                  if (recipient.id == procedure.recipientId) {
                    preselected = recipient;
                    break;
                  }
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ComposeMessagePage(preselectedRecipient: preselected),
                  ),
                );
              },
              icon: const Icon(Icons.message_outlined),
              label: const Text('Contacter le service'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
