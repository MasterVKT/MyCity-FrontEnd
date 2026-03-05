import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class DocumentTrackingPage extends StatefulWidget {
  final String? initialDocumentNumber;

  const DocumentTrackingPage({super.key, this.initialDocumentNumber});

  @override
  State<DocumentTrackingPage> createState() => _DocumentTrackingPageState();
}

class _DocumentTrackingPageState extends State<DocumentTrackingPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _documentNumberController = TextEditingController();
  bool _isLoading = false;
  DocumentStatus? _documentStatus;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialDocumentNumber;
    if (initial != null && initial.trim().isNotEmpty) {
      _documentNumberController.text = initial;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _trackDocument();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi de dossier'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Entrez le numéro de votre dossier pour suivre son état d\'avancement',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _documentNumberController,
                decoration: const InputDecoration(
                  labelText: 'Numéro du dossier',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.folder),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le numéro du dossier';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.search),
              label: const Text('Rechercher'),
              onPressed: _isLoading ? null : _trackDocument,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_documentStatus != null)
              _buildDocumentStatus(),
          ],
        ),
      ),
    );
  }

  void _trackDocument() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      // Simuler une requête API
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _isLoading = false;
          // Ceci est un exemple. Dans une vraie application, vous récupéreriez ces données depuis votre backend.
          _documentStatus = DocumentStatus(
            documentNumber: _documentNumberController.text,
            currentStatus: 'En cours de traitement',
            currentDepartment: 'Service Urbanisme',
            overallProgress: 75,
            timeline: [
              TimelineItem(
                department: 'Service Accueil',
                startDate: DateTime(2024, 7, 1),
                endDate: DateTime(2024, 7, 1),
                status: 'Terminé',
              ),
              TimelineItem(
                department: 'Service État Civil',
                startDate: DateTime(2024, 7, 2),
                endDate: DateTime(2024, 7, 5),
                status: 'Terminé',
              ),
              TimelineItem(
                department: 'Service Urbanisme',
                startDate: DateTime(2024, 7, 6),
                endDate: null,
                status: 'En cours',
              ),
            ],
          );
        });
      });
    }
  }

  Widget _buildDocumentStatus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          'Dossier n° ${_documentStatus!.documentNumber}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text('Statut actuel: ${_documentStatus!.currentStatus}'),
        Text('Service actuel: ${_documentStatus!.currentDepartment}'),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: _documentStatus!.overallProgress / 100,
          minHeight: 10,
        ),
        Text('Progression globale: ${_documentStatus!.overallProgress}%'),
        const SizedBox(height: 20),
        const Text(
          'Historique du traitement',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ..._documentStatus!.timeline.map((item) => _buildTimelineTile(item)),
      ],
    );
  }

  Widget _buildTimelineTile(TimelineItem item) {
    return TimelineTile(
      alignment: TimelineAlign.manual,
      lineXY: 0.1,
      isFirst: _documentStatus!.timeline.first == item,
      isLast: _documentStatus!.timeline.last == item,
      indicatorStyle: IndicatorStyle(
        width: 20,
        color: item.status == 'Terminé' ? Colors.green : Colors.orange,
      ),
      endChild: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.department, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('Début: ${_formatDate(item.startDate)}'),
            if (item.endDate != null)
              Text('Fin: ${_formatDate(item.endDate!)}')
            else
              const Text('Fin: En cours'),
            Text('Statut: ${item.status}'),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class DocumentStatus {
  final String documentNumber;
  final String currentStatus;
  final String currentDepartment;
  final int overallProgress;
  final List<TimelineItem> timeline;

  DocumentStatus({
    required this.documentNumber,
    required this.currentStatus,
    required this.currentDepartment,
    required this.overallProgress,
    required this.timeline,
  });
}

class TimelineItem {
  final String department;
  final DateTime startDate;
  final DateTime? endDate;
  final String status;

  TimelineItem({
    required this.department,
    required this.startDate,
    this.endDate,
    required this.status,
  });
}