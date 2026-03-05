import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'message_state.dart';
import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';

// ==================== MODÈLE MESSAGE REÇU ====================

class PersonalMessage {
  final String id;
  final String title;
  final String content;
  final String sender;
  final String senderPosition;
  final DateTime date;
  bool isRead;

  PersonalMessage({
    required this.id,
    required this.title,
    required this.content,
    required this.sender,
    required this.senderPosition,
    required this.date,
    this.isRead = false,
  });
}

// ==================== MODÈLE MESSAGE ENVOYÉ ====================

class SentMessage {
  final String id;
  final String recipientName;
  final String recipientTitle;
  final String recipientType;
  final String subject;
  final String content;
  final DateTime date;
  final String status;

  SentMessage({
    required this.id,
    required this.recipientName,
    required this.recipientTitle,
    required this.recipientType,
    required this.subject,
    required this.content,
    required this.date,
    this.status = 'Envoyé',
  });
}

// ==================== MODÈLE DESTINATAIRE ====================

class Recipient {
  final String id;
  final String name;
  final String title;
  final String type; // 'mairie', 'quartier', 'conseiller', 'service'
  final String avatarInitials;
  final Color avatarColor;

  const Recipient({
    required this.id,
    required this.name,
    required this.title,
    required this.type,
    required this.avatarInitials,
    required this.avatarColor,
  });
}

// ==================== PAGE PRINCIPALE : MESSAGES ====================

class PersonalMessagesPage extends StatefulWidget {
  const PersonalMessagesPage({super.key});

  @override
  State<PersonalMessagesPage> createState() => _PersonalMessagesPageState();
}

class _PersonalMessagesPageState extends State<PersonalMessagesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messageState = context.watch<MessageState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.mark_email_read),
            onPressed: () {
              messageState.markAllAsRead();
            },
            tooltip: 'Marquer tout comme lu',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Reçus'),
                  if (messageState.unreadCount > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${messageState.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Tab(text: 'Envoyés'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ComposeMessagePage(),
            ),
          );
        },
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Écrire'),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildReceivedMessagesTab(messageState),
          _buildSentMessagesTab(messageState),
        ],
      ),
    );
  }

  Widget _buildReceivedMessagesTab(MessageState messageState) {
    if (messageState.messages.isEmpty) {
      return const Center(child: Text('Aucun message reçu'));
    }

    return ListView.builder(
      itemCount: messageState.messages.length,
      itemBuilder: (context, index) {
        return MessageTile(
          message: messageState.messages[index],
          onTap: () =>
              _showMessageDetails(context, messageState.messages[index]),
        );
      },
    );
  }

  Widget _buildSentMessagesTab(MessageState messageState) {
    if (messageState.sentMessages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.outbox_outlined, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Aucun message envoyé',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Écrivez à vos responsables !',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: messageState.sentMessages.length,
      itemBuilder: (context, index) {
        return SentMessageTile(
          message: messageState.sentMessages[index],
          onTap: () => _showSentMessageDetails(
              context, messageState.sentMessages[index]),
        );
      },
    );
  }

  void _showMessageDetails(BuildContext context, PersonalMessage message) {
    Provider.of<MessageState>(context, listen: false).markAsRead(message.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MessageDetailPage(message: message),
      ),
    );
  }

  void _showSentMessageDetails(BuildContext context, SentMessage message) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SentMessageDetailPage(message: message),
      ),
    );
  }
}

class MessageTile extends StatelessWidget {
  final PersonalMessage message;
  final VoidCallback onTap;

  const MessageTile({super.key, required this.message, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: message.isRead ? Colors.grey : Colors.blue,
        child: const Icon(
          Icons.message,
          color: Colors.white,
        ),
      ),
      title: Text(
        message.title,
        style: TextStyle(
          fontWeight: message.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Text(
        '${message.sender} - ${DateFormat('dd/MM/yyyy').format(message.date)}',
        style: TextStyle(
          fontStyle: FontStyle.italic,
          color: message.isRead ? Colors.grey : Colors.black54,
        ),
      ),
      trailing: message.isRead
          ? null
          : const Icon(Icons.fiber_new, color: Colors.red),
      onTap: onTap,
    );
  }
}

class MessageDetailPage extends StatelessWidget {
  final PersonalMessage message;

  const MessageDetailPage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du message'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'De: ${message.sender} (${message.senderPosition})',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            Text(
              'Date: ${DateFormat('dd/MM/yyyy HH:mm').format(message.date)}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              message.content,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== TILE MESSAGE ENVOYÉ ====================

class SentMessageTile extends StatelessWidget {
  final SentMessage message;
  final VoidCallback onTap;

