# Plan d'implémentation : État d'avancement (4 mars 2026)

## ✅ Étape 0 : Architecture multi-commune (TERMINÉ)

### Socle technique implémenté
- ✅ Modèles commune (`CommuneId`, `CommuneInfo`, helpers)
- ✅ Provider `CommuneState` avec persistance `SharedPreferences`
- ✅ Page bootstrap avec détection commune sauvegardée
- ✅ Page sélection commune avec RadioListTile
- ✅ Routes `/bootstrap` et `/commune/select` branchées
- ✅ Drawer enrichi avec "Changer de commune"
- ✅ AppBar affiche la commune active
- ✅ Posts Home basculent selon commune (dual dataset)

### Fichiers créés
- `lib/commune/commune_model.dart`
- `lib/commune/commune_state.dart`
- `lib/commune/commune_bootstrap_page.dart`
- `lib/commune/commune_selection_page.dart`
- `lib/data/communes/commune_data_registry.dart`

### Fichiers modifiés
- `lib/main.dart` : providers, routes, drawer, Home posts par commune, AppBar dual-display
- `pubspec.yaml` : ajout `shared_preferences: ^2.3.2`

---

## ✅ Tâche 3 : Signalement numéroté (TERMINÉ)

### Fonctionnalités implémentées
- ✅ Génération numéro unique format `SIG-D2/D5-2026-XXXX` (préfixe commune + random 4 chiffres)
- ✅ Remplacement SnackBar par AlertDialog stylé
- ✅ Affichage numéro dans container bleu avec label
- ✅ Bouton "Copier le numéro" → clipboard + fermeture
- ✅ Bouton "Fermer" → fermeture + reset formulaire complet
- ✅ Reset inclut : catégorie, description, localisation, photo, consentement

### Fichiers modifiés
- `lib/signaler.dart` : imports (dart:math, Clipboard), logique de génération, dialog complet, méthode `_resetForm()`

---

## ✅ Tâche 4 : Migration données statiques vers registre dual-commune (EN COURS — Phase 1 terminée)

### Registre central créé
- ✅ Fichier `lib/data/communes/commune_data_registry.dart`
- ✅ Datasets créés pour Douala 2e ET Douala 5e :
  - Messages personnels (3 par commune, avec noms de services localisés)
  - Alertes (3 par commune, thèmes adaptés Douala 5e)
  - Événements calendrier (2-3 par commune)
  - Notifications (3-4 par commune)

### Providers migrés vers registre
- ✅ `MessageState` : méthode `loadMessagesForCommune(CommuneId?)` ajoutée, initialisation en dur supprimée
- ✅ `NotificationState` : méthode `loadNotificationsForCommune(CommuneId?)` ajoutée, initialisation en dur supprimée
- ✅ `MainContainer` : charge automatiquement messages et notifications au démarrage et au changement

### Fichiers modifiés
- `lib/message_state.dart`
- `lib/notification_state.dart`
- `lib/main.dart` (`_MainContainerState` : `didChangeDependencies` + `_loadDataForCurrentCommune`)

### Reste à migrer (Phase 2 — À FAIRE)
- ⬜ Alertes (widget `AlertsPage` lit en dur, à brancher sur registre)
- ⬜ Calendrier (widget `CalendarPage` lit en dur, à brancher sur registre)
- ⬜ Services/associations (datasets en dur dans widgets)
- ⬜ Marketplace (provider `MarketplaceState` datasets en dur)
- ⬜ Emplois locaux (provider `JobState` datasets en dur)
- ⬜ Sondages (provider `SurveyState` datasets en dur)

---

## 📋 Prochaines tâches prioritaires

### T1 : Messagerie bidirectionnelle (PROCHAIN — Very High Priority)
**Objectif :** Ajouter sens Citoyen → Responsables (compose, envoyés, liste destinataires par commune)

**Livrables :**
- Modèles `SentMessage` + `Recipient`
- Liste `kRecipients` par commune (mairie, quartiers, conseillers, para-municipaux)
- Extension `MessageState` : `sentMessages` + `sendMessage()`
- Transformation `PersonalMessagesPage` en onglets Reçus/Envoyés
- `ComposeMessagePage` avec sélection destinataire + validation + envoi
- `SentMessageDetailPage`
- Entrée drawer "Écrire à un responsable"
- FAB sur page messages

**Fichiers impactés :**
- `lib/messages.dart`
- `lib/message_state.dart`
- `lib/main.dart` (drawer)
- `lib/data/communes/commune_data_registry.dart` (ajouter `kRecipients`)

**Dépendances :** Socle multi-commune fonctionnel (FAIT)

---

### T2 : Services Santé/Sécurité (High Priority après T1)
**Objectif :** Extension module services avec pharmacies/hôpitaux/forces de l'ordre

**Livrables :**
- Extension modèle `Service` : `isOnDuty`, `openingHours`, `emergencyPhone`, `serviceSubtype`, `quartier`
- Nouvelles catégories TabBar : "Santé", "Urgences & Sécurité"
- Datasets `kHealthServices` + `kSecurityServices` par commune
- Logique badges "DE GARDE"/"24H/24"
- Détail spécialisé (urgences, horaires, contact)
- Bouton "Envoyer un message" pré-rempli vers service

**Fichiers impactés :**
- `lib/services.dart`
- `lib/sORaDetails.dart`
- `lib/data/communes/commune_data_registry.dart`
- `lib/messages.dart` (accepter destinataire temporaire)

**Dépendances :** T1 terminé (pour le bouton message)

---

### T5 : Annuaire responsables municipaux (High Priority)
Après T1 et T2

### T6 : Travaux & projets municipaux (High Priority)
Après T5

### T7, T8, T9, T10 : Sondages, Démarches, Interactions posts, Espace citoyen
Ordre flexible selon temps disponible et priorités démo

---

## ⚙️ État technique global

### Compilation
- ✅ `flutter pub get` passé
- ✅ `flutter analyze` sans erreurs sur fichiers modifiés
- ⚠️ Analyse complète du workspace interrompue (process tué)

### Tests manuels requis avant livraison
- [ ] Lancement app → choix commune
- [ ] Changement commune via drawer
- [ ] Posts Home basculent correctement
- [ ] Messages/Notifications correspondent à la commune active
- [ ] Signalement génère numéro préfixé commune
- [ ] Navigation complète sans crash

---

*Dernière mise à jour : 4 mars 2026 — Socle multi-commune + T3 + T4 Phase 1*
