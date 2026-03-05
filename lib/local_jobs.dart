import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:file_picker/file_picker.dart';

import 'comment_state.dart';
import 'commune/commune_model.dart';
import 'data/communes/commune_data_registry.dart';
import 'shared/comment_thread.dart';

class LocalJobsPage extends StatefulWidget {
  const LocalJobsPage({super.key});

  @override
  State<LocalJobsPage> createState() => _LocalJobsPageState();
}

class _LocalJobsPageState extends State<LocalJobsPage> {
  String _selectedCategory = 'Tous';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            _isSearching ? _buildSearchField() : const Text('Emplois locaux'),
        actions: [
          IconButton(
            icon: _isSearching
                ? const Icon(Icons.close)
                : const Icon(Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => _showStatisticsDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategorySelector(),
          Expanded(
            child: Consumer<JobState>(
              builder: (context, jobState, child) {
                final jobs = jobState.getFilteredJobs(
                    _selectedCategory, _searchController.text);
                return jobs.isEmpty
                    ? const Center(
                        child: Text('Aucune offre d\'emploi trouvée'))
                    : ListView.builder(
                        itemCount: jobs.length,
                        itemBuilder: (context, index) {
                          return JobCard(job: jobs[index]);
                        },
                      );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPostJobDialog(context),
        tooltip: 'Publier une offre d\'emploi',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: const InputDecoration(
        hintText: 'Rechercher un emploi',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
      ),
      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
      onChanged: (value) {
        setState(() {});
      },
    );
  }

  Widget _buildCategorySelector() {
    return Consumer<JobState>(
      builder: (context, jobState, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              'Tous',
              ...jobState.categories,
            ].map((category) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showStatisticsDialog(BuildContext context) {
    final jobState = Provider.of<JobState>(context, listen: false);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Statistiques des emplois'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  'Emplois trouvés via l\'application : ${jobState.jobsFound}'),
              const SizedBox(height: 8),
              Text(
                  'Taux de réussite : ${(jobState.jobsFound / jobState.totalApplications * 100).toStringAsFixed(2)}%'),
              const SizedBox(height: 8),
              Text(
                  'Offres actuellement actives : ${jobState.activeJobs.length}'),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Fermer'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showPostJobDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final contactEmailController = TextEditingController();
    final contactPhoneController = TextEditingController();
    String selectedCategory = 'Autre';
    DateTime? deadline;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Publier une offre d\'emploi'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration:
                      const InputDecoration(labelText: 'Titre du poste'),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
                TextField(
                  controller: contactEmailController,
                  decoration:
                      const InputDecoration(labelText: 'Email de contact'),
                ),
                TextField(
                  controller: contactPhoneController,
                  decoration:
                      const InputDecoration(labelText: 'Téléphone de contact'),
                ),
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  items: Provider.of<JobState>(context, listen: false)
                      .categories
                      .map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    selectedCategory = value!;
                  },
                  decoration: const InputDecoration(labelText: 'Catégorie'),
                ),
                ListTile(
                  title: Text(deadline == null
                      ? 'Choisir la date limite'
                      : 'Date limite: ${DateFormat('dd/MM/yyyy').format(deadline!)}'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().add(const Duration(days: 30)),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (date != null) {
                      deadline = date;
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Annuler'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Publier'),
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    descriptionController.text.isNotEmpty &&
                    deadline != null) {
                  Provider.of<JobState>(context, listen: false).addJob(
                    Job(
                      id: DateTime.now().toString(),
                      title: titleController.text,
                      description: descriptionController.text,
                      company: 'Votre entreprise',
                      location: 'Douala',
                      category: selectedCategory,
                      postedDate: DateTime.now(),
                      deadline: deadline!,
                      contactEmail: contactEmailController.text,
                      contactPhone: contactPhoneController.text,
                      logo:
                          'https://picsum.photos/200', // Image aléatoire de Picsum
                    ),
                  );
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Votre offre d\'emploi a été publiée avec succès')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }
}

class JobCard extends StatelessWidget {
  final Job job;

  const JobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final isExpired = job.deadline.isBefore(DateTime.now());
    return Card(
      surfaceTintColor: const Color.fromARGB(179, 217, 217, 217),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      color: const Color.fromARGB(255, 255, 255, 255),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(job.logo),
        ),
        title: Text(
          job.title,
          style: TextStyle(
            decoration: isExpired ? TextDecoration.lineThrough : null,
            color: isExpired ? Colors.grey : Colors.black,
          ),
        ),
        subtitle: Text('${job.company} • ${job.location}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(DateFormat('dd/MM/yyyy').format(job.postedDate)),
            Text(
              isExpired ? 'Expiré' : 'Actif',
              style: TextStyle(
                color: isExpired ? Colors.red : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => JobDetailPage(job: job),
            ),
          );
        },
      ),
    );
  }
}

final Map<String, List<String>> _seedCommentsByJobId = {
  'd5_j1': [
    'Offre intéressante, merci pour le partage.',
  ],
  'd5_j2': [
    'Les horaires de travail sont-ils flexibles ?',
  ],
};

List<String> _commentsForJob(Job job) {
  return List<String>.from(_seedCommentsByJobId[job.id] ?? <String>[]);
}

class JobDetailPage extends StatefulWidget {
  final Job job;

  const JobDetailPage({super.key, required this.job});

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  String? cvPath;
  String? coverLetterPath;

  void _openCommentsSheet() {
    CommentThread.openBottomSheet(
      context: context,
      getComments: () {
        return context.read<CommentState>().getComments(
              widget.job.id,
              seedComments: _commentsForJob(widget.job),
            );
      },
      onSubmit: (value) async {
        await context.read<CommentState>().addComment(widget.job.id, value);
        if (mounted) {
          setState(() {});
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isExpired = widget.job.deadline.isBefore(DateTime.now());
    final comments = context.watch<CommentState>().getComments(
          widget.job.id,
          seedComments: _commentsForJob(widget.job),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.job.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(widget.job.logo),
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.business, widget.job.company,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.location_on, widget.job.location),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.category, 'Catégorie: ${widget.job.category}'),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.date_range,
                'Publié le: ${DateFormat('dd/MM/yyyy').format(widget.job.postedDate)}'),
            _buildInfoRow(Icons.timer,
                'Date limite: ${DateFormat('dd/MM/yyyy').format(widget.job.deadline)}'),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.email, 'Email: ${widget.job.contactEmail}'),
            _buildInfoRow(Icons.phone, 'Téléphone: ${widget.job.contactPhone}'),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.description, 'Description:',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text(widget.job.description),
            ),
            const SizedBox(height: 14),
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
            const SizedBox(height: 24),
            if (!isExpired)
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.send),
                  label: const Text('Postuler'),
                  onPressed: () => _showApplicationDialog(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                  ),
                ),
              ),
            if (isExpired)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error_outline, color: Colors.red),
                      SizedBox(width: 8),
                      Text(
                        'Cette offre a expiré',
                        style: TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, {TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }

  void _showApplicationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Postuler'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    try {
                      FilePickerResult? result =
                          await FilePicker.platform.pickFiles();
                      if (result != null) {
                        setState(() {
                          cvPath = result.files.single.path;
                        });
                      }
                    } catch (e) {
                      debugPrint(
                          "Erreur lors de la sélection du fichier : $e");
                    }
                  },
                  child: const Text('Sélectionner CV (obligatoire)'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      FilePickerResult? result =
                          await FilePicker.platform.pickFiles();
                      if (result != null) {
                        setState(() {
                          coverLetterPath = result.files.single.path;
                        });
                      }
                    } catch (e) {
                      debugPrint(
                          "Erreur lors de la sélection du fichier : $e");
                    }
                  },
                  child: const Text(
                      'Sélectionner Lettre de motivation (optionnel)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Annuler'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Envoyer'),
              onPressed: () {
                if (cvPath != null) {
                  // Logique pour envoyer la candidature
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Votre candidature a été envoyée avec succès')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Veuillez sélectionner votre CV')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }
}

