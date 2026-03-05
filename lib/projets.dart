import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import 'comment_state.dart';
import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';
import 'messages.dart';
import 'shared/comment_thread.dart';

enum ProjectMediaType { image, video }

enum ProjectStatus { planned, inProgress, completed, delayed }

class ProjectMedia {
  final String id;
  final ProjectMediaType type;
  final String url;
  final String thumbnailUrl;
  final String title;

  const ProjectMedia({
    required this.id,
    required this.type,
    required this.url,
    required this.thumbnailUrl,
    required this.title,
  });
}

class MunicipalProject {
  final String id;
  final String title;
  final String summary;
  final String description;
  final String quartier;
  final int progress;
  final String recipientId;
  final String department;
  final String budget;
  final DateTime startDate;
  final DateTime expectedEndDate;
  final ProjectStatus status;
  final List<ProjectMedia> medias;
  final List<String> milestones;
  final int initialLikes;
  final int initialComments;

  const MunicipalProject({
    required this.id,
    required this.title,
    required this.summary,
    required this.description,
    required this.quartier,
    required this.progress,
    required this.recipientId,
    required this.department,
    required this.budget,
    required this.startDate,
    required this.expectedEndDate,
    required this.status,
    required this.medias,
    required this.milestones,
    this.initialLikes = 0,
    this.initialComments = 0,
  });

  ProjectMedia get primaryMedia => medias.first;
}

final Map<String, int> _likesByProjectId = {};
final Map<String, List<String>> _seedCommentsByProjectId = {
  'proj_d2_1': [
    'Merci pour ce chantier, la route en avait besoin.',
    'Pensez aussi aux zones de drainage svp.',
  ],
  'proj_d2_2': [
    'La digitalisation va vraiment aider les citoyens.',
  ],
  'proj_d5_1': [
    'Très bonne nouvelle pour la circulation PK8-PK10.',
    'Courage aux équipes sur le terrain.',
  ],
  'proj_d5_2': [
    'La salubrité est un vrai enjeu, bravo.',
  ],
};

int _likesFor(MunicipalProject project) {
  return _likesByProjectId[project.id] ?? project.initialLikes;
}

List<String> _commentsFor(MunicipalProject project) {
  return List<String>.from(_seedCommentsByProjectId[project.id] ?? <String>[]);
}

String _statusLabel(ProjectStatus status) {
  switch (status) {
    case ProjectStatus.planned:
      return 'Planifié';
    case ProjectStatus.inProgress:
      return 'En cours';
    case ProjectStatus.completed:
      return 'Terminé';
    case ProjectStatus.delayed:
      return 'Retard';
  }
}

Color _statusColor(ProjectStatus status) {
  switch (status) {
    case ProjectStatus.planned:
      return Colors.blueGrey;
    case ProjectStatus.inProgress:
      return Colors.blue;
    case ProjectStatus.completed:
      return Colors.green;
    case ProjectStatus.delayed:
      return Colors.orange;
  }
}

