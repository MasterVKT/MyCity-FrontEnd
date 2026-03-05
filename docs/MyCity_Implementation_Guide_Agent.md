# MyCity — Guide d'Implémentation Prioritaire pour la Démo
## Document de référence pour agent AI — Version 1.0 — Mars 2026

---

## PRÉAMBULE POUR L'AGENT

Ce document décrit exhaustivement les modifications et ajouts à apporter à l'application Flutter **MyCity** (package `mycity`) avant une démonstration politique. L'application cible la commune de **Douala 5e** (arrondissement de Wouri 5, Cameroun). Toutes les implémentations décrites ici sont **frontend uniquement** — aucune connexion backend réelle n'est requise. Les données sont statiques ou simulées.

L'application est développée en **Flutter/Dart** avec **Provider** pour la gestion d'état. Le design suit **Material Design 3**. La couleur primaire est `Color.fromARGB(255, 150, 171, 233)` (bleu-violet doux).

**Tu dois lire l'intégralité de ce document avant de commencer à écrire la moindre ligne de code.** Les tâches sont ordonnées par priorité décroissante. Chaque tâche est autonome sauf indication de dépendance explicite.


---

## CONTEXTE APPLICATIF DE RÉFÉRENCE

### Structure de navigation existante

- **BottomNavigationBar (6 onglets)** : Actualité (`/`), Services (`/services`), Associations (`/associations`), Marché (`/market`), Messages (`/messages`), Notifications (`/notifications`)
- **AppDrawer** : Mon Profil, Alertes, Calendrier, Signaler, Suggérer, Sondages, Emplois locaux, Suivi de dossier, Déconnexion
- **MainContainer** : Wrapper stateful qui contient la BottomNavigationBar et l'AppBar pour les 6 pages principales

### Providers existants (déclarés dans `main.dart`)

- `MessageState` — gère `List<PersonalMessage>`
- `NotificationState` — gère `List<NotiNotification>`
- `SurveyState` — gère les sondages
- `MarketplaceState` — gère `List<Product>`
- `JobState` — gère `List<Job>`

### Fichiers sources de référence

| Fichier | Contenu |
|---|---|
| `main.dart` | Point d'entrée, routes, providers |
| `messages.dart` | PersonalMessage, MessageState, PersonalMessagesPage |
| `services.dart` | Service, ServicePage, DetailPage |
| `alertes.dart` | Alert, AlertSeverity, AlertsPage |
| `signaler.dart` | ReportPage |
| `notification_state.dart` | NotiNotification, NotificationState |
| `citizen_surveys.dart` | SurveyState, CitizenSurveysPage (partiellement documenté) |

### Palette de couleurs de l'application

- Primaire : `Color.fromARGB(255, 150, 171, 233)` (bleu-violet)
- Succès/Validation : `Colors.green`
- Avertissement : `Colors.orange`
- Erreur/Urgence : `Colors.red`
- Neutre non-lu : `Colors.blue.shade50`
- Fond des cards : `Colors.white`
- Texte secondaire : `Colors.grey`

---

## TÂCHE 1 — MESSAGERIE BIDIRECTIONNELLE CITOYENS → RESPONSABLES

**Priorité : CRITIQUE (implémenter en premier)**
**Fichier principal : `messages.dart`**
**Impact : Très Fort**

### 1.1 Objectif fonctionnel

Permettre au citoyen d'envoyer des messages vers une liste prédéfinie de responsables. L'architecture existante gère uniquement le sens Mairie → Citoyen. Il faut ajouter le sens Citoyen → Responsable, avec une interface "boîte d'envoi" distincte des messages reçus.

### 1.2 Modifications du modèle de données dans `messages.dart`

**Nouveau modèle `SentMessage`** à créer dans `messages.dart` :

- `id` : String — identifiant unique généré à la création (timestamp + random)
- `recipientName` : String — nom complet du destinataire
- `recipientTitle` : String — titre/poste du destinataire
- `recipientType` : String — catégorie du destinataire (voir liste ci-dessous)
- `subject` : String — objet du message
- `content` : String — corps du message
- `date` : DateTime — date d'envoi (DateTime.now() au moment de la soumission)
- `status` : String — statut du message, valeur fixe `'Envoyé'` pour l'instant (pas de backend)

**Nouveau modèle `Recipient`** à créer dans `messages.dart` :

- `id` : String
- `name` : String
- `title` : String
- `type` : String (valeurs : `'mairie'`, `'quartier'`, `'conseiller'`, `'service'`)
- `avatarInitials` : String — 2 lettres pour l'avatar (ex: `'MA'` pour Mairie)
- `avatarColor` : Color

### 1.3 Liste statique des destinataires (données réelles pour Douala 5e)

Créer la liste `kRecipients` comme constante statique dans `messages.dart`. Cette liste doit contenir au minimum les entrées suivantes, organisées par type :

**Type `'mairie'` — Services de la Mairie de Douala 5e :**
- Cabinet du Maire — "Bureau du Maire" — initiales "CM" — couleur bleu primaire
- Service Technique Municipal — "Chef de service" — initiales "ST" — couleur bleu foncé
- Service d'État Civil — "Chef de service" — initiales "EC" — couleur bleu-gris
- Service de l'Urbanisme — "Chef de service" — initiales "UR" — couleur indigo
- Service de l'Hygiène et Salubrité — "Chef de service" — initiales "HS" — couleur vert
- Service des Affaires Sociales — "Chef de service" — initiales "AS" — couleur violet
- Recette Municipale — "Receveur municipal" — initiales "RM" — couleur orange

**Type `'quartier'` — Chefs de Quartier (quartiers réels de Douala 5e) :**
- Chef de Quartier Logbessou — "Chef de quartier" — initiales "LG" — couleur teal
- Chef de Quartier PK8 — "Chef de quartier" — initiales "P8" — couleur teal
- Chef de Quartier PK10 — "Chef de quartier" — initiales "PK" — couleur teal
- Chef de Quartier PK12 — "Chef de quartier" — initiales "P2" — couleur teal
- Chef de Quartier Cité des Palmiers — "Chef de quartier" — initiales "CP" — couleur teal
- Chef de Quartier Ndogbong — "Chef de quartier" — initiales "ND" — couleur teal
- Chef de Quartier Mbanya — "Chef de quartier" — initiales "MB" — couleur teal
- Chef de Quartier Lendi — "Chef de quartier" — initiales "LE" — couleur teal
- Chef de Quartier Japoma — "Chef de quartier" — initiales "JP" — couleur teal