class Job {
  final String id;
  final String title;
  final String description;
  final String company;
  final String location;
  final String category;
  final DateTime postedDate;
  final DateTime deadline;
  final String contactEmail;
  final String contactPhone;
  final String logo;

  Job({
    required this.id,
    required this.title,
    required this.description,
    required this.company,
    required this.location,
    required this.category,
    required this.postedDate,
    required this.deadline,
    required this.contactEmail,
    required this.contactPhone,
    required this.logo,
  });
}

class JobPreferences {
  final List<String> preferredCategories;
  final String preferredLocation;

  JobPreferences(
      {required this.preferredCategories, required this.preferredLocation});
}

class JobState extends ChangeNotifier {
  CommuneId? _currentCommune;
  List<Job> _jobs = [];

  final List<Job> _defaultDouala2eJobs = [
    Job(
      id: '1',
      title: 'Développeur Flutter Senior',
      description:
          'Nous recherchons un développeur Flutter expérimenté pour rejoindre notre équipe dynamique à Douala. Vous travaillerez sur des projets innovants et passionnants.',
      company: 'TechInnovate Cameroun',
      location: 'Douala 2e, Bassa',
      category: 'Informatique',
      postedDate: DateTime.now().subtract(const Duration(days: 5)),
      deadline: DateTime.now().add(const Duration(days: 25)),
      contactEmail: 'recrutement@techinnovate.cm',
      contactPhone: '+237 655 123 456',
      logo:
          'https://images.unsplash.com/photo-1618477388954-7852f32655ec?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '2',
      title: 'Chef Cuisinier',
      description:
          'Restaurant renommé cherche un chef cuisinier créatif et passionné pour diriger notre cuisine. Expérience en cuisine camerounaise et internationale requise.',
      company: 'Le Gourmet de Douala',
      location: 'Douala 2e, Marché Mboppi',
      category: 'Restauration',
      postedDate: DateTime.now().subtract(const Duration(days: 10)),
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      contactEmail: 'careers@legourmetdedouala.com',
      contactPhone: '+237 699 876 543',
      logo:
          'https://images.unsplash.com/photo-1577219491135-ce391730fb2c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '3',
      title: 'Infirmier(ère) en Pédiatrie',
      description:
          'Hôpital central de Douala recherche un(e) infirmier(ère) spécialisé(e) en pédiatrie. Vous ferez partie d\'une équipe dévouée au bien-être des enfants.',
      company: 'Hôpital Central de Douala',
      location: 'Douala 2e, New Bell',
      category: 'Santé',
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
      deadline: DateTime.now().add(const Duration(days: 27)),
      contactEmail: 'recrutement@hcdouala.cm',
      contactPhone: '+237 677 889 900',
      logo:
          'https://images.unsplash.com/photo-1587351021759-3e566b3db3f9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '4',
      title: 'Professeur de Mathématiques',
      description:
          'Lycée recherche un professeur de mathématiques passionné pour enseigner aux élèves de la seconde à la terminale. Diplôme en mathématiques et expérience en enseignement requis.',
      company: 'Lycée Bilingue de Deido',
      location: 'Douala 2e, Hôtel de Ville',
      category: 'Éducation',
      postedDate: DateTime.now().subtract(const Duration(days: 15)),
      deadline: DateTime.now().add(const Duration(days: 15)),
      contactEmail: 'recrutement@lyceebilinguedeido.cm',
      contactPhone: '+237 633 445 566',
      logo:
          'https://images.unsplash.com/photo-1596496050827-8299e0220de1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '5',
      title: 'Responsable Marketing Digital',
      description:
          'Entreprise e-commerce en pleine croissance recherche un responsable marketing digital créatif et analytique pour développer notre présence en ligne.',
      company: 'DoualaShop',
      location: 'Douala 2e, Nkongmondo',
      category: 'Commerce',
      postedDate: DateTime.now().subtract(const Duration(days: 7)),
      deadline: DateTime.now().add(const Duration(days: 23)),
      contactEmail: 'jobs@doualashop.cm',
      contactPhone: '+237 655 778 899',
      logo:
          'https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '6',
      title: 'Ingénieur en Énergie Solaire',
      description:
          'Société spécialisée dans les énergies renouvelables cherche un ingénieur pour développer et mettre en œuvre des solutions d\'énergie solaire innovantes.',
      company: 'GreenEnergy Cameroun',
      location: 'Douala 2e, Bassa',
      category: 'Autre',
      postedDate: DateTime.now().subtract(const Duration(days: 20)),
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      contactEmail: 'recruitment@greenenergy.cm',
      contactPhone: '+237 699 001 122',
      logo:
          'https://images.unsplash.com/photo-1508514177221-188b1cf16e9d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '7',
      title: 'Gestionnaire de Projet IT',
      description:
          'Nous recherchons un gestionnaire de projet IT expérimenté pour superviser le développement et la mise en œuvre de solutions technologiques innovantes.',
      company: 'TechSolutions Cameroun',
      location: 'Douala 2e, New Bell',
      category: 'Informatique',
      postedDate: DateTime.now().subtract(const Duration(days: 8)),
      deadline: DateTime.now().add(const Duration(days: 22)),
      contactEmail: 'careers@techsolutions.cm',
      contactPhone: '+237 677 334 455',
      logo:
          'https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '8',
      title: 'Serveur / Serveuse',
      description:
          'Restaurant haut de gamme recherche un serveur ou une serveuse professionnel(le) avec une excellente présentation et une attitude positive.',
      company: 'La Table Exquise',
      location: 'Douala 2e, Hôtel de Ville',
      category: 'Restauration',
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
      deadline: DateTime.now().add(const Duration(days: 13)),
      contactEmail: 'jobs@latableexquise.cm',
      contactPhone: '+237 655 667 788',
      logo:
          'https://images.unsplash.com/photo-1515779469466-9c8cd66c7ccd?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '9',
      title: 'Pharmacien(ne)',
      description:
          'Pharmacie de quartier cherche un(e) pharmacien(ne) diplômé(e) pour rejoindre notre équipe. Expérience en service client et gestion des stocks requise.',
      company: 'Pharmacie du Peuple',
      location: 'Douala 2e, Marché Mboppi',
      category: 'Santé',
      postedDate: DateTime.now().subtract(const Duration(days: 12)),
      deadline: DateTime.now().add(const Duration(days: 18)),
      contactEmail: 'recrutement@pharmaciedupeuple.cm',
      contactPhone: '+237 699 112 233',
      logo:
          'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '10',
      title: 'Professeur d\'Anglais',
      description:
          'École de langues recherche un professeur d\'anglais natif ou bilingue pour enseigner à des adultes et des adolescents. Certification TEFL/TESOL requise.',
      company: 'Douala Language Institute',
      location: 'Douala 2e, Lycée de Douala 2e',
      category: 'Éducation',
      postedDate: DateTime.now().subtract(const Duration(days: 25)),
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      contactEmail: 'hiring@dli.cm',
      contactPhone: '+237 655 445 566',
      logo:
          'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '11',
      title: 'Responsable des Ventes',
      description:
          'Entreprise de distribution recherche un responsable des ventes dynamique pour développer notre clientèle et gérer une équipe de commerciaux.',
      company: 'DistribExpress',
      location: 'Douala 2e, Place des Fêtes',
      category: 'Commerce',
      postedDate: DateTime.now().subtract(const Duration(days: 6)),
      deadline: DateTime.now().add(const Duration(days: 24)),
      contactEmail: 'careers@distribexpress.cm',
      contactPhone: '+237 677 889 900',
      logo:
          'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '12',
      title: 'Architecte Paysagiste',
      description:
          'Cabinet d\'architecture recherche un architecte paysagiste créatif pour concevoir et réaliser des espaces verts innovants dans la ville de Douala.',
      company: 'GreenScape Design',
      location: 'Douala 2e, Bali',
      category: 'Autre',
      postedDate: DateTime.now().subtract(const Duration(days: 18)),
      deadline: DateTime.now().add(const Duration(days: 12)),
      contactEmail: 'jobs@greenscape.cm',
      contactPhone: '+237 655 001 122',
      logo:
          'https://images.unsplash.com/photo-1508615070457-7baeba4003ab?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '13',
      title: 'Développeur Backend Python',
      description:
          'Startup en pleine croissance cherche un développeur backend Python expérimenté pour renforcer notre équipe technique. Connaissance de Django et PostgreSQL requise.',
      company: 'InnoTech Cameroun',
      location: 'Douala 2e, New Bell',
      category: 'Informatique',
      postedDate: DateTime.now().subtract(const Duration(days: 4)),
      deadline: DateTime.now().add(const Duration(days: 26)),
      contactEmail: 'techrecruitment@innotech.cm',
      contactPhone: '+237 699 223 344',
      logo:
          'https://images.unsplash.com/photo-1542831371-29b0f74f9713?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: '14',
      title: 'Chef Pâtissier',
      description:
          'Pâtisserie de renom cherche un chef pâtissier créatif et expérimenté pour diriger notre équipe et créer des desserts innovants.',
      company: 'Délices Sucrés',
      location: 'Douala 2e, Koumassi',
      category: 'Restauration',
      postedDate: DateTime.now().subtract(const Duration(days: 9)),
      deadline: DateTime.now().add(const Duration(days: 21)),
      contactEmail: 'careers@delicesucres.cm',
      contactPhone: '+237 655 667 788',
      logo:
          'https://images.unsplash.com/photo-1517433367423-c7e5b0f35086?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    )
  ];

  JobState() {
    _jobs = List.from(_defaultDouala2eJobs);
  }

  void loadJobsForCommune(CommuneId? communeId) {
    if (_currentCommune == communeId) {
      return;
    }

    _currentCommune = communeId;
    final effectiveCommune = communeId ?? CommuneId.douala2e;
    final registryJobs = kJobsByCommune[effectiveCommune] ?? const <Job>[];

    if (registryJobs.isNotEmpty) {
      _jobs = List.from(registryJobs);
    } else if (effectiveCommune == CommuneId.douala2e) {
      _jobs = List.from(_defaultDouala2eJobs);
    } else {
      _jobs = [];
    }
    notifyListeners();
  }

  List<String> categories = [
    'Informatique',
    'Restauration',
    'Santé',
    'Éducation',
    'Commerce',
    'Autre'
  ];

  int jobsFound = 150; // Exemple de statistique
  int totalApplications = 500; // Exemple de statistique

  List<Job> get activeJobs =>
      _jobs.where((job) => job.deadline.isAfter(DateTime.now())).toList();

  List<Job> getFilteredJobs(String category, String searchQuery) {
    return _jobs.where((job) {
      bool categoryMatch = category == 'Tous' || job.category == category;
      bool searchMatch = searchQuery.isEmpty ||
          job.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          job.description.toLowerCase().contains(searchQuery.toLowerCase());
      return categoryMatch && searchMatch;
    }).toList()
      ..sort(
          (a, b) => b.postedDate.compareTo(a.postedDate)); // Tri chronologique
  }

  void addJob(Job job) {
    _jobs.add(job);
    _jobs.sort(
        (a, b) => b.postedDate.compareTo(a.postedDate)); // Tri après ajout
    notifyListeners();
  }
  // Autres méthodes si nécessaire
}
