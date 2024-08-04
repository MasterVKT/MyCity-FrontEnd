import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final DateTime _firstDay = DateTime(2000, 1, 1); // Remontez jusqu'à l'an 2000
  final DateTime _lastDay = DateTime(2050, 12, 31); // Allez jusqu'à 2050

  

  final List<Event> _events = [
    Event(
      title: "Fête de la musique",
      summary:
          "Venez célébrer la fête de la musique ce samedi sur la place des Fêtes !",
      description: """
La Mairie de Douala 2e est heureuse d'annoncer la célébration de la Fête de la Musique !

Date : Samedi 21 juin 2023
Heure : De 16h à 23h
Lieu : Place des Fêtes

Au programme :
- 16h-18h : Performances des artistes locaux
- 18h-20h : Concours de jeunes talents
- 20h-23h : Concert avec des artistes nationaux

Entrée gratuite pour tous !

Venez nombreux pour célébrer la diversité musicale de notre belle ville. Des stands de nourriture et de boissons seront disponibles sur place.

Pour plus d'informations, contactez le service culturel de la Mairie au 237 333 333 333.
      """,
      date: DateTime(2024, 8, 21),
      imageUrl: "https://picsum.photos/800/600?random=musique",
    ),
    Event(
      title: "Journée de l'arbre",
      summary:
          "Participez à notre campagne de reboisement dans le parc de New Bell.",
      description: """
Dans le cadre de notre engagement pour un Douala plus vert, la Mairie de Douala 2e organise une Journée de l'Arbre.

Date : Dimanche 5 juillet 2023
Heure : De 8h à 14h
Lieu de rendez-vous : Parc de New Bell

Programme :
- 8h-9h : Accueil des participants et distribution du matériel
- 9h-12h : Plantation d'arbres
- 12h-13h : Pause déjeuner (collation offerte)
- 13h-14h : Sensibilisation sur l'importance des espaces verts

Chaque participant recevra un certificat de participation et un jeune plant à planter chez soi.

Inscrivez-vous auprès du service environnement de la Mairie au 237 444 444 444 ou par email à environnement@mairie-douala2.cm
      """,
      date: DateTime(2023, 7, 5),
      imageUrl: "https://picsum.photos/536/354",
    ),
    // Ajoutez d'autres événements ici...
  ];

  List<Event> _getEventsForDay(DateTime day) {
    return _events.where((event) => isSameDay(event.date, day)).toList();
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Calendrier des événements'),
      actions: [
        IconButton(
  icon: const Icon(Icons.event),
  tooltip: 'Liste des événements',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EventListChoicePage(events: _events)),
    );
  },
),
      ],
    ),
    body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year - 1, _focusedDay.month, 1);
                  });
                },
              ),
              Text('${_focusedDay.year}', style: const TextStyle(fontSize: 18)),
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year + 1, _focusedDay.month, 1);
                  });
                },
              ),
            ],
          ),
          TableCalendar(
            firstDay: _firstDay,
            lastDay: _lastDay,
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: _getEventsForDay,
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: _buildEventList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEventList() {
    final eventsForSelectedDay = _getEventsForDay(_selectedDay ?? _focusedDay);
    if (eventsForSelectedDay.isEmpty) {
      return const Center(
        child: Text('Aucun événement pour ce jour'),
      );
    }
    return ListView.builder(
      itemCount: eventsForSelectedDay.length,
      itemBuilder: (context, index) {
        return EventListTile(event: eventsForSelectedDay[index]);
      },
    );
  }
}

class Event {
  final String title;
  final String summary;
  final String description;
  final DateTime date;
  final String imageUrl;

  Event({
    required this.title,
    required this.summary,
    required this.description,
    required this.date,
    required this.imageUrl,
  });
}

class EventListTile extends StatelessWidget {
  final Event event;

  const EventListTile({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.event),
      title: Text(event.title),
      subtitle: Text(
        '${DateFormat('dd/MM/yyyy').format(event.date)} - ${event.summary}',
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventDetailPage(event: event),
          ),
        );
      },
    );
  }
}

class EventListPage extends StatelessWidget {
  final List<Event> events;

  const EventListPage({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des événements'),
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          return EventListTile(event: events[index]);
        },
      ),
    );
  }
}

class EventDetailPage extends StatelessWidget {
  final Event event;

  const EventDetailPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                event.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1.0, 1.0),
                      blurRadius: 3.0,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    event.imageUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text(
                          DateFormat('dd MMMM yyyy').format(event.date),
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      event.summary,
                      style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      event.description,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.event_available),
                      label: const Text('Ajouter à mon agenda'),
                      onPressed: () {
                        // Implémenter la logique pour ajouter à l'agenda
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class PastEventsPage extends StatelessWidget {
  final List<Event> events;

  const PastEventsPage({Key? key, required this.events}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pastEvents = events
        .where((event) => event.date.isBefore(DateTime.now()))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Tri par date décroissante

    return Scaffold(
      appBar: AppBar(
        title: const Text('Événements passés'),
      ),
      body: pastEvents.isEmpty
          ? const Center(child: Text('Aucun événement passé'))
          : ListView.builder(
              itemCount: pastEvents.length,
              itemBuilder: (context, index) {
                return EventListTile(event: pastEvents[index]);
              },
            ),
    );
  }
}

class UpcomingEventsPage extends StatelessWidget {
  final List<Event> events;

  const UpcomingEventsPage({Key? key, required this.events}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final upcomingEvents = events
        .where((event) => event.date.isAfter(DateTime.now()))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date)); // Tri par date croissante

    return Scaffold(
      appBar: AppBar(
        title: const Text('Événements à venir'),
      ),
      body: upcomingEvents.isEmpty
          ? const Center(child: Text('Aucun événement à venir'))
          : ListView.builder(
              itemCount: upcomingEvents.length,
              itemBuilder: (context, index) {
                return EventListTile(event: upcomingEvents[index]);
              },
            ),
    );
  }
}

class EventListChoicePage extends StatelessWidget {
  final List<Event> events;

  const EventListChoicePage({Key? key, required this.events}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des événements'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Événements à venir'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UpcomingEventsPage(events: events)),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Événements passés'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PastEventsPage(events: events)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}