final Map<CommuneId, List<MunicipalProject>> kProjectsByCommune = {
  CommuneId.douala2e: [
    MunicipalProject(
      id: 'proj_d2_1',
      title: 'Réhabilitation voirie New Bell',
      summary: 'Reprofilage, drainage et reprise des nids-de-poule sur axes secondaires.',
      description:
          'Le projet vise à améliorer la mobilité locale dans New Bell avec des travaux de chaussée, de drainage et de signalisation. Les interventions sont menées par phases pour limiter l’impact sur les riverains.',
      quartier: 'New Bell',
      progress: 55,
      recipientId: 'st_d2',
      department: 'Service Technique Municipal',
      budget: '145 000 000 FCFA',
      startDate: DateTime(2026, 1, 10),
      expectedEndDate: DateTime(2026, 5, 30),
      status: ProjectStatus.inProgress,
      initialLikes: 42,
      initialComments: 9,
      medias: const [
        ProjectMedia(
          id: 'm_d2_1_img_1',
          type: ProjectMediaType.image,
          url: 'https://picsum.photos/seed/newbell_road_1/1200/700',
          thumbnailUrl: 'https://picsum.photos/seed/newbell_road_1/500/300',
          title: 'Travaux de chaussée',
        ),
        ProjectMedia(
          id: 'm_d2_1_vid_1',
          type: ProjectMediaType.video,
          url:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
          thumbnailUrl: 'https://picsum.photos/seed/newbell_video_1/500/300',
          title: 'Point d’étape vidéo chantier',
        ),
      ],
      milestones: [
        'Janvier: démarrage du chantier et balisage',
        'Février: curage des caniveaux principaux',
        'Mars: reprise des zones critiques',
      ],
    ),
    MunicipalProject(
      id: 'proj_d2_2',
      title: 'Modernisation état civil',
      summary: 'Numérisation des actes et amélioration des guichets citoyens.',
      description:
          'Le projet modernise le service d’état civil avec la digitalisation des archives, la réduction des délais de délivrance et l’aménagement d’un accueil plus fluide pour les citoyens.',
      quartier: 'Hôtel de Ville',
      progress: 72,
      recipientId: 'ec_d2',
      department: 'Service d’État Civil',
      budget: '95 000 000 FCFA',
      startDate: DateTime(2025, 11, 5),
      expectedEndDate: DateTime(2026, 4, 25),
      status: ProjectStatus.inProgress,
      initialLikes: 35,
      initialComments: 6,
      medias: const [
        ProjectMedia(
          id: 'm_d2_2_img_1',
          type: ProjectMediaType.image,
          url: 'https://picsum.photos/seed/civil_1/1200/700',
          thumbnailUrl: 'https://picsum.photos/seed/civil_1/500/300',
          title: 'Nouveaux guichets',
        ),
        ProjectMedia(
          id: 'm_d2_2_vid_1',
          type: ProjectMediaType.video,
          url:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
          thumbnailUrl: 'https://picsum.photos/seed/civil_video_1/500/300',
          title: 'Démonstration du système numérique',
        ),
      ],
      milestones: [
        'Décembre: audit des archives',
        'Janvier: installation équipements',
        'Février: formation des agents',
      ],
    ),
  ],
  CommuneId.douala5e: [
    MunicipalProject(
      id: 'proj_d5_1',
      title: 'Voirie PK8-PK10',
      summary: 'Travaux de chaussée, caniveaux et sécurisation des traversées.',
      description:
          'Ce projet structurant améliore la circulation entre PK8 et PK10 avec des travaux de reprofilage, drainage et marquage. L’objectif est de réduire les zones à risque et la dégradation rapide de la voie.',
      quartier: 'Logbessou / PK10',
      progress: 40,
      recipientId: 'st_d5',
      department: 'Service Technique Municipal',
      budget: '210 000 000 FCFA',
      startDate: DateTime(2026, 1, 20),
      expectedEndDate: DateTime(2026, 7, 15),
      status: ProjectStatus.inProgress,
      initialLikes: 64,
      initialComments: 12,
      medias: const [
        ProjectMedia(
          id: 'm_d5_1_img_1',
          type: ProjectMediaType.image,
          url: 'https://picsum.photos/seed/pk10_road_1/1200/700',
          thumbnailUrl: 'https://picsum.photos/seed/pk10_road_1/500/300',
          title: 'Axe PK8-PK10 en travaux',
        ),
        ProjectMedia(
          id: 'm_d5_1_vid_1',
          type: ProjectMediaType.video,
          url:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
          thumbnailUrl: 'https://picsum.photos/seed/pk10_video_1/500/300',
          title: 'Vidéo de suivi terrain',
        ),
      ],
      milestones: [
        'Janvier: installation du chantier',
        'Février: drainage principal et terrassement',
        'Mars: démarrage couche de base',
      ],
    ),
    MunicipalProject(
      id: 'proj_d5_2',
      title: 'Programme salubrité Ndogbong',
      summary: 'Points de collecte, sensibilisation ménages et passage renforcé.',
      description:
          'Le programme de salubrité renforce la collecte à Ndogbong, installe de nouveaux points de dépôt et mène des actions de sensibilisation avec les comités de quartier.',
      quartier: 'Ndogbong',
      progress: 63,
      recipientId: 'hs_d5',
      department: 'Service Hygiène et Salubrité',
      budget: '78 000 000 FCFA',
      startDate: DateTime(2025, 12, 10),
      expectedEndDate: DateTime(2026, 5, 20),
      status: ProjectStatus.inProgress,
      initialLikes: 51,
      initialComments: 8,
      medias: const [
        ProjectMedia(
          id: 'm_d5_2_img_1',
          type: ProjectMediaType.image,
          url: 'https://picsum.photos/seed/ndogbong_1/1200/700',
          thumbnailUrl: 'https://picsum.photos/seed/ndogbong_1/500/300',
          title: 'Nouveaux points de collecte',
        ),
        ProjectMedia(
          id: 'm_d5_2_vid_1',
          type: ProjectMediaType.video,
          url:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
          thumbnailUrl: 'https://picsum.photos/seed/ndogbong_video_1/500/300',
          title: 'Sensibilisation citoyenne',
        ),
      ],
      milestones: [
        'Décembre: cartographie des points noirs',
        'Janvier: installation de 6 points de collecte',
        'Février: campagne de sensibilisation',
      ],
    ),
  ],
};

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final projects =
        kProjectsByCommune[communeId] ?? const <MunicipalProject>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travaux & Projets'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return ProjectPreviewCard(
            project: project,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProjectDetailPage(project: project),
                ),
              );
              if (mounted) {
                setState(() {});
              }
            },
          );
        },
      ),
    );
  }
}

