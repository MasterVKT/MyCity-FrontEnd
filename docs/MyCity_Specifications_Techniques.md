**MY CITY**

Application Mobile Municipale

**DOCUMENTATION DE SPECIFICATIONS TECHNIQUES**

Version 1.0 --- Mars 2026

Commune de Douala 2e, Cameroun

Technologie : Flutter (Dart)

1\. Introduction et Vue d\'ensemble

MyCity est une application mobile développée en Flutter, destinée à être
déployée dans la commune de Douala 2e au Cameroun. Elle constitue un
pont numérique entre l\'administration municipale et les citoyens, en
leur offrant l\'accès à l\'information institutionnelle, aux services
locaux, et en les encourageant à participer activement à la vie de leur
commune.

1.1 Objectifs de l\'application

-   Informer les habitants en temps réel sur la vie municipale et les
    actualités de la commune

-   Alerter les citoyens en cas de situation d\'urgence ou d\'événement
    majeur

-   Présenter les services locaux, commerces et associations de la
    commune

-   Partager le calendrier des événements et activités

-   Permettre aux citoyens de signaler des problèmes urbains
    géolocalisés

-   Recueillir les suggestions des habitants pour améliorer le cadre de
    vie

-   Faciliter la communication entre la mairie et les citoyens via une
    messagerie

-   Permettre le suivi de dossiers administratifs en ligne

-   Proposer un marché virtuel local et des offres d\'emploi

-   Offrir le paiement de taxes municipales en ligne

1.2 Cible

L\'application s\'adresse aux habitants et usagers de la commune de
Douala 2e. Elle est conçue pour être accessible sur smartphones Android
et iOS.

1.3 Technologie

**Framework :** Flutter (Dart)

**Gestion d\'état :** Provider (package provider)

**Cibles de déploiement :** Android et iOS

**Nom du package :** package:mycity

2\. Architecture Technique

2.1 Structure générale

L\'application suit une architecture orientée widgets Flutter avec une
gestion d\'état centralisée via le pattern Provider/ChangeNotifier. Le
point d\'entrée est la fonction main() qui initialise un MultiProvider
avec cinq états globaux, puis lance MyApp.

2.2 Gestion d\'état (State Management)

Cinq classes ChangeNotifier sont instanciées au niveau de la racine de
l\'application :

  -----------------------------------------------------------------------
  **Classe**          **Données gérées**      **Principaux
                                              getters/méthodes**
  ------------------- ----------------------- ---------------------------
  MessageState        Liste des messages      messages, unreadCount,
                      personnels de la mairie markAsRead(),
                                              markAllAsRead()

  NotificationState   Liste des notifications notifications, unreadCount,
                      système                 markAsRead(),
                                              markAllAsRead()

  SurveyState         Sondages citoyens       Gestion des sondages
                                              (citizen_surveys.dart)

  MarketplaceState    Produits du marché      getPremiumProducts(),
                      virtuel                 getDailySelection(),
                                              getAllProducts()

  JobState            Offres d\'emploi        getFilteredJobs(),
                      locales                 addJob(), activeJobs,
                                              jobsFound,
                                              totalApplications
  -----------------------------------------------------------------------

2.3 Navigation et routage