**Type `'conseiller'` — Conseillers municipaux :**
- Conseil Municipal — "Secrétariat du Conseil" — initiales "CM" — couleur deepPurple
- Commission des Affaires Économiques — "Président de commission" — initiales "AE" — couleur deepPurple
- Commission des Travaux — "Président de commission" — initiales "TR" — couleur deepPurple

**Type `'service'` — Services para-municipaux :**
- Délégation d'Arrondissement de Douala 5e — "Délégué d'arrondissement" — initiales "DA" — couleur brown
- Tribunal de Première Instance de Douala — "Greffe" — initiales "TJ" — couleur brown

### 1.4 Extension de `MessageState`

Ajouter dans `MessageState` :

- `List<SentMessage> _sentMessages` : liste privée, initialement vide
- Getter public `sentMessages` retournant `List.unmodifiable(_sentMessages)`
- Méthode `sendMessage(SentMessage message)` : ajoute à `_sentMessages` et appelle `notifyListeners()`

### 1.5 Transformation de `PersonalMessagesPage` en onglets

La `PersonalMessagesPage` doit devenir un `DefaultTabController` avec 2 onglets :

**Onglet 1 — "Reçus"** : contient exactement le code existant (liste des `PersonalMessage` de la mairie vers le citoyen). Badge rouge si messages non lus. Bouton "Marquer tout comme lu" dans l'AppBar reste.

**Onglet 2 — "Envoyés"** : nouvelle liste des `SentMessage`. Si la liste est vide, afficher un état vide avec icône `Icons.outbox_outlined` et texte "Aucun message envoyé. Écrivez à vos responsables !". Si la liste contient des messages, afficher des `Card` avec `ListTile` :
- Leading : `CircleAvatar` avec les initiales du destinataire et sa couleur associée
- Title : objet du message en gras, suivi du nom du destinataire en `subtitle`
- Trailing : date relative + chip vert "Envoyé"
- Tap sur un message envoyé : ouvre une `SentMessageDetailPage` (voir 1.7)

### 1.6 Bouton FAB pour composer un nouveau message

Sur la `PersonalMessagesPage`, ajouter un `FloatingActionButton` avec l'icône `Icons.edit_outlined` et le label "Écrire". Ce bouton est visible sur les deux onglets. Au tap, naviguer vers `ComposeMessagePage` via `Navigator.push`.

### 1.7 Page de composition `ComposeMessagePage`

C'est un `Scaffold` avec `AppBar` titrée "Nouveau message". Le corps est un formulaire scrollable avec les champs suivants :

**Champ 1 — Sélection du destinataire :**
Interface de sélection en deux étapes. D'abord, afficher 4 `ChoiceChip` horizontaux filtrables : "Services Mairie", "Chefs de Quartier", "Conseillers", "Autres". Selon le chip sélectionné, afficher la sous-liste filtrée de `kRecipients` sous forme de `ListTile` tappables. Le destinataire sélectionné s'affiche en haut du formulaire dans un chip avec son avatar et son nom, avec une croix pour désélectionner.

Ce champ est obligatoire. Si non rempli, la validation bloque la soumission avec un message d'erreur "Veuillez sélectionner un destinataire".

**Champ 2 — Objet du message :**
`TextFormField` avec label "Objet", limite 100 caractères, validation obligatoire (message : "L'objet est obligatoire"). Un compteur de caractères s'affiche sous le champ.

**Champ 3 — Corps du message :**
`TextFormField` multiligne, `maxLines: 8`, `minLines: 5`, label "Votre message", validation obligatoire avec minimum 20 caractères (message : "Votre message doit contenir au moins 20 caractères"). Un compteur de caractères s'affiche.

**Bouton de soumission :**
`ElevatedButton` pleine largeur avec texte "Envoyer le message" et icône `Icons.send`. Au tap, si validation réussit :
1. Créer un `SentMessage` avec `DateTime.now()` comme date
2. Appeler `context.read<MessageState>().sendMessage(message)`
3. Afficher un `AlertDialog` de confirmation intitulé "Message envoyé !" avec le corps : "Votre message a été transmis à [nom du destinataire]. Vous recevrez une réponse dans les meilleurs délais." et un bouton "OK" qui ferme le dialog et retourne à `PersonalMessagesPage` (via `Navigator.pop` x2 si nécessaire)

### 1.8 Page de détail message envoyé `SentMessageDetailPage`

`Scaffold` simple avec `AppBar` titrée "Message envoyé". Corps : `Column` avec :
- Card affichant : destinataire (avatar + nom + titre), date et heure d'envoi formatées
- Divider
- Text de l'objet en `titleLarge`
- Text du corps du message en `bodyMedium`
- Chip vert centré "✓ Envoyé" en bas

Pas de bouton répondre depuis cette page.

### 1.9 Ajout dans le drawer

Dans `AppDrawer`, ajouter une entrée "Écrire à un responsable" avec icône `Icons.forward_to_inbox_outlined` qui navigue directement vers `ComposeMessagePage`. Cette entrée se place juste après "Mon Profil" dans la liste du drawer.

---

## TÂCHE 2 — INTÉGRATION PHARMACIES, HÔPITAUX ET FORCES DE L'ORDRE DANS LES SERVICES LOCAUX

**Priorité : HAUTE**
**Fichier principal : `services.dart`**
**Impact : Fort**

### 2.1 Stratégie d'implémentation

Ne pas créer de nouveaux modules. Étendre le module `ServicePage` existant en ajoutant de nouvelles catégories et en enrichissant le modèle `Service` pour supporter des sous-types et des métadonnées spécifiques à la santé et à la sécurité.

### 2.2 Enrichissement du modèle `Service`

Ajouter les champs optionnels suivants au modèle `Service` existant :

- `isOnDuty` : `bool` (défaut : `false`) — true si pharmacie de garde ou service d'urgence 24h/24
- `openingHours` : `String?` — horaires d'ouverture (ex: "Lun-Sam 8h-20h")
- `emergencyPhone` : `String?` — numéro d'urgence spécifique si différent du téléphone principal
- `serviceSubtype` : `String?` — sous-catégorie (ex: `'pharmacie'`, `'hôpital'`, `'commissariat'`, `'gendarmerie'`, `'pompiers'`)
- `quartier` : `String?` — quartier de localisation dans Douala 5e