class ProjectPreviewCard extends StatelessWidget {
  final MunicipalProject project;
  final VoidCallback? onTap;
  final bool compact;

  const ProjectPreviewCard({
    super.key,
    required this.project,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final likes = _likesFor(project);
    final commentState = context.watch<CommentState>();
    final comments = commentState
        .getComments(project.id, seedComments: _commentsFor(project))
        .length;

    return Card.outlined(
      margin: EdgeInsets.symmetric(horizontal: compact ? 0 : 0, vertical: 7),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProjectMediaThumb(media: project.primaryMedia),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      project.summary,
                      maxLines: compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Chip(
                          label: Text(_statusLabel(project.status)),
                          backgroundColor:
                              _statusColor(project.status).withValues(alpha: 0.12),
                          visualDensity: VisualDensity.compact,
                        ),
                        Chip(
                          label: Text(project.quartier),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(value: project.progress / 100),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Avancement: ${project.progress}%'),
                        Row(
                          children: [
                            const Icon(Icons.thumb_up_alt_outlined, size: 16),
                            const SizedBox(width: 4),
                            Text('$likes'),
                            const SizedBox(width: 10),
                            const Icon(Icons.comment_outlined, size: 16),
                            const SizedBox(width: 4),
                            Text('$comments'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectMediaThumb extends StatelessWidget {
  final ProjectMedia media;

  const _ProjectMediaThumb({required this.media});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            media.thumbnailUrl,
            width: 118,
            height: 92,
            fit: BoxFit.cover,
          ),
        ),
        if (media.type == ProjectMediaType.video)
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: Colors.black54,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow, color: Colors.white),
          ),
      ],
    );
  }
}

class ProjectDetailPage extends StatefulWidget {
  final MunicipalProject project;

