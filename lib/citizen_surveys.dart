import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'comment_state.dart';
import 'commune/commune_model.dart';
import 'shared/comment_thread.dart';

final Map<String, List<String>> _seedCommentsBySurveyId = {
  'survey_d2_1': [
    'Le parc doit inclure une aire de jeux sécurisée.',
  ],
  'survey_d2_2': [
    'Il faut surtout améliorer les horaires de bus.',
  ],
  'survey_d5_1': [
    'La priorité doit être donnée aux zones les plus dégradées.',
  ],
  'survey_d5_2': [
    'Les notifications SMS aideraient beaucoup.',
  ],
};

class SurveyOption {
  final String id;
  final String label;
  int votes;

  SurveyOption({required this.id, required this.label, this.votes = 0});
}

class Survey {
  final String id;
  final String title;
  final String description;
  final DateTime endDate;
  final List<SurveyOption> options;

  Survey({
    required this.id,
    required this.title,
    required this.description,
    required this.endDate,
    required this.options,
  });

  int get totalVotes => options.fold(0, (sum, option) => sum + option.votes);
  bool get isClosed => endDate.isBefore(DateTime.now());
}

class CitizenSurveysPage extends StatelessWidget {
  const CitizenSurveysPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sondages citoyens'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Consumer<SurveyState>(
        builder: (context, surveyState, child) {
          final active =
              surveyState.surveys.where((survey) => !survey.isClosed).toList();
          final closed =
              surveyState.surveys.where((survey) => survey.isClosed).toList();

          if (surveyState.surveys.isEmpty) {
            return const Center(
                child: Text('Aucun sondage disponible pour le moment.'));
          }

          return ListView(
            children: [
              if (active.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 12, 4),
                  child: Text(
                    'Sondages actifs',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                ...active.map((survey) => SurveyCard(survey: survey)),
              ],
              if (closed.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 12, 4),
                  child: Text(
                    'Sondages clôturés',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                ...closed.map((survey) => SurveyCard(survey: survey)),
              ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SurveyResultsPage()),
          );
        },
        tooltip: 'Voir les résultats des sondages',
        child: const Icon(Icons.poll),
      ),
    );
  }
}

class SurveyCard extends StatelessWidget {
  final Survey survey;

  const SurveyCard({super.key, required this.survey});

  @override
  Widget build(BuildContext context) {
    final surveyState = context.watch<SurveyState>();
    final hasVoted = surveyState.hasVoted(survey.id);

    return Card.outlined(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => SurveyDetailPage(survey: survey)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                survey.title,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(survey.description),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                      'Fin: ${survey.endDate.day}/${survey.endDate.month}/${survey.endDate.year}'),
                  Icon(
                    hasVoted ? Icons.check_circle : Icons.how_to_vote,
                    color: hasVoted ? Colors.green : Colors.blue,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SurveyDetailPage extends StatefulWidget {
  final Survey survey;

  const SurveyDetailPage({super.key, required this.survey});

  @override
  State<SurveyDetailPage> createState() => _SurveyDetailPageState();
}

class _SurveyDetailPageState extends State<SurveyDetailPage> {
  String? _selectedOptionId;

  void _openCommentsSheet() {
    CommentThread.openBottomSheet(
      context: context,
      title: 'Discussion citoyenne',
      getComments: () {
        return context.read<CommentState>().getComments(
              widget.survey.id,
              seedComments: _seedCommentsBySurveyId[widget.survey.id] ??
                  const <String>[],
            );
      },
      onSubmit: (value) async {
        await context.read<CommentState>().addComment(widget.survey.id, value);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final surveyState = context.watch<SurveyState>();
    final alreadyVoted = surveyState.hasVoted(widget.survey.id);
    final selected = surveyState.getSelectedOptionId(widget.survey.id);
      final comments = context.watch<CommentState>().getComments(
        widget.survey.id,
        seedComments:
        _seedCommentsBySurveyId[widget.survey.id] ?? const <String>[],
      );

    return Scaffold(
      appBar: AppBar(title: Text(widget.survey.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.survey.description,
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            ...widget.survey.options.map(
              (option) => RadioListTile<String>(
                title: Text(option.label),
                value: option.id,
                groupValue: alreadyVoted ? selected : _selectedOptionId,
                onChanged: alreadyVoted || widget.survey.isClosed
                    ? null
                    : (value) {
                        setState(() {
                          _selectedOptionId = value;
                        });
                      },
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                CommentThread.actionButton(
                  count: comments.length,
                  onPressed: _openCommentsSheet,
                ),
              ],
            ),
            if (comments.isNotEmpty) ...[
              const SizedBox(height: 8),
              CommentThread.preview(comments: comments),
            ],
            const Spacer(),
            if (alreadyVoted)
              const Text(
                'Vous avez déjà voté pour ce sondage.',
                style: TextStyle(color: Colors.green),
              ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: alreadyVoted || widget.survey.isClosed
                  ? null
                  : () {
                      if (_selectedOptionId == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'Sélectionnez une option avant de voter.')),
                        );
                        return;
                      }

                      final ok = surveyState.voteSurvey(
                        widget.survey.id,
                        _selectedOptionId!,
                      );

                      if (!ok) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Vote déjà enregistré.')),
                        );
                        return;
                      }

                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Vote enregistré'),
                          content: const Text(
                              'Merci pour votre participation citoyenne.'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50)),
              child: const Text('Voter'),
            ),
          ],
        ),
      ),
    );
  }
}