Le champ `isPremium` existant sera réutilisé pour marquer les pharmacies de garde (isPremium = true → affichage badge "DE GARDE" au lieu de "Premium").

### 2.3 Nouvelles catégories dans `ServicePage`

La `TabBar` de `ServicePage` doit être étendue avec 2 nouvelles catégories :

Liste complète des onglets (dans l'ordre) : "Tous", "Agriculture", "Alimentation", "Banques", **"Santé"**, **"Urgences & Sécurité"**, "Autres"

### 2.4 Données statiques — Catégorie "Santé" (pharmacies + hôpitaux)

Créer une liste statique `kHealthServices` dans `services.dart`. Elle doit contenir des données crédibles pour Douala 5e. Nommer les établissements de manière réaliste. Les données de contact peuvent être des numéros fictifs mais au format camerounais (6XXXXXXXX ou 2XXXXXXXX).

**Pharmacies (au minimum 6 entrées) :**

Chaque pharmacie doit avoir : `name` (ex: "Pharmacie de la Paix — PK10"), `description` avec mention des services (vente de médicaments, conseils pharmaceutiques, produits parapharmaceutiques), `phone` au format +237, `location` avec quartier précis (ex: "Rue Principale, PK10, face à la station Total"), `category: 'Santé'`, `serviceSubtype: 'pharmacie'`, `quartier`, `openingHours`, `isOnDuty` (2 à 3 pharmacies marquées comme de garde avec `isOnDuty: true` et `isPremium: true`).

Noms suggérés pour les pharmacies : Pharmacie de la Paix (PK10), Pharmacie Sainte Cécile (Logbessou), Pharmacie du Carrefour (PK8), Pharmacie Bonne Santé (Ndogbong), Pharmacie de l'Espoir (Japoma), Pharmacie Centrale (PK12), Pharmacie de la Grâce (Cité des Palmiers), Pharmacie du Progrès (Mbanya).

**Hôpitaux et centres de santé (au minimum 5 entrées) :**

Chaque établissement : `name`, `description` avec spécialités (ex: "Soins généraux, maternité, pédiatrie, urgences 24h/24"), `phone`, `emergencyPhone` si urgences disponibles, `location`, `category: 'Santé'`, `serviceSubtype: 'hôpital'` ou `'centre_de_santé'`, `openingHours`, `isOnDuty: true` pour les urgences 24h/24.

Noms suggérés : District de Santé de Douala 5e, Centre de Santé Intégré de Logbessou, Centre Médical PK10, Clinique de la Famille (Ndogbong), Centre de Santé Japoma, Maternité Sainte Anne (PK8).

### 2.5 Données statiques — Catégorie "Urgences & Sécurité"

Créer une liste statique `kSecurityServices` dans `services.dart`. Données au format réel du Cameroun.

**Commissariats (au minimum 3 entrées) :**
- Commissariat du 5e Arrondissement (commissariat principal) : `serviceSubtype: 'commissariat'`, `isOnDuty: true`, `openingHours: '24h/24 - 7j/7'`, `emergencyPhone: '117'`
- Poste de Police de Logbessou
- Poste de Police de PK10

**Gendarmerie (au minimum 2 entrées) :**
- Brigade de Gendarmerie de Douala 5e : `serviceSubtype: 'gendarmerie'`, `isOnDuty: true`, `openingHours: '24h/24 - 7j/7'`, `emergencyPhone: '116'`
- Poste de Gendarmerie de Japoma

**Services d'urgence (au minimum 2 entrées) :**
- Sapeurs-Pompiers de Douala (secteur 5e) : `serviceSubtype: 'pompiers'`, `emergencyPhone: '118'`, `isOnDuty: true`
- SAMU/Urgences Médicales : `serviceSubtype: 'samu'`, `emergencyPhone: '15'` ou numéro local, `isOnDuty: true`

### 2.6 Affichage spécifique pour les services de garde

Dans le widget `ServiceCard` (ou l'équivalent utilisé dans `ServicePage`), modifier la logique d'affichage du badge `isPremium` de la manière suivante :

- Si `category == 'Santé'` et `isPremium == true` : afficher un badge **orange** avec texte "DE GARDE" (icône `Icons.access_time` + texte) au lieu du badge "Premium" habituel.
- Si `category == 'Urgences & Sécurité'` et `isOnDuty == true` : afficher un badge **rouge** avec texte "24H/24" (icône `Icons.emergency` ou `Icons.security`).
- Pour tous les autres services : comportement actuel inchangé.

### 2.7 Enrichissement de la `DetailPage` pour santé et sécurité

La `DetailPage` partagée doit afficher des informations additionnelles conditionnellement, selon le `serviceSubtype` :

**Pour les pharmacies :**
- Section "Horaires d'ouverture" avec icône `Icons.schedule` affichant `openingHours`
- Si `isOnDuty == true` : bandeau orange en haut de la page avec texte "⏰ PHARMACIE DE GARDE — Ouverte cette nuit"

**Pour les hôpitaux :**
- Section "Urgences" avec `emergencyPhone` en grand et bouton `ElevatedButton` rouge "Appeler les urgences" (action : `launchUrl('tel:${emergencyPhone}')` via `url_launcher` package — si non disponible, copier dans presse-papier avec `Clipboard.setData`)
- Section "Horaires" avec `openingHours`

**Pour commissariats, gendarmerie, pompiers, samu :**
- Bandeau rouge en haut : "Service d'urgence : [emergencyPhone]" avec bouton "Appeler maintenant"
- Remplacer le bouton "Contacter" standard par un bouton "Signaler une urgence" en rouge

**Pour TOUS les services de santé et sécurité :**
- Ajouter un bouton "Envoyer un message" qui pré-renseigne `ComposeMessagePage` avec le nom du service comme destinataire. Note : comme ces services ne sont pas dans la liste `kRecipients`, créer un `Recipient` temporaire à partir des données du `Service` et passer ce `Recipient` en paramètre à `ComposeMessagePage` (qui doit accepter un paramètre optionnel `Recipient? preselectedRecipient`).

---

## TÂCHE 3 — CONFIRMATION NUMÉROTÉE DES SIGNALEMENTS

**Priorité : HAUTE**
**Fichier principal : `signaler.dart`**
**Impact : Fort (psychologique et politique)**

### 3.1 Objectif

Remplacer le simple `SnackBar` de confirmation post-signalement par un `AlertDialog` affichant un numéro de référence unique. Cela crée la perception que le signalement est enregistré et traité, même sans backend.

### 3.2 Logique de génération du numéro de référence

Au moment de la soumission du formulaire (après validation de tous les champs obligatoires), générer un identifiant de la forme : `'SIG-2026-XXXX'` où `XXXX` est un nombre aléatoire à 4 chiffres entre 1000 et 9999. Utiliser `Random().nextInt(9000) + 1000` du package `dart:math`.

### 3.3 Remplacement du SnackBar par un AlertDialog

Après génération du numéro, afficher un `AlertDialog` avec :

**Titre :** "Signalement enregistré ✓" avec icône `Icons.check_circle` en vert à gauche du texte

**Corps du dialog (Column) :**
1. Text "Votre signalement a bien été enregistré par les services techniques de la Mairie de Douala 5e." — style `bodyMedium`
2. SizedBox (hauteur 12)
3. Container avec fond `Colors.blue.shade50` et bordure bleue, contenant :
   - Text "Numéro de référence" en `labelSmall` gris
   - Text du numéro généré (ex: `'SIG-2026-4271'`) en `titleLarge` bleu, gras, centré
4. SizedBox (hauteur 12)
5. Text "Conservez ce numéro pour suivre l'avancement de votre signalement dans la section **Suivi de dossier**." — style `bodySmall` gris, avec "Suivi de dossier" en gras
6. SizedBox (hauteur 8)
7. Text "Un agent technique vous contactera si nécessaire." — style `bodySmall` italique

**Actions du dialog :**
- Bouton "Copier le numéro" (TextButton) : copie le numéro dans le presse-papier (`Clipboard.setData`) puis ferme le dialog
- Bouton "Fermer" (ElevatedButton) : ferme le dialog et réinitialise le formulaire

### 3.4 Réinitialisation post-soumission

Après fermeture du dialog (via l'un ou l'autre bouton), réinitialiser complètement le formulaire : vider tous les champs, remettre `_selectedCategory` à null, effacer la photo, remettre `_currentPosition` à null et vider l'affichage de la carte.

---

## TÂCHE 4 — ADAPTATION DES DONNÉES À DOUALA 5E

**Priorité : HAUTE**
**Fichiers concernés : tous les fichiers contenant des données statiques**
**Impact : Crédibilité lors de la démo**

### 4.1 Remplacement de "Douala 2e" par "Douala 5e"

Rechercher et remplacer dans tous les fichiers Dart toutes les occurrences de "Douala 2e" par "Douala 5e". Vérifier aussi les variantes : "Douala IIe", "2ème arrondissement", etc.

### 4.2 Données fictives du Fil d'actualité (HomePage)

Remplacer les posts existants par des posts crédibles pour Douala 5e. Créer au minimum 5 posts réalistes, par exemple :

**Post 1 :** Auteur "Mairie de Douala 5e", contenu : Annonce de travaux de réhabilitation de la voirie au quartier Logbessou (tronçon PK8-PK10). Début des travaux prévu la semaine prochaine. Durée estimée : 3 semaines.

**Post 2 :** Auteur "Service Hygiène — Mairie Douala 5e", contenu : Campagne de salubrité publique dans les quartiers Ndogbong et Mbanya ce samedi. Les riverains sont invités à déposer leurs déchets encombrants sur les points de collecte désignés.

**Post 3 :** Auteur "Cabinet du Maire — Douala 5e", contenu : Le Maire remercie les populations pour leur participation massive à la réunion de consultation citoyenne du 28 février. Plus de 300 personnes présentes. Vos préoccupations ont été enregistrées et seront traitées.

**Post 4 :** Auteur "Service État Civil — Mairie Douala 5e", contenu : Rappel : les demandes d'actes de naissance, de mariage et de décès peuvent désormais être initiées en ligne via l'application MyCity (module Suivi de dossier). Évitez les files d'attente !

**Post 5 :** Auteur "Commission des Travaux — Douala 5e", contenu : Réception officielle du nouveau groupe électrogène du Centre de Santé de Logbessou, financé sur le budget municipal 2025-2026. La mairie tient ses engagements !

### 4.3 Données fictives du module Messages (mairie → citoyens)

Mettre à jour les `PersonalMessage` existants pour qu'ils correspondent à Douala 5e :

- Expéditeur "Service Urbanisme — Mairie de Douala 5e", objet : "Votre demande de permis de construire — Réf. PC-2026-0142"
- Expéditeur "Service Technique — Mairie de Douala 5e", objet : "Suite à votre signalement du 20 février — Réf. SIG-2026-0089"
- Expéditeur "Cabinet du Maire — Douala 5e", objet : "Invitation — Réunion de quartier Logbessou — 10 mars 2026"

### 4.4 Données fictives des Alertes

Mettre à jour les alertes pour correspondre à des situations réelles de Douala 5e :

- Alerte HIGH : "Coupure d'eau — Quartiers PK10, PK12" — travaux sur le réseau AES-SONEL/CDE, durée 48h estimée
- Alerte MEDIUM : "Marché hebdomadaire déplacé" — le marché du samedi de Ndogbong temporairement déplacé pour cause de réhabilitation de la voirie
- Alerte LOW : "Réunion de quartier — Japoma" — réunion mensuelle du comité de quartier le 15 mars à 18h

### 4.5 Noms dans le Profil utilisateur

Remplacer "John Doe" par "Duplex Mbarga" (nom typiquement camerounais). Adresse : "Rue des Flamboyants, Quartier Logbessou, Douala 5e". Téléphone au format camerounais : "+237 6XX XXX XXX".

### 4.6 Données du module Emplois locaux

Remplacer les entreprises fictives existantes par des noms d'entreprises crédibles pour Douala 5e (types PME locales, commerces, petites industries). Localisation systématiquement en Douala 5e avec quartiers réels. Salaires en FCFA dans des fourchettes réalistes (150 000 — 500 000 FCFA selon le poste).

---

## TÂCHE 5 — ANNUAIRE DES RESPONSABLES MUNICIPAUX

**Priorité : HAUTE**
**Nouveau fichier : `responsables.dart`**
**Impact : Très Fort (humanise les élus RDPC)**

### 5.1 Objectif politique

Créer un module qui affiche les visages et coordonnées des responsables municipaux de Douala 5e. C'est l'une des fonctionnalités à fort impact politique : rendre les représentants accessibles et visibles renforce le sentiment de proximité avec la mairie.

### 5.2 Nouveau fichier `responsables.dart`

Créer ce fichier qui contiendra le modèle, les données statiques et le widget de page.

### 5.3 Modèle `Official`

- `id` : String
- `name` : String — nom complet
- `title` : String — titre officiel (ex: "Maire de Douala 5e")
- `role` : String — description du rôle (ex: "Responsable de l'administration de l'arrondissement")
- `phone` : String — numéro de téléphone (peut être le numéro de son secrétariat)
- `email` : String? — email optionnel
- `photoPath` : String? — chemin vers image locale (null si pas de photo → afficher avatar avec initiales)
- `type` : String — valeurs : `'elu'`, `'administratif'`, `'quartier'`
- `quartier` : String? — quartier si chef de quartier
- `bio` : String? — courte biographie ou message aux citoyens (1-2 phrases)
- `engagements` : `List<String>` — liste de 2-3 engagements ou priorités d'action

### 5.4 Données statiques `kOfficials`

Créer la liste avec au minimum les responsables suivants :

**Type `'elu'` — Élus :**
- Maire de Douala 5e (nom fictif crédible, ex: "Gabriel Ekwalla Dibong") — titre : "Maire de l'Arrondissement de Douala 5e" — bio : "Élu en 2020, engagé pour le développement durable du 5e arrondissement." — engagements : ["Réhabilitation des voiries", "Accès à l'eau potable", "Développement économique local"]
- 1er Adjoint au Maire — titre : "Premier Adjoint au Maire, chargé des travaux"
- 2e Adjoint au Maire — titre : "Deuxième Adjointe au Maire, chargée des affaires sociales"
- Secrétaire Général de la Mairie — titre : "Secrétaire Général"

**Type `'administratif'` — Chefs de service :**
- Chef du Service Technique — responsable des infrastructures et voirie
- Chef du Service d'État Civil — responsable des actes d'état civil
- Chef du Service de l'Urbanisme
- Chef du Service de l'Hygiène
- Receveur Municipal

**Type `'quartier'` — Chefs de quartier (les mêmes que dans les destinataires de messages, avec plus de détails) :**
- Au minimum 5 chefs de quartier avec leurs engagements locaux

### 5.5 Widget `OfficialDirectoryPage`

**AppBar** : titre "Nos Responsables", avec icône `Icons.people_outline` dans le leading si nécessaire.

**En-tête** : Un bandeau vert avec le texte "Vos représentants sont à votre service. N'hésitez pas à les contacter." — icône `Icons.handshake_outlined`.

**Filtres** : 3 `FilterChip` horizontaux : "Élus", "Services", "Chefs de quartier". Par défaut tous sélectionnés. Permettent de filtrer la liste affichée. Ces chips sont dans une `SingleChildScrollView` horizontal.

**Liste principale** : `ListView` de `OfficialCard`. Chaque card présente :
- Leading : `CircleAvatar` grand (radius 28) avec photo si disponible, sinon initiales du nom sur fond de couleur selon le type (vert pour élus, bleu pour administratifs, orange pour chefs de quartier)
- Titre : nom complet en gras
- Sous-titre : titre du poste, en gris
- Trailing : icône `Icons.chevron_right`
- Si `type == 'elu'` : ajouter un badge "ÉLU" en vert clair en superposition sur l'avatar

Tap sur une card → `OfficialDetailPage`

**Bouton rapide en bas de page** : `ElevatedButton` centré "Écrire à un responsable" qui navigue vers `ComposeMessagePage`.

### 5.6 Page de détail `OfficialDetailPage`

`Scaffold` avec `SliverAppBar` (réutiliser le pattern existant dans l'app) :

**En-tête visuelle** : grand `CircleAvatar` centré (radius 60) sur fond coloré selon le type, avec les initiales ou la photo. En dessous : nom complet en `headlineMedium`, titre en `titleSmall` gris.

**Section Bio** (si `bio != null`) : card avec icône `Icons.person_outline` et texte de la bio.

**Section Engagements** (si liste non vide) : card titrée "Ses engagements" avec liste à puces des engagements (utiliser `ListTile` avec `Icons.check_circle_outline` en leading vert).

**Section Contact** : card titrée "Contact" avec :
- Icône téléphone + numéro cliquable (lancer appel téléphonique)
- Icône email + email si disponible

**Bouton d'action** : `ElevatedButton` pleine largeur "Lui écrire un message" qui pré-remplit `ComposeMessagePage` avec cet official comme destinataire (créer un `Recipient` temporaire depuis les données `Official`).

### 5.7 Intégration dans la navigation

- Ajouter la route `/responsables` dans `main.dart` → `OfficialDirectoryPage`
- Ajouter dans `AppDrawer` une entrée "Nos Responsables" avec icône `Icons.account_balance_outlined`, positionnée juste avant "Mon Profil" ou en 2e position
- Sur la `HomePage` (fil d'actualité), ajouter une `Card` horizontale scrollable "Vos Élus" au-dessus du fil d'actualité, montrant les avatars des 4 principaux élus avec leur nom court, tappable → `OfficialDirectoryPage`. Ce widget se place entre le carrousel et la liste des posts.

---

## TÂCHE 6 — SECTION "TRAVAUX ET PROJETS EN COURS"

**Priorité : MOYENNE-HAUTE**
**Nouveau fichier : `projets.dart`**
**Impact : Fort (preuve tangible de l'action municipale)**

### 6.1 Objectif politique

Afficher les chantiers, réalisations et projets de la commune avec leur niveau d'avancement. Transforme les discours politiques en données visuelles vérifiables.

### 6.2 Modèle `MunicipalProject`

- `id` : String
- `title` : String — titre du projet
- `description` : String — description détaillée
- `quartiers` : `List<String>` — quartiers concernés
- `status` : String — valeurs : `'en_cours'`, `'termine'`, `'planifie'`
- `progressPercent` : int — 0 à 100
- `startDate` : DateTime
- `expectedEndDate` : DateTime?
- `completionDate` : DateTime? — si terminé
- `budget` : String? — budget alloué en FCFA (ex: "45 000 000 FCFA")
- `responsibleService` : String — service de la mairie responsable
- `imageUrl` : String — image illustrative (utiliser picsum.photos comme dans le reste de l'app)
- `category` : String — valeurs : `'voirie'`, `'eau'`, `'eclairage'`, `'sante'`, `'education'`, `'environnement'`, `'securite'`

### 6.3 Données statiques `kProjects`

Créer au minimum 8 projets réalistes pour Douala 5e :

**Projets terminés (3) :**
1. "Bitumage de la Rue des Manguiers — Logbessou" — voirie — 100% — budget 35M FCFA — Service Technique
2. "Installation de l'éclairage public — Carrefour PK10" — éclairage — 100% — 18M FCFA
3. "Construction du préau du marché de Ndogbong" — infrastructure — 100% — 22M FCFA

**Projets en cours (4) :**
1. "Réhabilitation de la voirie PK8-PK10 (tronçon principal)" — voirie — 65% — budget 78M FCFA
2. "Extension du réseau d'adduction d'eau — Japoma" — eau — 40%
3. "Construction du centre multifonctionnel de Logbessou" — infrastructure — 25%
4. "Réhabilitation du Centre de Santé de PK12" — santé — 55%

**Projets planifiés (2) :**
1. "Création d'une aire de jeux — Quartier Cité des Palmiers" — environnement — 0%
2. "Installation de caméras de surveillance aux carrefours principaux" — sécurité — 0%

### 6.4 Widget `ProjectsPage`

**AppBar** : titre "Travaux & Projets", action : bouton filtre icône `Icons.filter_list`

**En-tête statistique** : Row de 3 mini-cards colorées montrant :
- Nombre de projets terminés (fond vert)
- Nombre en cours (fond orange)
- Nombre planifiés (fond bleu)

**Filtres par statut** : 3 `ChoiceChip` : "Tous", "En cours", "Terminés". Par défaut : "En cours" sélectionné.

**Liste** : `ListView` de `ProjectCard` :
- Image en haut (hauteur 120px, comme dans les autres cards de l'app)
- Overlay coloré selon statut : vert pour terminé, orange pour en cours, bleu pour planifié
- Badge statut en haut à droite de l'image
- Titre en gras
- Quartiers concernés sous forme de chips compacts
- `LinearProgressIndicator` coloré (vert si 100%, orange sinon) avec pourcentage affiché
- Service responsable en gris

Tap → `ProjectDetailPage`

### 6.5 Page de détail `ProjectDetailPage`

Réutilise le pattern `SliverAppBar` avec image. Corps :
- Statut + date début et fin prévue
- `LinearProgressIndicator` grande, avec label "Avancement : X%"
- Description complète
- Section "Quartiers concernés" : chips des quartiers
- Section "Budget" si disponible : icône `Icons.account_balance_wallet` + montant
- Section "Service responsable" : nom du service + bouton "Contacter ce service" (pré-remplit `ComposeMessagePage`)
- Galerie photos si disponible

### 6.6 Intégration dans la navigation

- Route `/projets` dans `main.dart`
- Entrée "Travaux & Projets" dans `AppDrawer` avec icône `Icons.construction_outlined`
- Sur la `HomePage`, ajouter une section "Projets phares" entre le carrousel et "Vos Élus" : 3 cards horizontales scrollables montrant les 3 projets en cours les plus avancés, avec bouton "Voir tout" → `/projets`

---

## TÂCHE 7 — FINALISATION DU MODULE SONDAGES CITOYENS

**Priorité : MOYENNE**
**Fichier principal : `citizen_surveys.dart`**
**Impact : Fort (participation citoyenne encadrée et safe)**

### 7.1 Contexte

Le fichier `citizen_surveys.dart` existe déjà, son state `SurveyState` est déjà dans le `MultiProvider` de `main.dart`. Il suffit d'implémenter le contenu de la page et de l'associer à sa route `/sondages`.

### 7.2 Modèle `Survey`

S'il n'existe pas encore dans `citizen_surveys.dart`, créer :

- `id` : String
- `title` : String — question principale du sondage
- `description` : String — contexte du sondage
- `options` : `List<SurveyOption>` — liste des choix possibles
- `createdAt` : DateTime
- `expiresAt` : DateTime? — date de clôture
- `isActive` : bool
- `totalVotes` : int — nombre total de votes (fictif)
- `category` : String

**Modèle `SurveyOption` :**
- `id` : String
- `label` : String — texte de l'option
- `voteCount` : int — nombre de votes fictifs

**Extension de `SurveyState` :**
- `List<Survey> _surveys` — liste des sondages actifs et passés
- `Map<String, String> _userVotes` — map `surveyId → optionId` pour garder trace des votes de l'utilisateur dans la session
- Méthode `vote(String surveyId, String optionId)` : ajoute le vote à `_userVotes`, incrémente `voteCount` de l'option choisie et le `totalVotes` du sondage, appelle `notifyListeners()`
- Getter `hasVoted(String surveyId)` : retourne true si surveyId dans `_userVotes`
- Getter `getUserVote(String surveyId)` : retourne l'optionId choisi ou null

### 7.3 Données statiques des sondages

Créer `kSurveys`, liste de 4 sondages :

**Sondage 1 (actif) :** "Quelle est votre priorité pour les investissements 2026 dans notre commune ?" — options : Voirie et transports (votes fictifs : 312), Accès à l'eau potable (245), Sécurité publique (198), Santé et centres médicaux (187), Environnement et espaces verts (143) — totalVotes : 1085

**Sondage 2 (actif) :** "Êtes-vous satisfait de la propreté dans votre quartier ?" — options : Très satisfait (89), Satisfait (156), Peu satisfait (234), Pas du tout satisfait (178) — totalVotes : 657

**Sondage 3 (actif) :** "L'application MyCity vous est-elle utile ?" — options : Très utile (423), Utile (267), Peu utile (45), Pas utile (12) — totalVotes : 747

**Sondage 4 (clôturé) :** "Avez-vous utilisé le module Suivi de dossier ?" — résultats affichés seulement — `isActive: false`

### 7.4 Widget `CitizenSurveysPage`

**AppBar** : titre "Sondages citoyens", action : badge avec nombre de sondages actifs

**En-tête** : Text explicatif "Votre avis compte. Participez aux sondages de votre commune et contribuez aux décisions municipales."

**Section "Sondages en cours"** :
- `ListView` non-scrollable dans un `Column` (ou `ListView` séparée)
- Chaque sondage affiché dans une `Card` avec :
  - Titre du sondage en gras
  - Date de clôture si disponible ("Se termine le X")
  - Nombre de participants déjà ("X participants")
  - Bouton "Participer" → ouvre `SurveyVotePage` si pas encore voté
  - Si déjà voté : afficher directement les résultats sous forme de barres de progression colorées avec les pourcentages

**Section "Sondages passés"** (collapsible avec `ExpansionTile`) :
- Sondages avec `isActive: false`
- Affichage des résultats finaux uniquement

### 7.5 Page de vote `SurveyVotePage`

- Afficher la question en `titleLarge`
- Description en `bodyMedium` gris
- Liste des options sous forme de `RadioListTile` (un seul choix possible)
- Bouton "Valider mon vote" (désactivé si aucune option sélectionnée)
- Au vote : animation de transition, puis affichage des résultats avec les pourcentages mis à jour
- Les résultats : barres `LinearProgressIndicator` avec label et pourcentage pour chaque option. L'option choisie par l'utilisateur est mise en surbrillance (borde ou fond coloré distinctif)
- Message "Merci pour votre participation !" avec icône check verte
- Bouton retour

### 7.6 Intégration

- Vérifier que la route `/sondages` est bien déclarée dans `main.dart` et pointe vers `CitizenSurveysPage`
- Ajouter un badge numérique sur l'entrée "Sondages" du `AppDrawer` indiquant le nombre de sondages actifs auxquels l'utilisateur n'a pas encore participé (en rouge)
- Sur la `HomePage`, ajouter une mini-card "Sondage du moment" au bas du fil d'actualité, montrant le sondage le plus récent avec un bouton "Voter maintenant" → `SurveyVotePage`

---

## TÂCHE 8 — GUIDE DES DÉMARCHES ADMINISTRATIVES

**Priorité : MOYENNE**
**Nouveau fichier : `demarches.dart`**
**Impact : Moyen-Fort (réduction de la frustration bureaucratique)**

### 8.1 Objectif

Fournir un guide statique clair et simple des procédures administratives courantes à la mairie de Douala 5e. Répond directement au besoin de "facilité d'accès aux services".

### 8.2 Modèle `AdminProcedure`

- `id` : String
- `title` : String — nom de la démarche (ex: "Acte de naissance")
- `category` : String — valeurs : `'etat_civil'`, `'urbanisme'`, `'fiscal'`, `'social'`, `'autre'`
- `description` : String — description courte
- `steps` : `List<String>` — étapes de la procédure numérotées
- `requiredDocuments` : `List<String>` — pièces à fournir
- `cost` : String — montant en FCFA ou "Gratuit"
- `processingTime` : String — délai estimé (ex: "3 à 5 jours ouvrables")
- `service` : String — service compétent de la mairie
- `openingHours` : String — horaires du service

### 8.3 Données statiques `kProcedures`

Créer au minimum 10 procédures :

**État Civil :**
1. Acte de naissance — documents : livret de famille ou jugement supplétif, pièce d'identité des parents, certificat de naissance de la maternité — délai : 24h — gratuit
2. Acte de mariage — documents : pièces d'identité des époux, extrait de naissance de moins de 3 mois des époux, certificat de célibat, témoins — délai : 5 à 10 jours
3. Acte de décès — documents : certificat médical de décès, pièce d'identité du déclarant, pièce d'identité du défunt — délai : 24h — gratuit
4. Certificat de résidence — documents : pièce d'identité, formulaire à remplir sur place — délai : immédiat — 500 FCFA

**Urbanisme :**
5. Permis de construire — liste des documents techniques, plans, titre foncier — délai : 30 à 60 jours — coût selon superficie
6. Certificat d'urbanisme — documents requis — délai : 15 jours

**Fiscal :**
7. Paiement de l'impôt libératoire — date limite, comment payer, conséquences du non-paiement
8. Exonération fiscale (critères)

**Social :**
9. Carte d'invalidité (via service des affaires sociales)
10. Demande d'aide sociale d'urgence

### 8.4 Widget `AdminProceduresPage`

**AppBar** : titre "Démarches administratives", action : icône recherche

**Barre de recherche** (si icône recherche tappée, ou intégrée directement) : recherche en temps réel sur `title` et `description`.

**Filtres par catégorie** : `TabBar` avec onglets : "Toutes", "État Civil", "Urbanisme", "Fiscal", "Social"

**Liste** : `ExpansionTile` pour chaque procédure (liste compacte, expansible au tap) :
- Titre : nom de la démarche
- Leading : icône selon catégorie (ex: `Icons.family_restroom` pour état civil, `Icons.home_work_outlined` pour urbanisme)
- Trailing : chip affichant le délai estimé

**Contenu expanded** de chaque `ExpansionTile` :
- Card "Pièces à fournir" : liste avec `Icons.check_box_outlined` devant chaque document
- Card "Étapes" : liste numérotée des étapes
- Row : chip "Délai : X jours" + chip "Coût : X FCFA"
- Text "Service compétent : [service]" + horaires
- Bouton "Contacter ce service" → `ComposeMessagePage` pré-rempli

### 8.5 Intégration

- Route `/demarches` dans `main.dart`
- Entrée "Démarches administratives" dans `AppDrawer` avec icône `Icons.description_outlined`
- Sur la `DetailPage` des Services municipaux (dans le répertoire des responsables), ajouter un lien "Voir les démarches" → `/demarches`

---

## TÂCHE 9 — AMÉLIORATION DU FIL D'ACTUALITÉ (Actions Like/Commenter)

**Priorité : BASSE-HAUTE** (impact démo fort, effort minimal)
**Fichier principal : `main.dart`**

### 9.1 Implémentation du compteur Like local

Dans `PostCard` (ou le widget équivalent qui affiche chaque post), transformer le bouton Like en `StatefulWidget` ou gérer l'état local via `StatefulWidget` parent.

Logique : maintenir un `bool _isLiked` et un `int _likeCount` (initialisé à la valeur du modèle `Post.likes`). Au tap sur le bouton like :
- Si `_isLiked == false` : passer à `true`, incrémenter `_likeCount`, changer l'icône de `Icons.thumb_up_outlined` à `Icons.thumb_up` et la couleur de gris à bleu primaire, avec une micro-animation `AnimatedSwitcher`
- Si `_isLiked == true` : inverser (unlike), décrémenter, revenir à l'icône outline et grise

Le nombre de likes est affiché à côté de l'icône (ex: "142 J'aime").

### 9.2 Bouton Commenter — dialog simple

Au tap sur le bouton "Commenter" : afficher un `showModalBottomSheet` avec :
- Title "Laisser un commentaire"
- `TextField` multiligne avec hint "Votre commentaire..."
- Bouton "Publier" (bleu) qui ferme le sheet et affiche un `SnackBar` "Commentaire publié !"
- Le compteur de commentaires s'incrémente localement

### 9.3 Bouton Partager

Au tap sur le bouton "Partager" : afficher un `SnackBar` avec texte "Partage de la publication..." (comportement minimal pour la démo). Ne pas implémenter `Share` package pour éviter une dépendance supplémentaire.

---

## TÂCHE 10 — MON ESPACE CITOYEN (tableau de bord personnel)

**Priorité : BASSE** (si le temps le permet)
**Fichier principal : `profile.dart`**

### 10.1 Objectif

Ajouter dans la page profil une section "Mon activité" qui récapitule les interactions du citoyen avec la mairie, créant un sentiment d'appartenance et d'acteur de la vie municipale.

### 10.2 Implémentation

Dans `ProfilePage`, sous les informations personnelles existantes, ajouter un `Card` titrée "Mon activité citoyenne" contenant un `Column` de `ListTile` statiques :

- `Icons.flag_outlined` — "Mes signalements" — trailing : chip bleu "2 envoyés"
- `Icons.lightbulb_outline` — "Mes suggestions" — trailing : chip bleu "1 envoyée"
- `Icons.outbox_outlined` — "Mes messages envoyés" — trailing : chip dynamique avec `context.watch<MessageState>().sentMessages.length`
- `Icons.how_to_vote_outlined` — "Mes sondages" — trailing : chip selon votes en session

Chaque `ListTile` est tappable et navigue vers la section correspondante.

---

## CONSIDÉRATIONS GÉNÉRALES D'IMPLÉMENTATION

### Gestion des données statiques

Toutes les nouvelles listes de données statiques (`kRecipients`, `kHealthServices`, `kSecurityServices`, `kOfficials`, `kProjects`, `kProcedures`, `kSurveys`) doivent être déclarées comme constantes (`const` ou `final`) au niveau du fichier, hors de toute classe, dans leurs fichiers Dart respectifs. Elles ne passent pas par Provider car elles ne sont pas modifiables par l'utilisateur (sauf `kSurveys` dont les `voteCount` sont dynamiques — ceux-là passent par `SurveyState`).

### Cohérence visuelle

Chaque nouveau module doit respecter scrupuleusement les patterns UI existants de l'application :
- `SliverAppBar` avec image et dégradé sombre pour les pages de détail
- `Card` avec `ListTile` et `CircleAvatar` pour les listes
- `ElevatedButton` pleine largeur pour les actions principales
- `TextButton` pour les actions secondaires
- `SnackBar` pour les confirmations légères
- `AlertDialog` pour les confirmations importantes

### Couleurs des types

Utiliser une convention cohérente pour les types de responsables/services à travers toute l'app :
- Élus/Politique : `Colors.green.shade700`
- Services Mairie : couleur primaire de l'app (`Color.fromARGB(255, 150, 171, 233)`)
- Chefs de quartier : `Colors.orange.shade700`
- Santé : `Colors.teal`
- Sécurité/Urgences : `Colors.red.shade700`
- Juridique/Admin : `Colors.brown`

### Nouvelles routes à ajouter dans `main.dart`

```
'/responsables' → OfficialDirectoryPage
'/projets'      → ProjectsPage
'/demarches'    → AdminProceduresPage
```

Toutes les nouvelles pages accédées depuis le `AppDrawer` ne sont PAS encapsulées dans `MainContainer` (pattern identique aux routes `/alertes`, `/signaler`, etc. déjà existantes).

### Ordre final des entrées dans `AppDrawer`

1. "Écrire à un responsable" (nouveau) — `Icons.forward_to_inbox_outlined`
2. "Mon Profil" (existant)
3. "Nos Responsables" (nouveau) — `Icons.account_balance_outlined`
4. "Travaux & Projets" (nouveau) — `Icons.construction_outlined`
5. "Démarches administratives" (nouveau) — `Icons.description_outlined`
6. "Alertes" (existant)
7. "Calendrier" (existant)
8. "Signaler" (existant)
9. "Suggérer" (existant)
10. "Sondages" (existant, avec badge)
11. "Emplois locaux" (existant)
12. "Suivi de dossier" (existant)
13. Divider
14. "Déconnexion" (existant)

### Structure enrichie de la HomePage

Dans l'ordre vertical, la `HomePage` doit présenter :

1. `CarouselSlider` (existant, images locales de Douala 5e)
2. Section "Projets phares" — 3 cards horizontales scrollables → `/projets`
3. Section "Vos Élus" — avatars des 4 principaux élus → `/responsables`
4. Mini-card "Sondage du moment" → `SurveyVotePage`
5. Titre "Actualité de votre commune" + liste des `PostCard` (existant)

---

## ORDRE D'IMPLÉMENTATION RECOMMANDÉ

Si le temps est limité, implémenter dans cet ordre strict :

1. **Tâche 4** (Adaptation données Douala 5e) — 30 min — Aucune dépendance
2. **Tâche 3** (Confirmation numérotée signalement) — 30 min — Aucune dépendance
3. **Tâche 2** (Pharmacies/Hôpitaux/Sécurité dans Services) — 60 min — Aucune dépendance
4. **Tâche 1** (Messagerie bidirectionnelle) — 90 min — Nécessite d'avoir fait Tâche 4 pour les noms cohérents
5. **Tâche 5** (Annuaire des responsables) — 60 min — Nécessite d'avoir fait Tâche 1 (ComposeMessagePage)
6. **Tâche 9** (Like/Commenter) — 20 min — Aucune dépendance
7. **Tâche 7** (Sondages) — 45 min — Aucune dépendance
8. **Tâche 6** (Projets municipaux) — 60 min — Aucune dépendance
9. **Tâche 8** (Démarches administratives) — 45 min — Aucune dépendance
10. **Tâche 10** (Mon espace citoyen) — 30 min — Nécessite Tâche 1

**Temps total estimé : environ 7h30** pour l'ensemble. Les tâches 1 à 6 + 9 couvrent l'essentiel de la démo.

---

*Document généré pour usage par agent AI — MyCity Flutter App — Douala 5e — Mars 2026*
*Toutes les implémentations sont frontend uniquement. Aucune connexion backend requise.*
