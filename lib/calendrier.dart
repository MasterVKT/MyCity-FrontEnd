import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'commune/commune_model.dart';
import 'commune/commune_state.dart';
import 'data/communes/commune_data_registry.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final DateTime _firstDay = DateTime(2000, 1, 1); // Remontez jusqu'à l'an 2000
  final DateTime _lastDay = DateTime(2050, 12, 31); // Allez jusqu'à 2050

  List<Event> _getEventsForDay(DateTime day, List<Event> events) {
    return events.where((event) => isSameDay(event.date, day)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final communeId =
        context.watch<CommuneState>().selectedCommune ?? CommuneId.douala2e;
    final events = kEventsByCommune[communeId] ?? const <Event>[];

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
                MaterialPageRoute(
                    builder: (context) => EventListChoicePage(events: events)),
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
                    _focusedDay =
                        DateTime(_focusedDay.year - 1, _focusedDay.month, 1);
                  });
                },
              ),
              Text('${_focusedDay.year}', style: const TextStyle(fontSize: 18)),
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {
                  setState(() {
                    _focusedDay =
                        DateTime(_focusedDay.year + 1, _focusedDay.month, 1);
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
            eventLoader: (day) => _getEventsForDay(day, events),
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: _buildEventList(events),
          ),
        ],
      ),
    );
  }

  Widget _buildEventList(List<Event> events) {
    final eventsForSelectedDay =
        _getEventsForDay(_selectedDay ?? _focusedDay, events);
    if (eventsForSelectedDay.isEmpty) {
      return const Center(
        child: Text('Aucun événement pour ce jour'),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: eventsForSelectedDay.length,
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        return EventListTile(event: eventsForSelectedDay[index]);
      },
    );
  }
}

class Event {
  final String id;
  final String title;
  final String summary;
  final String description;
  final DateTime date;
  final String imageUrl;

  Event({
    required this.id,
    required this.title,
    required this.summary,
    required this.description,
    required this.date,
    required this.imageUrl,
  });
}

class EventListTile extends StatelessWidget {
  final Event event;
  final bool compact;

  const EventListTile({super.key, required this.event, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetailPage(event: event),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  event.imageUrl,
                  width: compact ? 72 : 88,
                  height: compact ? 72 : 88,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: compact ? 72 : 88,
                    height: compact ? 72 : 88,
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_not_supported_outlined),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        DateFormat('dd MMM yyyy').format(event.date),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      event.title,
                      maxLines: compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      event.summary,
                      maxLines: compact ? 2 : 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Text(
                          'Voir le détail',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.chevron_right, size: 18),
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                          Colors.black.withValues(alpha: 0.7),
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
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      event.summary,
                      style: const TextStyle(
                          fontSize: 16, fontStyle: FontStyle.italic),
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

  const PastEventsPage({super.key, required this.events});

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
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

  const UpcomingEventsPage({super.key, required this.events});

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
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

  const EventListChoicePage({super.key, required this.events});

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
                  MaterialPageRoute(
                      builder: (context) => UpcomingEventsPage(events: events)),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Événements passés'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PastEventsPage(events: events)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