MyApp définit un système de routes nommées via MaterialApp. Les routes
principales sont :

  ------------------------------------------------------------------------
  **Route**         **Widget cible**              **Encapsulé dans
                                                  MainContainer**
  ----------------- ----------------------------- ------------------------
  /                 HomePage (fil d\'actualité)   Oui

  /services         ServicePage                   Oui

  /associations     AssociationPage               Oui

  /market           MarketplacePage               Oui

  /notifications    NotificationsPage             Oui

  /messages         PersonalMessagesPage          Oui

  /profile          ProfilePage                   Non

  /alertes          AlertsPage                    Non

  /signaler         ReportPage                    Non

  /calendrier       CalendarPage                  Non

  /suggerer         SuggestionPage                Non

  /suivi            DocumentTrackingPage          Non

  /sondages         CitizenSurveysPage            Non

  /emplois          LocalJobsPage                 Non
  ------------------------------------------------------------------------

2.4 Composants de navigation globaux

MainContainer

Le widget MainContainer est un conteneur stateful qui wrape les pages
principales et fournit deux composants de navigation persistants :

-   AppBar supérieure : logo + titre \'My City App\' + bouton hamburger
    (menu latéral)

-   BottomNavigationBar : 6 onglets --- Actualité, Services,
    Associations, Marché, Messages (badge de non-lus), Notifications
    (badge de non-lus)

AppDrawer

Menu latéral accessible depuis l\'AppBar, contenant les liens vers : Mon
Profil, Alertes, Calendrier, Signaler, Suggérer, Sondages, Emplois
locaux, Suivi de dossier, Déconnexion.

2.5 Dépendances externes notables

  -----------------------------------------------------------------------
  **Package**               **Usage**
  ------------------------- ---------------------------------------------
  provider                  Gestion d\'état globale (MultiProvider /
                            ChangeNotifier)

  carousel_slider           Carrousel d\'images sur la page d\'accueil

  table_calendar            Calendrier interactif

  google_maps_flutter       Affichage de carte et géolocalisation dans le
                            module Signalement

  geolocator                Récupération de la position GPS de
                            l\'utilisateur

  image_picker              Prise de photo depuis l\'appareil photo

  file_picker               Sélection de fichiers (CV pour candidatures
                            emploi)

  timeline_tile             Affichage de la timeline de suivi de dossier

  intl                      Formatage des dates et devises (FCFA)

  http                      Appels API REST (paiement Flutterwave)
  -----------------------------------------------------------------------

3\. Modules Fonctionnels

3.1 Page d\'accueil --- Fil d\'actualité

La page d\'accueil (HomePage / MyHomePage) constitue l\'interface
principale de l\'application. Elle présente l\'actualité officielle de
la commune.

Composants principaux

-   Carrousel d\'images (CarouselSlider) : défilement automatique, 4
    images, hauteur 200px, aspect ratio 16:9, défilement infini avec
    animation de 800ms

-   Fil d\'actualité : liste de PostCard défilables verticalement