  const SentMessageTile({super.key, required this.message, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getRecipientColor(message.recipientType),
          child: Text(
            message.recipientName.substring(0, 2).toUpperCase(),
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          message.subject,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'À : ${message.recipientName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  DateFormat('dd/MM/yyyy').format(message.date),
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: const Text('Envoyé', style: TextStyle(fontSize: 10)),
                  backgroundColor: Colors.green.shade100,
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Color _getRecipientColor(String type) {
    switch (type) {
      case 'mairie':
        return const Color.fromARGB(255, 150, 171, 233);
      case 'quartier':
        return Colors.orange.shade700;
      case 'conseiller':
        return Colors.deepPurple;
      case 'service':
        return Colors.brown;
      default:
        return Colors.grey;
    }
  }
}

// ==================== DÉTAIL MESSAGE ENVOYÉ ====================

class SentMessageDetailPage extends StatelessWidget {
  final SentMessage message;

  const SentMessageDetailPage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Message envoyé'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card.outlined(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              _getRecipientColor(message.recipientType),
                          child: Text(
                            message.recipientName.substring(0, 2).toUpperCase(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                message.recipientName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                message.recipientTitle,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      'Envoyé le ${DateFormat('dd/MM/yyyy à HH:mm').format(message.date)}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Objet',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              message.subject,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(
              message.content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Center(
              child: Chip(
                avatar: const Icon(Icons.check_circle,
                    color: Colors.green, size: 18),
                label: const Text('✓ Envoyé'),
                backgroundColor: Colors.green.shade50,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRecipientColor(String type) {
    switch (type) {
      case 'mairie':
        return const Color.fromARGB(255, 150, 171, 233);
      case 'quartier':
        return Colors.orange.shade700;
      case 'conseiller':
        return Colors.deepPurple;
      case 'service':
        return Colors.brown;
      default:
        return Colors.grey;
    }
  }
}

// ==================== PAGE COMPOSITION MESSAGE ====================

class ComposeMessagePage extends StatefulWidget {
  final Recipient? preselectedRecipient;

  const ComposeMessagePage({super.key, this.preselectedRecipient});

  @override
  State<ComposeMessagePage> createState() => _ComposeMessagePageState();
}

class _ComposeMessagePageState extends State<ComposeMessagePage> {
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _contentController = TextEditingController();

  Recipient? _selectedRecipient;
  String? _selectedRecipientType;

  final Map<String, String> _recipientTypeLabels = {
    'mairie': 'Services Mairie',
    'quartier': 'Chefs de Quartier',
    'conseiller': 'Conseillers',
    'service': 'Autres',
  };

  @override
  void initState() {
    super.initState();
    if (widget.preselectedRecipient != null) {
      _selectedRecipient = widget.preselectedRecipient;
      _selectedRecipientType = widget.preselectedRecipient!.type;
    }
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final communeState = context.watch<CommuneState>();
    final allRecipients =
        _getRecipientsForCommune(communeState.selectedCommune);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouveau message'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Destinataire sélectionné (si déjà choisi)
              if (_selectedRecipient != null) ...[
                Card.filled(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _selectedRecipient!.avatarColor,
                      child: Text(
                        _selectedRecipient!.avatarInitials,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(_selectedRecipient!.name),
                    subtitle: Text(_selectedRecipient!.title),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          _selectedRecipient = null;
                          _selectedRecipientType = null;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Sélection du type de destinataire
              if (_selectedRecipient == null) ...[
                const Text(
                  'Destinataire *',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: _recipientTypeLabels.entries.map((entry) {
                    return ChoiceChip(
                      label: Text(entry.value),
                      selected: _selectedRecipientType == entry.key,
                      onSelected: (selected) {
                        setState(() {
                          _selectedRecipientType = selected ? entry.key : null;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],

              // Liste des destinataires filtrée
              if (_selectedRecipient == null &&
                  _selectedRecipientType != null) ...[
                Card.outlined(
                  child: Column(
                    children: allRecipients
                        .where((r) => r.type == _selectedRecipientType)
                        .map(
                          (recipient) => ListTile(
                            leading: CircleAvatar(
                              backgroundColor: recipient.avatarColor,
                              child: Text(
                                recipient.avatarInitials,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(recipient.name),
                            subtitle: Text(recipient.title),
                            onTap: () {
                              setState(() {
                                _selectedRecipient = recipient;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Objet du message
              TextFormField(
                controller: _subjectController,
                maxLength: 100,
                decoration: const InputDecoration(
                  labelText: 'Objet *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'L\'objet est obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Corps du message
              TextFormField(
                controller: _contentController,
                maxLines: 8,
                minLines: 5,
                maxLength: 1000,
                decoration: const InputDecoration(
                  labelText: 'Votre message *',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Le message est obligatoire';
                  }
                  if (value.trim().length < 20) {
                    return 'Votre message doit contenir au moins 20 caractères';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Bouton d'envoi
              ElevatedButton.icon(
                onPressed: _selectedRecipient == null ? null : _submitMessage,
                icon: const Icon(Icons.send),
                label: const Text('Envoyer le message'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitMessage() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedRecipient == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez sélectionner un destinataire')),
      );
      return;
    }

    // Créer le message envoyé
    final sentMessage = SentMessage(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      recipientName: _selectedRecipient!.name,
      recipientTitle: _selectedRecipient!.title,
      recipientType: _selectedRecipient!.type,
      subject: _subjectController.text.trim(),
      content: _contentController.text.trim(),
      date: DateTime.now(),
    );

    // Enregistrer dans le state
    context.read<MessageState>().sendMessage(sentMessage);

    // Afficher confirmation
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Message envoyé !'),
        content: Text(
          'Votre message a été transmis à ${_selectedRecipient!.name}. Vous recevrez une réponse dans les meilleurs délais.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Ferme le dialog
              Navigator.of(context).pop(); // Retourne à la page messages
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  List<Recipient> _getRecipientsForCommune(CommuneId? communeId) {
    if (communeId == null) {
      return [];
    }

    // Importer depuis le registre
    return kRecipientsByCommune[communeId] ?? [];
  }
}