class SurveyResultsPage extends StatelessWidget {
  const SurveyResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final surveys = context.watch<SurveyState>().surveys;

    return Scaffold(
      appBar: AppBar(title: const Text('Résultats des sondages')),
      body: ListView(
        children: surveys.map((survey) {
          final total = survey.totalVotes;
          return Card.outlined(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    survey.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...survey.options.map((option) {
                    final pct = total == 0 ? 0.0 : (option.votes / total) * 100;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              '${option.label} • ${pct.toStringAsFixed(1)}% (${option.votes})'),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                              value: total == 0 ? 0 : option.votes / total),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class SurveyState extends ChangeNotifier {
  CommuneId? _currentCommune;
  List<Survey> _surveys = [];

  final Map<CommuneId, List<Survey>> _surveysByCommune = {
    CommuneId.douala2e: [
      Survey(
        id: 'survey_d2_1',
        title: 'Aménagement du parc central',
        description:
            'Donnez votre avis sur les futures installations du parc central de Douala 2e.',
        endDate: DateTime.now().add(const Duration(days: 30)),
        options: [
          SurveyOption(
              id: 'yes_playground', label: 'Oui, aire de jeux en priorité'),
          SurveyOption(
              id: 'yes_fitness', label: 'Oui, espace fitness en plein air'),
          SurveyOption(id: 'yes_green', label: 'Oui, plus d’espaces verts'),
        ],
      ),
      Survey(
        id: 'survey_d2_2',
        title: 'Transports en commun',
        description:
            'Aidez-nous à améliorer le réseau de transports de Douala 2e.',
        endDate: DateTime.now().add(const Duration(days: 15)),
        options: [
          SurveyOption(
              id: 'new_lines', label: 'Ajouter de nouvelles lignes de bus'),
          SurveyOption(
              id: 'better_hours', label: 'Améliorer les horaires actuels'),
          SurveyOption(id: 'ticketing', label: 'Digitaliser la billetterie'),
        ],
      ),
    ],
    CommuneId.douala5e: [
      Survey(
        id: 'survey_d5_1',
        title: 'Priorités de voirie à Douala 5e',
        description:
            'Aidez la mairie à prioriser les travaux de réhabilitation routière.',
        endDate: DateTime.now().add(const Duration(days: 21)),
        options: [
          SurveyOption(id: 'pk10_pk12', label: 'PK10–PK12 en priorité'),
          SurveyOption(
              id: 'lighting', label: 'Éclairage public des axes secondaires'),
          SurveyOption(
              id: 'drainage',
              label: 'Drains et caniveaux avant la saison des pluies'),
        ],
      ),
      Survey(
        id: 'survey_d5_2',
        title: 'Services de proximité',
        description: 'Votre retour sur la qualité des services municipaux.',
        endDate: DateTime.now().add(const Duration(days: 18)),
        options: [
          SurveyOption(id: 'mobile_desk', label: 'Guichet mobile par quartier'),
          SurveyOption(
              id: 'sms_info', label: 'Notifications SMS en plus de l’app'),
          SurveyOption(
              id: 'more_hours', label: 'Élargir les horaires de guichet'),
        ],
      ),
    ],
  };

  final Map<CommuneId, Map<String, String>> _userVotesByCommune = {
    CommuneId.douala2e: {},
    CommuneId.douala5e: {},
  };

  final Map<CommuneId, Map<String, List<String>>> _commentsByCommune = {
    CommuneId.douala2e: {
      'survey_d2_1': [
        'Le parc doit inclure une aire de jeux sécurisée.',
      ],
      'survey_d2_2': [
        'Il faut surtout améliorer les horaires de bus.',
      ],
    },
    CommuneId.douala5e: {
      'survey_d5_1': [
        'La priorité doit être donnée aux zones les plus dégradées.',
      ],
      'survey_d5_2': [
        'Les notifications SMS aideraient beaucoup.',
      ],
    },
  };

  SurveyState() {
    loadSurveysForCommune(CommuneId.douala2e);
  }

  List<Survey> get surveys => _surveys;

  void loadSurveysForCommune(CommuneId? communeId) {
    if (_currentCommune == communeId) {
      return;
    }

    _currentCommune = communeId;
    final effectiveCommune = communeId ?? CommuneId.douala2e;
    _surveys = _surveysByCommune[effectiveCommune] ?? <Survey>[];
    notifyListeners();
  }

  bool hasVoted(String surveyId) {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    return _userVotesByCommune[effectiveCommune]!.containsKey(surveyId);
  }

  String? getSelectedOptionId(String surveyId) {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    return _userVotesByCommune[effectiveCommune]![surveyId];
  }

  bool voteSurvey(String surveyId, String optionId) {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    if (_userVotesByCommune[effectiveCommune]!.containsKey(surveyId)) {
      return false;
    }

    final surveyIndex = _surveys.indexWhere((survey) => survey.id == surveyId);
    if (surveyIndex == -1) {
      return false;
    }

    final optionIndex = _surveys[surveyIndex]
        .options
        .indexWhere((option) => option.id == optionId);
    if (optionIndex == -1) {
      return false;
    }

    _surveys[surveyIndex].options[optionIndex].votes += 1;
    _userVotesByCommune[effectiveCommune]![surveyId] = optionId;
    notifyListeners();
    return true;
  }

  int get participatedCount {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    return _userVotesByCommune[effectiveCommune]!.length;
  }

  int get unvotedCount {
    return _surveys
        .where((survey) => !hasVoted(survey.id) && !survey.isClosed)
        .length;
  }

  List<String> getComments(String surveyId) {
    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    return List<String>.from(
      _commentsByCommune[effectiveCommune]?[surveyId] ?? <String>[],
    );
  }

  void addComment(String surveyId, String comment) {
    final value = comment.trim();
    if (value.isEmpty) {
      return;
    }

    final effectiveCommune = _currentCommune ?? CommuneId.douala2e;
    _commentsByCommune.putIfAbsent(effectiveCommune, () => {});
    _commentsByCommune[effectiveCommune]!
        .putIfAbsent(surveyId, () => <String>[])
        .insert(0, value);
    notifyListeners();
  }
}