Modèle Post

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  userName          String      Nom de l\'auteur du post (ex: Mairie de
                                Douala 2e)

  userAvatar        String      Chemin de l\'avatar (image locale)

  timeAgo           String      Horodatage relatif (ex: \'2h\')

  content           String      Contenu textuel du post

  imageUrl          String      Image illustrative du post

  likes             int         Nombre de likes

  comments          int         Nombre de commentaires
  -----------------------------------------------------------------------

Actions sur un post

-   Like : bouton avec icône thumb_up_outlined (non implémenté côté
    backend)

-   Commenter : bouton avec icône comment_outlined (non implémenté côté
    backend)

-   Partager : bouton avec icône share_outlined (non implémenté côté
    backend)

3.2 Alertes

Le module Alertes affiche les alertes et communications urgentes émises
par la commune. Il est accessible depuis le menu latéral.

Niveaux de sévérité

  -------------------------------------------------------------------------------------
  **Niveau**     **Enum**               **Icône**                     **Couleur**
  -------------- ---------------------- ----------------------------- -----------------
  Faible         AlertSeverity.low      Icons.info_outline            Bleu

  Moyen          AlertSeverity.medium   Icons.warning_amber_rounded   Orange

  Élevé          AlertSeverity.high     Icons.error_outline           Rouge
  -------------------------------------------------------------------------------------

Modèle Alert

  ---------------------------------------------------------------------------
  **Champ**         **Type**        **Description**
  ----------------- --------------- -----------------------------------------
  title             String          Titre court de l\'alerte

  summary           String          Résumé affiché dans la liste

  description       String          Description détaillée (affichée sur la
                                    page de détail)

  date              DateTime        Date et heure de l\'alerte

  severity          AlertSeverity   Niveau de sévérité (low, medium, high)
  ---------------------------------------------------------------------------

Fonctionnalités

-   Liste des alertes avec affichage de l\'icône de sévérité, titre et
    date relative

-   Tap pour afficher la page de détail complète

-   Bouton de filtrage dans l\'AppBar (logique non implémentée)

-   Formatage relatif de la date : \'Il y a X
    heure(s)/jour(s)/minute(s)\'

3.3 Services locaux

La page Services locaux (ServicePage) présente un annuaire des commerces
et services de la commune, organisé par catégories.

Catégories

-   Tous, Agriculture, Alimentation, Banques, Autres

Modèle Service

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  name              String      Nom du service

  description       String      Description du service

  phone             String      Numéro de téléphone

  location          String      Adresse dans la commune

  image             String      URL de l\'image (picsum.photos)

  isPremium         bool        Indicateur de service premium

  category          String      Catégorie du service
  -----------------------------------------------------------------------

Fonctionnalités

-   Navigation par onglets (TabBar) pour filtrer par catégorie

-   Section \'Services Premium\' mise en avant en tête de liste

-   Section \'Tous les services\' triée par ordre alphabétique

-   Tap sur un service pour afficher la page de détail partagée
    (DetailPage)

3.4 Associations locales

Structurée de manière identique aux Services locaux, la page
Associations (AssociationPage) présente les associations actives dans la
commune.

Catégories

-   Tous, Éducation, Santé, Culture, Environnement

Modèle Association

Identique au modèle Service (name, description, phone, location, image,
isPremium, category).

Différence avec les Services

-   Sur la page de détail : bouton \'Laisser un avis\' remplacé par
    \'Devenir bénévole\'

-   L\'icône est Icons.group (vs Icons.business pour les services)

3.5 Page de détail Service/Association (DetailPage)

La DetailPage est un widget partagé entre les modules Services et
Associations. Elle affiche les informations détaillées d\'un service ou
d\'une association.

Composants

-   SliverAppBar avec image en arrière-plan (200px d\'hauteur, épinglée,
    dégradé sombre)

-   Type (Service/Association) avec icône contextuelle

-   Description complète

-   Localisation et téléphone

-   Galerie photos horizontale (5 images aléatoires via picsum.photos)

-   Bouton \'Contacter\' (non implémenté côté backend)

-   Bouton conditionnel : \'Laisser un avis\' (services) ou \'Devenir
    bénévole\' (associations)

3.6 Signalement de problèmes

Le module Signaler (ReportPage) permet aux citoyens de soumettre des
signalements de problèmes urbains géolocalisés à la mairie.

Catégories de signalement

-   Voirie, Éclairage public, Propreté, Espaces verts, Mobilier urbain,
    Sécurité, Autre

Champs du formulaire

  ------------------------------------------------------------------------------
  **Champ**         **Type**          **Obligatoire**   **Description**
  ----------------- ----------------- ----------------- ------------------------
  Catégorie         Dropdown          Oui               Sélection parmi les
                                                        catégories prédéfinies

  Description       TextField (5      Oui               Description textuelle
                    lignes)                             libre du problème

  Localisation      GoogleMap + GPS   Oui               Position obtenue via
                                                        Geolocator, affichée sur
                                                        carte

  Photo             File (caméra)     Non               Prise de photo via
                                                        image_picker

  Consentement      Checkbox          Oui               Accord pour
                                                        l\'utilisation des
                                                        données de contact
  ------------------------------------------------------------------------------

Flux de soumission

-   1\. L\'utilisateur sélectionne la catégorie et rédige la description

-   2\. Il obtient sa position GPS via Geolocator (avec gestion des
    permissions)

-   3\. Il peut optionnellement ajouter une photo via l\'appareil photo

-   4\. Il coche la case de consentement

-   5\. Il soumet le formulaire (validation des champs obligatoires)

-   6\. Message de confirmation via SnackBar (envoi backend non
    implémenté)

Gestion des permissions GPS

Le module gère les cas : permission accordée, refusée, et définitivement
refusée, avec messages d\'erreur appropriés via SnackBar.

3.7 Suggestions citoyennes

Le module Suggérer (SuggestionPage) offre aux citoyens un espace pour
soumettre des idées d\'amélioration à la commune.

Catégories de suggestion

-   Infrastructure, Environnement, Éducation, Culture et Loisirs,
    Sécurité, Transport, Santé, Autre

Formulaire

-   Catégorie : DropdownButtonFormField (obligatoire)

-   Titre : TextFormField (obligatoire)

-   Description détaillée : TextFormField, 5 lignes (obligatoire)

Comportement

À la soumission réussie, un AlertDialog de confirmation est affiché
(\'Merci pour votre suggestion!\'). Le formulaire est ensuite
réinitialisé. L\'envoi au backend n\'est pas encore implémenté.

3.8 Calendrier des événements

Le module Calendrier (CalendarPage) affiche le calendrier interactif de
la commune avec les événements planifiés.

Fonctionnalités

-   Calendrier mensuel interactif (package table_calendar)

-   Navigation par année via flèches gauche/droite

-   Indicateurs visuels sur les jours avec événements

-   Liste des événements du jour sélectionné en bas de page

-   Accès à la liste des événements (à venir / passés) via bouton dans
    l\'AppBar

Modèle Event

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  title             String      Titre de l\'événement

  summary           String      Résumé court

  description       String      Description détaillée (programme,
                                contact, etc.)

  date              DateTime    Date de l\'événement

  imageUrl          String      URL de l\'image d\'illustration
  -----------------------------------------------------------------------

Pages de détail

-   EventDetailPage : SliverAppBar avec image, date formatée (dd MMMM
    yyyy), résumé, description complète, bouton \'Ajouter à mon agenda\'
    (non implémenté)

-   UpcomingEventsPage : Liste des événements futurs, triés par date
    croissante

-   PastEventsPage : Liste des événements passés, triés par date
    décroissante

3.9 Notifications

Le module Notifications (NotificationsPage) centralise toutes les
notifications reçues par l\'utilisateur. Il est géré par
NotificationState via Provider.

Types de notifications

  ------------------------------------------------------------------------
  **Type                 **Description**      **Navigation au tap**
  (NotificationType)**                        
  ---------------------- -------------------- ----------------------------
  post                   Nouveau post de la   Page d\'accueil (/)
                         commune              

  alert                  Alerte urgente       Page Alertes (/alertes)

  promotion              Promotion d\'un      DetailPage du service
                         service/commerce     concerné

  event                  Nouvel événement     Page Calendrier
                                              (/calendrier)

  message                Nouveau message      Page Messages (/messages)
                         personnel            

  document               Mise à jour dossier  Page Suivi de dossier
                                              (/suivi)
  ------------------------------------------------------------------------

Modèle NotiNotification

  ------------------------------------------------------------------------------
  **Champ**         **Type**           **Description**
  ----------------- ------------------ -----------------------------------------
  id                String             Identifiant unique

  title             String             Titre de la notification

  content           String             Corps du message

  time              String             Horodatage relatif (ex: \'Il y a 3
                                       heures\')

  isRead            bool               Statut de lecture

  type              NotificationType   Type de notification (enum)

  imageUrl          String?            URL image (optionnel, pour les
                                       promotions)

  sourceId          String?            ID source (optionnel, pour les
                                       promotions)
  ------------------------------------------------------------------------------

Fonctionnalités

-   Badge rouge sur l\'icône de la BottomNavigationBar indiquant le
    nombre de non-lus

-   Notification non lue : fond bleu clair (Colors.blue.shade50), titre
    en gras

-   Bouton \'Marquer tout comme lu\' dans l\'AppBar

-   Tap sur une notification : marque comme lue et navigue vers la
    source

3.10 Messages personnels

Le module Messages (PersonalMessagesPage) affiche les messages
personnels envoyés par les services de la mairie à l\'utilisateur. Il
est géré par MessageState via Provider.

Modèle PersonalMessage

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  id                String      Identifiant unique

  title             String      Titre/objet du message

  content           String      Corps du message

  sender            String      Service expéditeur (ex: \'Service
                                Urbanisme\')

  senderPosition    String      Poste de l\'expéditeur (ex: \'Chef de
                                service\')

  date              DateTime    Date d\'envoi

  isRead            bool        Statut de lecture
  -----------------------------------------------------------------------

Exemples de messages pré-définis

-   Relance dossier en attente de pièces (Service Urbanisme)

-   Remerciements pour signalement (Service Technique)

-   Message d\'anniversaire (Cabinet du Maire)

Fonctionnalités

-   Badge rouge sur l\'icône Messages de la BottomNavigationBar

-   Message non lu : avatar bleu, titre en gras, icône \'fiber_new\'
    rouge

-   Tap : marque comme lu, ouvre MessageDetailPage

-   Bouton \'Marquer tout comme lu\' dans l\'AppBar

3.11 Marché virtuel local (Marketplace)

La page Marketplace (MarketplacePage) est un marché virtuel permettant
aux commercants et particuliers de la commune de proposer des produits
et services. Elle est gérée par MarketplaceState.

Catégories

-   Électronique, Télécommunications, Énergie, Électroménager, Services,
    Autres

Modèle Product

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  id                String      Identifiant unique

  name              String      Nom du produit/service

  description       String      Description détaillée

  price             int         Prix en FCFA (0 = gratuit)

  imageUrl          String      URL de l\'image

  publicationDate   DateTime    Date de publication

  sellerName        String      Nom du vendeur

  sellerContact     String      Téléphone du vendeur

  isPremium         bool        Indicateur premium

  category          String      Catégorie du produit

  location          String      Localisation dans la commune
  -----------------------------------------------------------------------

Organisation des sections

-   Premium : produits avec isPremium = true

-   Sélection du jour : produits publiés dans les dernières 24 heures

-   Tous les produits/services : ensemble du catalogue

Fonctionnalités

-   Recherche en temps réel (barre de recherche dans l\'AppBar)

-   Filtre par catégorie via ChoiceChip horizontal

-   Affichage en grille 2 colonnes (GridView)

-   Prix affiché formaté (ex: \'11 000 FCFA\' ou \'Gratuit\' en vert)

-   Tap sur produit : ProductDetailPage avec bouton \'Contacter le
    vendeur\' (demande de consentement) et bouton \'Signaler ce
    produit\'

3.12 Emplois locaux

Le module Emplois locaux (LocalJobsPage) est une bourse d\'emploi locale
gérée par JobState. Il permet aux entreprises et particuliers de publier
des offres et aux demandeurs d\'emploi de postuler.

Catégories

-   Informatique, Restauration, Santé, Éducation, Commerce, Autre

Modèle Job

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  id                String      Identifiant unique

  title             String      Intitulé du poste

  description       String      Description du poste

  company           String      Nom de l\'entreprise

  location          String      Lieu de travail

  category          String      Secteur d\'activité

  postedDate        DateTime    Date de publication

  deadline          DateTime    Date limite de candidature

  contactEmail      String      Email de contact

  contactPhone      String      Téléphone de contact

  logo              String      URL du logo (image via Unsplash)
  -----------------------------------------------------------------------

Fonctionnalités

-   Recherche en temps réel et filtre par catégorie

-   Tri chronologique (offres les plus récentes en premier)

-   Statut visuel : offre active (vert) ou expirée (rouge, texte barré)

-   Publication d\'offre via formulaire (FAB +) : titre, description,
    contacts, catégorie, date limite

-   Candidature en ligne : sélection de CV (obligatoire) et lettre de
    motivation (optionnel) via file_picker

-   Statistiques : taux de réussite et nombre d\'offres actives

3.13 Suivi de dossier administratif

Le module Suivi (DocumentTrackingPage) permet aux citoyens de suivre
l\'avancement de leurs dossiers administratifs déposés à la mairie.

Flux

-   1\. L\'utilisateur saisit le numéro de dossier dans un champ de
    saisie

-   2\. Il lance la recherche (simulation d\'une requête API avec délai
    de 2 secondes)

-   3\. L\'application affiche le statut courant, le service en charge,
    la progression globale et la timeline

Modèle DocumentStatus

  ------------------------------------------------------------------------------
  **Champ**           **Type**               **Description**
  ------------------- ---------------------- -----------------------------------
  documentNumber      String                 Numéro de référence du dossier

  currentStatus       String                 Statut actuel (ex: \'En cours de
                                             traitement\')

  currentDepartment   String                 Service traitant actuellement le
                                             dossier

  overallProgress     int                    Pourcentage de progression (0-100)

  timeline            List\<TimelineItem\>   Historique des étapes de traitement
  ------------------------------------------------------------------------------

Modèle TimelineItem

  -----------------------------------------------------------------------
  **Champ**         **Type**    **Description**
  ----------------- ----------- -----------------------------------------
  department        String      Service responsable de l\'étape

  startDate         DateTime    Date de début de traitement

  endDate           DateTime?   Date de fin (null si en cours)

  status            String      Statut : \'Terminé\' ou \'En cours\'
  -----------------------------------------------------------------------

Affichage

-   Barre de progression linéaire (LinearProgressIndicator)

-   Timeline verticale avec indicateurs colorés : vert (Terminé), orange
    (En cours)

-   Rendu via le package timeline_tile

3.14 Profil utilisateur

La page Profil (ProfilePage) affiche les informations personnelles de
l\'utilisateur et lui permet de les modifier.

Informations affichées

-   Photo de profil (avec bouton d\'édition)

-   Nom complet et numéro de téléphone

-   Email (modifiable)

-   Adresse (modifiable)

-   Date de naissance (modifiable)

Actions disponibles

-   Modification de chaque champ (logique non implémentée côté backend)

-   Changer le mot de passe (navigation non implémentée)

-   Paramètres de notification (navigation non implémentée)

-   Déconnexion (logique non implémentée)

Note : Les données affichées sont actuellement des données de
démonstration (John Doe).

3.15 Paiement de taxes municipales

Le module Paiement de taxes (TaxPaymentPage) permet aux contribuables de
payer leurs taxes municipales directement depuis l\'application, via les
services de paiement mobile.

Taxes disponibles

  ------------------------------------------------------------------------
  **Taxe**                  **Montant (FCFA)**  **Échéance (exemple)**
  ------------------------- ------------------- --------------------------
  Impôt libératoire         25 000              31/12/2024

  OTVP (Taxe sur la voirie  15 000              30/06/2024
  et les propriétés)                            

  Taxe d\'hygiène           5 000               30/09/2024

  Taxe d\'environnement     10 000              31/03/2024
  ------------------------------------------------------------------------

Méthodes de paiement

-   Orange Money (via logo \'OM.png\')

-   MTN Mobile Money (via logo \'Momo.png\')

Intégration Flutterwave

Le paiement utilise l\'API Flutterwave v3 (endpoint :
https://api.flutterwave.com/v3/payments). La devise utilisée est XAF
(Franc CFA). L\'application génère un identifiant de transaction unique
horodaté et redirige l\'utilisateur vers le lien de paiement généré.
Note : La clé API actuelle est une clé de test (FLWSECK_TEST).

Historique des paiements

L\'onglet \'Historique\' affiche les paiements précédents avec : nom de
la taxe, montant, date de paiement et date de prochain renouvellement.

4\. Synthèse des Modèles de Données

Le tableau suivant récapitule l\'ensemble des classes modèles de
l\'application et leur fichier source :

  -----------------------------------------------------------------------------
  **Classe**          **Fichier source**        **Usage**
  ------------------- ------------------------- -------------------------------
  Post                main.dart                 Publication d\'actualité de la
                                                commune

  Alert               alertes.dart              Alerte municipale

  Event               calendrier.dart           Événement dans le calendrier

  PersonalMessage     messages.dart             Message de la mairie vers le
                                                citoyen

  NotiNotification    notification_state.dart   Notification système

  Product             marketplace.dart          Produit/service du marché
                                                virtuel

  Job                 local_jobs.dart           Offre d\'emploi

  DocumentStatus      suivi.dart                Statut d\'un dossier
                                                administratif

  TimelineItem        suivi.dart                Étape de traitement d\'un
                                                dossier

  Tax                 tax_payment.dart          Taxe municipale à payer

  TaxPayment          tax_payment.dart          Historique de paiement d\'une
                                                taxe

  JobPreferences      local_jobs.dart           Préférences emploi utilisateur
                                                (non utilisé)
  -----------------------------------------------------------------------------

5\. Interfaces Utilisateur et Design

5.1 Thème et couleurs

**Couleur primaire :** ColorScheme.fromSeed(seedColor:
Color.fromARGB(255, 150, 171, 233))

**Material Design :** Version 3 (useMaterial3: true)

**Couleur du thème de documents :** Bleu (#1F5C99 / #2E75B6) utilisé
dans les documentations

5.2 Navigation

  -----------------------------------------------------------------------
  **Niveau**      **Composant**               **Description**
  --------------- --------------------------- ---------------------------
  Principal       BottomNavigationBar (6      Accès direct aux 6 sections
                  onglets)                    principales

  Secondaire      AppDrawer (menu latéral)    Accès aux fonctionnalités
                                              avancées et profil

  Détail          Navigator.push / pushNamed  Navigation stack pour les
                                              pages de détail
  -----------------------------------------------------------------------

5.3 Patterns UI récurrents

-   SliverAppBar avec image en fond et dégradé sombre : utilisé dans
    EventDetailPage, ProductDetailPage, DetailPage

-   TabBar horizontale défilable : utilisé dans ServicePage,
    AssociationPage, TaxPaymentPage

-   ChoiceChip : filtrage par catégorie dans Marketplace et LocalJobs

-   GridView 2 colonnes : affichage produits Marketplace

-   Card avec ListTile : affichage uniforme des listes (notifications,
    messages, emplois, taxes)

-   CircleAvatar : photo de profil pour messages, notifications,
    services, associations

-   SnackBar : retour d\'action utilisateur (signalement, suggestion,
    candidature)

-   AlertDialog : confirmations, dialogues de candidature, statistiques

5.4 Badges et indicateurs

-   Badge rouge sur l\'icône Messages : affiche le nombre de messages
    non lus via MessageState

-   Badge rouge sur l\'icône Notifications : affiche le nombre de
    notifications non lues via NotificationState

-   Fond bleu clair sur les éléments non lus (notifications)

-   Indicateur de progression (LinearProgressIndicator) pour le suivi de
    dossier

-   Icônes colorées pour la sévérité des alertes

-   Texte barré et couleur grise pour les offres d\'emploi expirées

6\. Limites actuelles et points à implémenter

6.1 Backend et persistance

-   Toutes les données sont actuellement statiques (codées en dur dans
    les State classes et widgets). Aucune connexion à une API ou base de
    données réelle n\'est établie, sauf pour le module de paiement de
    taxes (Flutterwave).

-   Les actions de soumission (signalements, suggestions, candidatures
    emploi) ne persistent pas : elles se limitent à l\'affichage d\'un
    SnackBar ou AlertDialog de confirmation.

-   La recherche de dossier (module Suivi) simule un délai API de 2
    secondes et retourne toujours le même dossier de démonstration.

6.2 Authentification

-   Le profil utilisateur affiche des données fictives (John Doe). Aucun
    système d\'authentification (login/mot de passe ou SSO) n\'est
    implémenté.

-   La logique de déconnexion est présente dans le code (commentaire
    \'Logique de déconnexion\') mais non fonctionnelle.

6.3 Fonctionnalités partiellement implémentées

-   Bouton \'Ajouter à mon agenda\' (CalendarPage) : non implémenté

-   Bouton \'Contacter\' (DetailPage Services/Associations) : non
    implémenté

-   Bouton \'Laisser un avis\' (services) et \'Devenir bénévole\'
    (associations) : non implémentés

-   Filtrage des alertes (bouton dans l\'AppBar des Alertes) : non
    implémenté

-   Changement de mot de passe (ProfilePage) : navigation non
    implémentée

-   Paramètres de notification (ProfilePage) : navigation non
    implémentée

-   Actions Like/Commenter/Partager sur les posts : non implémentées

-   Signalement d\'un produit (Marketplace) : non implémenté

-   Fonctions getItemDetails() et isService() dans notifications.dart :
    retournent des valeurs vides/par défaut

6.4 Sécurité

-   La clé API Flutterwave présente dans le code source
    (FLWSECK_TEST-\...) est une clé de test. La mise en production
    exigera une clé secrète stockée de manière sécurisée côté serveur et
    non exposée dans le code client.

-   L\'URL de redirection après paiement
    (\'https://your_redirect_url_here\') est un placeholder à remplacer.

6.5 Module Sondages (CitizenSurveys)

Le fichier citizen_surveys.dart est importé dans main.dart et son état
est géré par SurveyState, mais la route \'/sondages\' et le contenu du
module ne sont pas inclus dans les fichiers de documentation fournis.

7\. Synthèse des Modules

Le tableau ci-dessous offre une vue consolidée de tous les modules de
l\'application MyCity, leur statut d\'implémentation et leurs
dépendances clés :

  --------------------------------------------------------------------------
  **Module**          **Route**        **Statut UI**   **Backend**
  ------------------- ---------------- --------------- ---------------------
  Fil d\'actualité    /                Complet         Données statiques

  Alertes             /alertes         Complet         Données statiques

  Services locaux     /services        Complet         Données statiques

  Associations        /associations    Complet         Données statiques

  Signalement         /signaler        Complet (GPS +  Non implémenté
                                       Photo)          

  Suggestions         /suggerer        Complet         Non implémenté

  Calendrier          /calendrier      Complet         Données statiques

  Notifications       /notifications   Complet         Données statiques
                                                       (Provider)

  Messages personnels /messages        Complet         Données statiques
                                                       (Provider)

  Marché virtuel      /market          Complet         Données statiques
                                                       (Provider)

  Emplois locaux      /emplois         Complet +       Données statiques
                                       Publication     (Provider)

  Suivi de dossier    /suivi           Complet         Simulation API (mock)

  Profil utilisateur  /profile         Complet         Données fictives

  Paiement de taxes   Non routé        Complet         Flutterwave API (clé
                      (standalone)                     test)

  Sondages            /sondages        Partiellement   Non documenté
                                       connu           
  --------------------------------------------------------------------------

*--- Fin du document ---*

*Documentation générée automatiquement à partir du code source de
l\'application MyCity*

*Mars 2026*
