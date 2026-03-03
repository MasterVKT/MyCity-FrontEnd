import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CitizenSurveysPage extends StatelessWidget {
  const CitizenSurveysPage({Key? key}) : super(key: key);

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
          if (surveyState.surveys.isEmpty) {
            return const Center(child: Text('Aucun sondage disponible pour le moment.'));
          }
          return ListView.builder(
            itemCount: surveyState.surveys.length,
            itemBuilder: (context, index) {
              return SurveyCard(survey: surveyState.surveys[index]);
            },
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
        child: const Icon(Icons.poll),
        tooltip: 'Voir les résultats des sondages',
      ),
    );
  }
}

class SurveyCard extends StatelessWidget {
  final Survey survey;

  const SurveyCard({Key? key, required this.survey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Color.fromARGB(179, 217, 217, 217),
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SurveyDetailPage(survey: survey)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                survey.title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(survey.description),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date limite: ${survey.endDate.day}/${survey.endDate.month}/${survey.endDate.year}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  Icon(
                    survey.isCompleted ? Icons.check_circle : Icons.arrow_forward,
                    color: survey.isCompleted ? Colors.green : Colors.blue,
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

  const SurveyDetailPage({Key? key, required this.survey}) : super(key: key);

  @override
  _SurveyDetailPageState createState() => _SurveyDetailPageState();
}

class _SurveyDetailPageState extends State<SurveyDetailPage> {
  Map<String, bool> _responses = {};

  @override
  void initState() {
    super.initState();
    for (var question in widget.survey.questions) {
      _responses[question] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.survey.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.survey.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ...widget.survey.questions.map((question) => _buildQuestionWidget(question)).toList(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitSurvey,
              child: const Text('Soumettre le sondage'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionWidget(String question) {
    return CheckboxListTile(
      title: Text(question),
      value: _responses[question],
      onChanged: (bool? value) {
        setState(() {
          _responses[question] = value ?? false;
        });
      },
    );
  }

  void _submitSurvey() {
    // Ici, vous implémenteriez la logique pour envoyer les réponses au serveur
    // Pour l'exemple, nous allons simplement afficher un dialogue de confirmation
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sondage soumis'),
          content: const Text('Merci d\'avoir participé à ce sondage !'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

class SurveyResultsPage extends StatelessWidget {
  const SurveyResultsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultats des sondages'),
      ),
      body: const Center(
        child: Text('Ici s\'afficheront les résultats des sondages terminés.'),
      ),
    );
  }
}

class Survey {
  final String id;
  final String title;
  final String description;
  final List<String> questions;
  final DateTime endDate;
  final bool isCompleted;

  Survey({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
    required this.endDate,
    this.isCompleted = false,
  });
}

class SurveyState extends ChangeNotifier {
  List<Survey> _surveys = [
    Survey(
      id: '1',
      title: 'Aménagement du parc central',
      description: 'Donnez votre avis sur les futures installations du parc central de Douala 2e.',
      questions: [
        'Êtes-vous favorable à l\'ajout d\'une aire de jeux pour enfants ?',
        'Pensez-vous qu\'un espace de fitness en plein air serait utile ?',
        'Souhaitez-vous voir plus d\'espaces verts dans le parc ?',
      ],
      endDate: DateTime.now().add(const Duration(days: 30)),
    ),
    Survey(
      id: '2',
      title: 'Transports en commun',
      description: 'Aidez-nous à améliorer le réseau de transports en commun de Douala 2e.',
      questions: [
        'Utilisez-vous régulièrement les transports en commun ?',
        'Pensez-vous que les horaires actuels sont adaptés à vos besoins ?',
        'Seriez-vous favorable à l\'ajout de nouvelles lignes de bus ?',
      ],
      endDate: DateTime.now().add(const Duration(days: 15)),
    ),
  ];

  List<Survey> get surveys => _surveys;

  void addSurvey(Survey survey) {
    _surveys.add(survey);
    notifyListeners();
  }

  void completeSurvey(String id) {
    final index = _surveys.indexWhere((survey) => survey.id == id);
    if (index != -1) {
      _surveys[index] = Survey(
        id: _surveys[index].id,
        title: _surveys[index].title,
        description: _surveys[index].description,
        questions: _surveys[index].questions,
        endDate: _surveys[index].endDate,
        isCompleted: true,
      );
      notifyListeners();
    }
  }
}