  const ProjectDetailPage({super.key, required this.project});

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends State<ProjectDetailPage> {
  void _addLike() {
    final current = _likesFor(widget.project);
    _likesByProjectId[widget.project.id] = current + 1;
    setState(() {});
  }

  void _openCommentsSheet() {
    final project = widget.project;
    CommentThread.openBottomSheet(
      context: context,
      getComments: () {
        return context.read<CommentState>().getComments(
              project.id,
              seedComments: _commentsFor(project),
            );
      },
      onSubmit: (value) async {
        await context.read<CommentState>().addComment(project.id, value);
        if (mounted) {
          setState(() {});
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final likes = _likesFor(project);
    final comments = context.watch<CommentState>().getComments(
          project.id,
          seedComments: _commentsFor(project),
        );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 230,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                project.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(project.primaryMedia.thumbnailUrl, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _InfoPill(
                        label: _statusLabel(project.status),
                        color: _statusColor(project.status),
                      ),
                      const SizedBox(width: 8),
                      _InfoPill(
                        label: '${project.progress}% achevé',
                        color: Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(project.description, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 14),
                  _InfoRow(icon: Icons.location_on_outlined, text: project.quartier),
                  _InfoRow(icon: Icons.account_tree_outlined, text: project.department),
                  _InfoRow(icon: Icons.payments_outlined, text: 'Budget: ${project.budget}'),
                  _InfoRow(
                    icon: Icons.event,
                    text:
                        'Période: ${_formatDate(project.startDate)} → ${_formatDate(project.expectedEndDate)}',
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: project.progress / 100),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Avancement: ${project.progress}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Médias du projet',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 124,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: project.medias.length,
                      itemBuilder: (context, index) {
                        final media = project.medias[index];
                        return GestureDetector(
                          onTap: () {
                            if (media.type == ProjectMediaType.image) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => _ProjectImageView(media: media),
                                ),
                              );
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProjectVideoPlayerPage(media: media),
                              ),
                            );
                          },
                          child: Container(
                            width: 190,
                            margin: const EdgeInsets.only(right: 10),
                            child: Card.outlined(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        ClipRRect(
                                          borderRadius: const BorderRadius.vertical(
                                            top: Radius.circular(12),
                                          ),
                                          child: Image.network(
                                            media.thumbnailUrl,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        if (media.type == ProjectMediaType.video)
                                          const Center(
                                            child: Icon(
                                              Icons.play_circle_fill,
                                              color: Colors.white,
                                              size: 34,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Text(
                                      media.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Jalons de réalisation',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...project.milestones.map(
                    (milestone) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle_outline, size: 18),
                          const SizedBox(width: 8),
                          Expanded(child: Text(milestone)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: _addLike,
                        icon: const Icon(Icons.thumb_up_alt_outlined),
                        label: Text('$likes'),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: _openCommentsSheet,
                        icon: const Icon(Icons.comment_outlined),
                        label: Text('${comments.length}'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (comments.isNotEmpty)
                    CommentThread.preview(
                      comments: comments,
                      title: 'Commentaires citoyens',
                    ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      final communeId =
                          context.read<CommuneState>().selectedCommune ?? CommuneId.douala2e;
                      final recipients =
                          kRecipientsByCommune[communeId] ?? const <Recipient>[];
                      Recipient? preselected;
                      for (final recipient in recipients) {
                        if (recipient.id == project.recipientId) {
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
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime value) {
    return '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year}';
  }
}

class _InfoPill extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withValues(alpha: 0.12),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade700),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _ProjectImageView extends StatelessWidget {
  final ProjectMedia media;

  const _ProjectImageView({required this.media});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(media.title)),
      body: Center(
        child: InteractiveViewer(
          child: Image.network(media.url, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class ProjectVideoPlayerPage extends StatefulWidget {
  final ProjectMedia media;

  const ProjectVideoPlayerPage({super.key, required this.media});

  @override
  State<ProjectVideoPlayerPage> createState() => _ProjectVideoPlayerPageState();
}

class _ProjectVideoPlayerPageState extends State<ProjectVideoPlayerPage> {
  late VideoPlayerController _controller;
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.media.url))
      ..initialize().then((_) {
        if (!mounted) {
          return;
        }
        setState(() {
          _isReady = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.media.title)),
      body: Center(
        child: _isReady
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _controller.seekTo(Duration.zero);
                          });
                        },
                        icon: const Icon(Icons.replay),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (_controller.value.isPlaying) {
                              _controller.pause();
                            } else {
                              _controller.play();
                            }
                          });
                        },
                        icon: Icon(
                          _controller.value.isPlaying
                              ? Icons.pause_circle_outline
                              : Icons.play_circle_outline,
                        ),
                      ),
                    ],
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
