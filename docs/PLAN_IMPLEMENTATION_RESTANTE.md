Plan: Roadmap complète MyCity dual-commune
TL;DR — L’implémentation restante doit être menée en deux couches: d’abord un socle multi-commune (conserver Douala 2e, ajouter Douala 5e, choix au lancement), puis le déploiement fonctionnel des tâches T1 à T10 selon un ordre optimisé pour la démo. L’ordre retenu maximise impact politique, réduit les régressions de navigation, et évite les incohérences de données. Les données statiques sont migrées vers des datasets par commune sans suppression de l’existant Douala 2e. Les états Provider sont partitionnés par commune pour empêcher le mélange de messages, votes et contenus. Le plan ci-dessous inclut objectifs, livrables, fichiers, risques et critères d’acceptation pour chaque étape.

Steps

Architecture multi-commune (socle obligatoire)
Objectif: introduire une source de vérité commune active.
Livrables: modèle Commune, provider CommuneState, bootstrap de démarrage, écran de sélection de commune, registre de données par commune.
Fichiers: main.dart, lib/commune/commune_model.dart, lib/commune/commune_state.dart, lib/commune/commune_bootstrap_page.dart, lib/commune/commune_selection_page.dart, lib/data/communes/commune_data_registry.dart, lib/data/communes/douala_2e_data.dart, lib/data/communes/douala_5e_data.dart.
Risques: casser la logique BottomNavigation si la route racine change.
Acceptation: au lancement, choix Douala 2e / Douala 5e, puis redirection stable vers Home.
Navigation et routes dual-commune
Objectif: préserver les routes existantes et ajouter le flux de sélection sans casser MainContainer.
Livrables: routes bootstrap/sélection, action “Changer de commune” dans drawer, conservation des routes principales sous shell.
Fichiers: main.dart.
Risques: boucles de navigation, perte d’index d’onglet.
Acceptation: navigation stable entre sections principales et secondaires après changement de commune.
Migration des données statiques vers datasets par commune (sans supprimer Douala 2e)
Objectif: sortir les contenus hardcodés des widgets/providers.
Livrables: datasets Douala 2e + Douala 5e structurés par module, mapping propre dans registry.
Fichiers: main.dart, alertes.dart, services.dart, associations.dart, calendrier.dart, marketplace.dart, local_jobs.dart, message_state.dart, notification_state.dart, citizen_surveys.dart.
Risques: oublis de chaînes Douala 2e/5e dans l’UI.
Acceptation: chaque module affiche bien le dataset de la commune active.
T4 Adaptation Douala 5e (en mode ajout, pas remplacement)
Objectif: créer les contenus Douala 5e demandés tout en gardant Douala 2e.
Livrables: posts, messages mairie→citoyen, alertes, profil, emplois locaux adaptés Douala 5e.
Fichiers: main.dart, message_state.dart, alertes.dart, profile.dart, local_jobs.dart.
Risques: divergence entre textes et nouvelles sections futures.
Acceptation: bascule commune modifie correctement tous ces contenus.
T3 Confirmation numérotée des signalements
Objectif: remplacer SnackBar par AlertDialog avec référence unique.
Livrables: génération SIG-YYYY-XXXX (idéalement préfixée par commune), dialog avec copie numéro et reset complet du formulaire.
Fichiers: signaler.dart.
Risques: reset incomplet (photo, géoloc, catégorie).
Acceptation: chaque soumission valide affiche un numéro unique et réinitialise totalement l’écran.
T1 Messagerie bidirectionnelle (socle transversal)
Objectif: ajouter citoyen→responsables avec compose + envoyés + détails.
Livrables: modèles Recipient/SentMessage, kRecipients par commune, extension MessageState avec sentMessages partitionnés par commune, onglets Reçus/Envoyés, ComposeMessagePage, SentMessageDetailPage, FAB Écrire, entrée drawer dédiée.
Fichiers: messages.dart, message_state.dart, main.dart.
Risques: mélange des messages envoyés entre communes.
Acceptation: en changeant de commune, reçus/envoyés reflètent le bon contexte local.
T5 Annuaire des responsables
Objectif: module politique à fort impact avec contacts et action “Lui écrire”.
Livrables: modèle Official, kOfficials par commune, OfficialDirectoryPage, OfficialDetailPage, route /responsables, entrée drawer, section “Vos Élus” sur Home.
Fichiers: lib/responsables.dart, main.dart, messages.dart.
Risques: cohérence des destinataires pré-remplis avec ComposeMessagePage.
Acceptation: navigation complète annuaire → détail → composer message pré-rempli.
T6 Travaux & Projets en cours
Objectif: visualiser réalisations municipales avec progression.
Livrables: modèle MunicipalProject, kProjects par commune, ProjectsPage, ProjectDetailPage, route /projets, entrée drawer, section “Projets phares” Home.
Fichiers: lib/projets.dart, main.dart, messages.dart.
Risques: surcharge visuelle Home.
Acceptation: affichage des stats + filtres + détail + contact service fonctionnels.
T2 Santé, hôpitaux et sécurité dans Services
Objectif: enrichir ServicePage + DetailPage pour Santé/Urgences.
Livrables: extension modèle Service (isOnDuty, openingHours, emergencyPhone, serviceSubtype, quartier), nouvelles catégories TabBar, datasets santé/sécurité par commune, badges DE GARDE/24H, sections détail conditionnelles, bouton “Envoyer un message” pré-rempli.
Fichiers: services.dart, sORaDetails.dart, messages.dart.
Risques: dépendance appel téléphonique (fallback clipboard si besoin).
Acceptation: filtres et détails spécialisés corrects pour pharmacie/hôpital/sécurité.
T9 Interactions fil d’actualité
Objectif: démontrer interactivité immédiate Like/Commenter/Partager.
Livrables: état local likes/comments par post et par commune, bottom sheet commentaire, SnackBar partage.
Fichiers: main.dart.
Risques: perte état au rebuild.
Acceptation: compteurs s’incrémentent/décrémentent localement sans erreurs UI.
T7 Finalisation sondages citoyens
Objectif: module vote complet avec résultats et badge drawer.
Livrables: modèles Survey/SurveyOption alignés, vote unique par sondage, tracking userVotes par commune, SurveyVotePage, affichage actifs/passés, mini-card Home “Sondage du moment”, badge de sondages non votés.
Fichiers: citizen_surveys.dart, main.dart.
Risques: double vote, incohérence des compteurs.
Acceptation: un vote par sondage/session/commune, résultats correctement recalculés.
T8 Guide des démarches administratives
Objectif: annuaire procédural statique, recherche + filtres + contact service.
Livrables: modèle AdminProcedure, kProcedures (avec variantes ou overrides commune), AdminProceduresPage, route /demarches, entrée drawer, lien depuis détail service.
Fichiers: lib/demarches.dart, main.dart, sORaDetails.dart, messages.dart.
Risques: duplication avec services.
Acceptation: recherche, filtres, expansion des étapes/documents, contact pré-rempli.
T10 Mon espace citoyen (profil)
Objectif: synthèse personnelle des interactions citoyennes.
Livrables: section “Mon activité citoyenne”, compteurs dynamiques messages envoyés + sondages, tuiles navigables vers modules.
Fichiers: profile.dart, message_state.dart, citizen_surveys.dart, main.dart.
Risques: compteurs non filtrés par commune.
Acceptation: indicateurs cohérents avec la commune active.
Stabilisation finale et QA démo
Objectif: sécuriser la démo de bout en bout.
Livrables: passe de cohérence routes/UI, vérification drawer final, tests manuels des parcours critiques.
Fichiers: main.dart + modules modifiés.
Risques: régressions croisées sur Home et Drawer.
Acceptation: aucun crash, navigation fluide, contenus cohérents Douala 2e/5e.
Verification

Analyse statique: flutter analyze.
Validation navigation: lancement → choix commune → Home → Drawer complet → routes /responsables, /projets, /demarches, /messages.
Validation partition d’état: créer actions dans Douala 5e puis basculer Douala 2e et vérifier isolation (messages envoyés, votes sondages, compteurs profil).
Validation UX critique: T3 (numéro signalement + copie + reset), T1 (compose + envoyés + détail), T2 (badges DE GARDE/24H et détails urgence), T9 (likes/comments).
Validation cohérence démo: sections Home dans l’ordre cible et données de la commune active.
Decisions

Conserver Douala 2e et ajouter Douala 5e via architecture dual-commune.
Commencer par le socle multi-commune avant toute fonctionnalité métier.
Priorisation d’exécution: T4 → T3 → T1 → T5 → T6 → T2 → T9 → T7 → T8 → T10.
Partitionner les états Provider par commune pour éviter les fuites de contexte.
Ne pas inclure la remédiation Flutterwave dans ce plan (hors périmètre validé).