# CLAUDE.md

## Projet

**Nom**: MyCity (Frontend)

**Type**: Frontend mobile municipal

**Stack**: Flutter (Dart), Material 3, Provider, Google Maps, Geolocator, HTTP

**Contexte métier**: application citoyenne de la commune de Douala 2e (actualités, alertes, services, signalements, suggestions, suivi de dossier, paiements de taxes).

## Mode opératoire agent

### Avant d'agir
- Lire le module concerné dans `lib/` et ses dépendances directes.
- Vérifier les routes existantes dans `main.dart` avant d'ajouter une navigation.
- Préserver le périmètre demandé (pas de refactor global non demandé).

### Pendant l'implémentation
- Produire du code exécutable complet, sans pseudo-code.
- Respecter les patterns existants (`Provider`, routes nommées, composants Material).
- Préserver le thème et les conventions UI déjà présentes.

### Après l'implémentation
- Vérifier `flutter analyze` et/ou build ciblé si possible.
- Documenter rapidement les impacts, limites, et prochaines étapes.
- Si blocage backend/API: créer un fichier d'incident d'intégration.

## Règles critiques (non négociables)

### Règle 1 — Aucune clé secrète/API sensible côté client

```dart
// ✅ CORRECT
const flutterwavePublicKey = String.fromEnvironment('FLW_PUBLIC_KEY');

// ❌ WRONG
const flutterwaveSecretKey = 'FLWSECK_TEST-...';
```

Pourquoi: une clé secrète dans le client Flutter est exposée. Le frontend ne stocke jamais de secret serveur.

### Règle 2 — État global via Provider/ChangeNotifier

```dart
// ✅ CORRECT
final unread = context.watch<NotificationState>().unreadCount;

// ❌ WRONG
int unread = 0; // état global local incohérent
```

Pourquoi: cohérence cross-écrans et badges (messages/notifications).

### Règle 3 — Navigation principale par routes nommées

```dart
// ✅ CORRECT
Navigator.pushNamed(context, '/alertes');

// ❌ WRONG
Navigator.of(context).push(MaterialPageRoute(builder: (_) => AlertsPage()));
```

Pourquoi: l'application centralise ses routes dans `MaterialApp.routes`.

### Règle 4 — Respect de `MainContainer` pour les sections principales

```dart
// ✅ CORRECT
'/services': (context) => const MainContainer(child: ServicePage()),

// ❌ WRONG
'/services': (context) => const ServicePage(),
```

Pourquoi: conserver AppBar globale, drawer et BottomNavigationBar.

### Règle 5 — Validation + feedback utilisateur sur chaque action formulaire

```dart
// ✅ CORRECT
if (_formKey.currentState!.validate()) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Demande envoyée')),
  );
}

// ❌ WRONG
_submit(); // sans validation ni retour visuel
```

Pourquoi: robustesse UX sur signalement, suggestion, candidature, paiement.

### Règle 6 — Gestion d'erreur explicite et message utilisateur sûr

```dart
// ✅ CORRECT
try {
  await apiCall();
} catch (_) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Une erreur est survenue.')),
  );
}

// ❌ WRONG
await apiCall(); // aucune gestion d'erreur
```

Pourquoi: éviter crashs silencieux et comportements non déterministes.

### Règle 7 — Toute intégration backend défaillante doit être documentée

Si un endpoint manque, renvoie une erreur métier inattendue, ou casse un flux critique, créer immédiatement un fichier:

`BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`

Guide complet: @.claude/rules/integration-issue-documentation.md

### Règle 8 — Conserver la cohérence UI/Design System existante

- Utiliser Material 3 + `ThemeData` actuel.
- Ne pas introduire de nouvelles palettes/couleurs arbitraires.
- Réutiliser les patterns déjà employés (Cards, ListTile, Chip, SliverAppBar, badges).

## Architecture rapide

Structure applicative front:

- `lib/main.dart`: point d'entrée, MultiProvider, routes.
- `lib/*`: modules métiers par écran (alertes, services, calendrier, etc.).
- États transverses: `message_state.dart`, `notification_state.dart`, `citizen_surveys.dart`, `marketplace.dart`, `local_jobs.dart`.
- `assets/images/`: images d'UI et logos moyens de paiement.

## Commandes de dev

- Installer dépendances: `flutter pub get`
- Analyse statique: `flutter analyze`
- Tests: `flutter test`
- Build APK debug: `flutter build apk --debug`

## Checklist rapide livraison

- [ ] Les 8 règles critiques sont respectées.
- [ ] Aucun secret/API key serveur en dur.
- [ ] Routes et navigation cohérentes.
- [ ] Erreurs gérées + feedback UX affiché.
- [ ] Analyse/build ciblé passe.
- [ ] Si backend bloque: fichier `BACKEND_ISSUE_...` créé.

## Guides détaillés

@.claude/rules/integration-issue-documentation.md
@.claude/rules/code-style-detailed.md
@.claude/rules/implementation-checklist.md
