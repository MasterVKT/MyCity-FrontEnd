import 'package:flutter/material.dart';

import '../../messages.dart';
import '../../alertes.dart';
import '../../calendrier.dart';
import '../../notification_state.dart';
import '../../marketplace.dart';
import '../../local_jobs.dart';
import '../../commune/commune_model.dart';

/// Registre centralisé des données statiques par commune.
/// Ce fichier centralise toutes les données pour Douala 2e et Douala 5e.

// ===== DESTINATAIRES (RECIPIENTS) =====

final Map<CommuneId, List<Recipient>> kRecipientsByCommune = {
  CommuneId.douala2e: [
    // Type 'mairie' — Services de la Mairie
    const Recipient(
      id: 'cm_d2',
      name: 'Cabinet du Maire',
      title: 'Bureau du Maire',
      type: 'mairie',
      avatarInitials: 'CM',
      avatarColor: Color.fromARGB(255, 150, 171, 233),
    ),
    const Recipient(
      id: 'st_d2',
      name: 'Service Technique Municipal',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'ST',
      avatarColor: Colors.indigo,
    ),
    const Recipient(
      id: 'ec_d2',
      name: 'Service d\'État Civil',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'EC',
      avatarColor: Colors.blueGrey,
    ),
    const Recipient(
      id: 'ur_d2',
      name: 'Service de l\'Urbanisme',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'UR',
      avatarColor: Colors.indigo,
    ),

    // Type 'quartier' — Chefs de Quartier
    const Recipient(
      id: 'q_newbell_d2',
      name: 'Chef de Quartier New Bell',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'NB',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_bali_d2',
      name: 'Chef de Quartier Bali',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'BL',
      avatarColor: Colors.teal,
    ),

    // Type 'conseiller' — Conseillers municipaux
    const Recipient(
      id: 'cm_conseil_d2',
      name: 'Conseil Municipal',
      title: 'Secrétariat du Conseil',
      type: 'conseiller',
      avatarInitials: 'CM',
      avatarColor: Colors.deepPurple,
    ),
  ],
  CommuneId.douala5e: [
    // Type 'mairie' — Services de la Mairie de Douala 5e
    const Recipient(
      id: 'cm_d5',
      name: 'Cabinet du Maire',
      title: 'Bureau du Maire',
      type: 'mairie',
      avatarInitials: 'CM',
      avatarColor: Color.fromARGB(255, 150, 171, 233),
    ),
    const Recipient(
      id: 'st_d5',
      name: 'Service Technique Municipal',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'ST',
      avatarColor: Colors.indigo,
    ),
    const Recipient(
      id: 'ec_d5',
      name: 'Service d\'État Civil',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'EC',
      avatarColor: Colors.blueGrey,
    ),
    const Recipient(
      id: 'ur_d5',
      name: 'Service de l\'Urbanisme',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'UR',
      avatarColor: Colors.indigo,
    ),
    const Recipient(
      id: 'hs_d5',
      name: 'Service de l\'Hygiène et Salubrité',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'HS',
      avatarColor: Colors.green,
    ),
    const Recipient(
      id: 'as_d5',
      name: 'Service des Affaires Sociales',
      title: 'Chef de service',
      type: 'mairie',
      avatarInitials: 'AS',
      avatarColor: Colors.purple,
    ),
    const Recipient(
      id: 'rm_d5',
      name: 'Recette Municipale',
      title: 'Receveur municipal',
      type: 'mairie',
      avatarInitials: 'RM',
      avatarColor: Colors.orange,
    ),

    // Type 'quartier' — Chefs de Quartier (quartiers réels de Douala 5e)
    const Recipient(
      id: 'q_logbessou_d5',
      name: 'Chef de Quartier Logbessou',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'LG',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_pk8_d5',
      name: 'Chef de Quartier PK8',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'P8',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_pk10_d5',
      name: 'Chef de Quartier PK10',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'PK',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_pk12_d5',
      name: 'Chef de Quartier PK12',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'P2',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_palmiers_d5',
      name: 'Chef de Quartier Cité des Palmiers',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'CP',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_ndogbong_d5',
      name: 'Chef de Quartier Ndogbong',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'ND',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_mbanya_d5',
      name: 'Chef de Quartier Mbanya',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'MB',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_lendi_d5',
      name: 'Chef de Quartier Lendi',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'LE',
      avatarColor: Colors.teal,
    ),
    const Recipient(
      id: 'q_japoma_d5',
      name: 'Chef de Quartier Japoma',
      title: 'Chef de quartier',
      type: 'quartier',
      avatarInitials: 'JP',
      avatarColor: Colors.teal,
    ),

    // Type 'conseiller' — Conseillers municipaux
    const Recipient(
      id: 'cm_conseil_d5',
      name: 'Conseil Municipal',
      title: 'Secrétariat du Conseil',
      type: 'conseiller',
      avatarInitials: 'CM',
      avatarColor: Colors.deepPurple,
    ),
    const Recipient(
      id: 'cm_eco_d5',
      name: 'Commission des Affaires Économiques',
      title: 'Président de commission',
      type: 'conseiller',
      avatarInitials: 'AE',
      avatarColor: Colors.deepPurple,
    ),
    const Recipient(
      id: 'cm_travaux_d5',
      name: 'Commission des Travaux',
      title: 'Président de commission',
      type: 'conseiller',
      avatarInitials: 'TR',
      avatarColor: Colors.deepPurple,
    ),

    // Type 'service' — Services para-municipaux
    const Recipient(
      id: 'delegation_d5',
      name: 'Délégation d\'Arrondissement de Douala 5e',
      title: 'Délégué d\'arrondissement',
      type: 'service',
      avatarInitials: 'DA',
      avatarColor: Colors.brown,
    ),
    const Recipient(
      id: 'tribunal_d5',
      name: 'Tribunal de Première Instance de Douala',
      title: 'Greffe',
      type: 'service',
      avatarInitials: 'TJ',
      avatarColor: Colors.brown,
    ),
  ],
};

// ===== MESSAGES PERSONNELS =====

final Map<CommuneId, List<PersonalMessage>> kMessagesByCommune = {
  CommuneId.douala2e: [
    PersonalMessage(
      id: '1',
      title: 'Relance dossier n°2024-001',
      content:
          'Cher citoyen, nous vous rappelons que votre dossier n°2024-001 est en attente de pièces complémentaires. Merci de les fournir dans les plus brefs délais.',
      sender: 'Service Urbanisme — Mairie Douala 2e',
      senderPosition: 'Chef de service',
      date: DateTime.now().subtract(const Duration(days: 2)),
      isRead: false,
    ),
    PersonalMessage(
      id: '2',
      title: 'Remerciements pour votre signalement',
      content:
          'Nous tenons à vous remercier pour votre récent signalement concernant la fuite d\'eau rue de la Paix. Grâce à votre vigilance, nous avons pu intervenir rapidement et éviter des dégâts plus importants.',
      sender: 'Service Technique — Mairie Douala 2e',
      senderPosition: 'Responsable maintenance',
      date: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true,
    ),
    PersonalMessage(
      id: '3',
      title: 'Joyeux anniversaire !',
      content:
          'Cher citoyen de Douala 2e, en ce jour spécial, je vous souhaite un joyeux anniversaire. Que cette journée soit remplie de joie et de bonheur. Votre présence dans notre communauté est précieuse.',
      sender: 'Cabinet du Maire — Douala 2e',
      senderPosition: 'Maire',
      date: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
    ),
  ],
  CommuneId.douala5e: [
    PersonalMessage(
      id: '1',
      title: 'Votre demande de permis de construire — Réf. PC-2026-0142',
      content:
          'Bonjour, votre demande de permis de construire pour le lot 142 à Logbessou a été reçue. Un dossier complémentaire est requis : plan de cadastre actualisé. Merci de le déposer sous 15 jours.',
      sender: 'Service Urbanisme — Mairie de Douala 5e',
      senderPosition: 'Chef de service',
      date: DateTime.now().subtract(const Duration(days: 3)),
      isRead: false,
    ),
    PersonalMessage(
      id: '2',
      title: 'Suite à votre signalement du 20 février — Réf. SIG-D5-2026-0089',
      content:
          'Merci pour votre signalement concernant le tronçon route PK10. Nos équipes techniques sont intervenues et les travaux de réparation sont terminés. Bonne route !',
      sender: 'Service Technique — Mairie de Douala 5e',
      senderPosition: 'Responsable voirie',
      date: DateTime.now().subtract(const Duration(days: 7)),
      isRead: true,
    ),
    PersonalMessage(
      id: '3',
      title: 'Invitation — Réunion de quartier Logbessou — 10 mars 2026',
      content:
          'Vous êtes cordialement invité(e) à la réunion de consultation citoyenne du quartier Logbessou le mercredi 10 mars à 17h au Centre Communautaire. Ordre du jour : projets d\'assainissement 2026.',
      sender: 'Cabinet du Maire — Douala 5e',
      senderPosition: 'Maire',
      date: DateTime.now().subtract(const Duration(hours: 12)),
      isRead: false,
    ),
  ],
};

// ===== ALERTES =====

final Map<CommuneId, List<Alert>> kAlertsByCommune = {
  CommuneId.douala2e: [
    Alert(
      id: 'alert_d2_1',
      title: 'Coupure  d\'électricité programmée',
      summary: 'Coupure prévue dans plusieurs quartiers ce week-end',
      description:
          'Une coupure d\'électricité est programmée ce samedi de 10h à 16h dans les quartiers New Bell et Bali pour des travaux de maintenance du réseau. Merci de votre compréhension.',
      date: DateTime.now(),
      severity: AlertSeverity.high,
    ),
    Alert(
      id: 'alert_d2_2',
      title: 'Marché hebdomadaire déplacé',
      summary:
          'Le marché du mercredi se tiendra exceptionnellement à l\'esplanade',
      description:
          'En raison de travaux d\'aménagement, le marché hebdomadaire du mercredi se tiendra exceptionnellement à l\'esplanade de la mairie cette semaine.',
      date: DateTime.now().subtract(const Duration(days: 1)),
      severity: AlertSeverity.medium,
    ),
    Alert(
      id: 'alert_d2_3',
      title: 'Réunion publique',
      summary: 'Réunion de consultation sur le budget participatif 2026',
      description:
          'La mairie organise une réunion publique le 15 mars pour consulter les citoyens sur les projets à financer dans le cadre du budget participatif 2026. Lieu : salle polyvalente de la mairie.',
      date: DateTime.now().subtract(const Duration(days: 3)),
      severity: AlertSeverity.low,
    ),
  ],
  CommuneId.douala5e: [
    Alert(
      id: 'alert_d5_1',
      title: 'Coupure d\'eau — Quartiers PK10, PK12',
      summary: 'Travaux de réparation du réseau AES-SONEL/CDE en cours',
      description:
          'Une coupure d\'eau est en cours dans les quartiers PK10 et PK12 suite à une rupture de canalisation principale. Les équipes de la CDE sont sur place. Durée estimée : 48 heures.',
      date: DateTime.now(),
      severity: AlertSeverity.high,
    ),
    Alert(
      id: 'alert_d5_2',
      title: 'Marché hebdomadaire déplacé',
      summary: 'Le marché du samedi de Ndogbong temporairement déplacé',
      description:
          'Le marché hebdomadaire du samedi de Ndogbong est déplacé vers le terrain vague derrière l\'école publique en raison des travaux de réhabilitation de la voirie. Durée : 3 semaines.',
      date: DateTime.now().subtract(const Duration(days: 2)),
      severity: AlertSeverity.medium,
    ),
    Alert(
      id: 'alert_d5_3',
      title: 'Réunion de quartier — Japoma',
      summary: 'Réunion mensuelle du comité de quartier le 15 mars',
      description:
          'Le comité de quartier de Japoma vous invite à sa réunion mensuelle le 15 mars à 18h au centre social. Thèmes : salubrité, sécurité, projets communautaires.',
      date: DateTime.now().subtract(const Duration(days: 4)),
      severity: AlertSeverity.low,
    ),
  ],
};

// ===== ÉVÉNEMENTS CALENDRIER =====

final Map<CommuneId, List<Event>> kEventsByCommune = {
  CommuneId.douala2e: [
    Event(
      id: 'event_d2_1',
      title: 'Marché de la Santé',
      summary: 'Consultation médicale gratuite et sensibilisation',
      description:
          'La mairie organise un marché de la santé avec consultations gratuites, dépistage et sensibilisation. Ouvert à tous les habitants. Lieu : esplanade de la mairie.',
      date: DateTime(2026, 3, 20),
      imageUrl: 'https://picsum.photos/seed/event1/600/400',
    ),
    Event(
      id: 'event_d2_2',
      title: 'Journée citoyenne de salubrité',
      summary: 'Opération de nettoyage communautaire',
      description:
          'Grande opération de nettoyage de nos rues et espaces publics. Matériel fourni par la mairie. Rendez-vous à 8h devant la mairie.',
      date: DateTime(2026, 3, 25),
      imageUrl: 'https://picsum.photos/seed/event2/600/400',
    ),
  ],
  CommuneId.douala5e: [
    Event(
      id: 'event_d5_1',
      title: 'Foire agricole de Douala 5e',
      summary: 'Exposition des produits agricoles locaux',
      description:
          'La première foire agricole de Douala 5e réunit les producteurs locaux pour exposer et vendre leurs produits. Entrée gratuite. Lieu : esplanade du marché de Logbessou.',
      date: DateTime(2026, 3, 18),
      imageUrl: 'https://picsum.photos/seed/event5e1/600/400',
    ),
    Event(
      id: 'event_d5_2',
      title: 'Tournoi de football inter-quartiers',
      summary: 'Tournoi sportif des jeunes de Douala 5e',
      description:
          'Tournoi de football regroupant les équipes de quartiers de Douala 5e. Finale le 28 mars au stade municipal de Logbessou. Programme : animations, tombola, restauration.',
      date: DateTime(2026, 3, 22),
      imageUrl: 'https://picsum.photos/seed/event5e2/600/400',
    ),
    Event(
      id: 'event_d5_3',
      title: 'Journée citoyenne de salubrité — Ndogbong & Mbanya',
      summary: 'Opération de nettoyage dans les quartiers Ndogbong et Mbanya',
      description:
          'Grande opération de salubrité dans les quartiers Ndogbong et Mbanya. Matériel fourni par la mairie. Rendez-vous à 7h au carrefour Ndogbong.',
      date: DateTime(2026, 3, 29),
      imageUrl: 'https://picsum.photos/seed/event5e3/600/400',
    ),
  ],
};

// ===== NOTIFICATIONS =====

final Map<CommuneId, List<NotiNotification>> kNotificationsByCommune = {
  CommuneId.douala2e: [
    NotiNotification(
      id: '1',
      title: 'Nouveau post',
      content: 'La mairie de Douala 2e a publié une nouvelle actualité',
      time: 'Il y a 2 heures',
      isRead: false,
      type: NotificationType.post,
      sourceId: 'proj_d2_1',
    ),
    NotiNotification(
      id: '2',
      title: 'Alerte',
      content: 'Coupure d\'électricité programmée ce week-end',
      time: 'Il y a 5 heures',
      isRead: false,
      type: NotificationType.alert,
      sourceId: 'alert_d2_1',
    ),
    NotiNotification(
      id: '3',
      title: 'Nouveau message',
      content: 'Vous avez reçu un message du Service Urbanisme',
      time: 'Il y a 1 jour',
      isRead: true,
      type: NotificationType.message,
      sourceId: '1',
    ),
  ],
  CommuneId.douala5e: [
    NotiNotification(
      id: '1',
      title: 'Nouveau post',
      content: 'Travaux de voirie à Logbessou : début la semaine prochaine',
      time: 'Il y a 1 heure',
      isRead: false,
      type: NotificationType.post,
      sourceId: 'proj_d5_1',
    ),
    NotiNotification(
      id: '2',
      title: 'Alerte',
      content: 'Coupure d\'eau — Quartiers PK10, PK12',
      time: 'Il y a 3 heures',
      isRead: false,
      type: NotificationType.alert,
      sourceId: 'alert_d5_1',
    ),
    NotiNotification(
      id: '3',
      title: 'Nouvel événement',
      content: 'Foire agricole de Douala 5e le 18 mars',
      time: 'Il y a 6 heures',
      isRead: false,
      type: NotificationType.event,
      sourceId: 'event_d5_1',
    ),
    NotiNotification(
      id: '4',
      title: 'Nouveau message',
      content: 'Invitation à la réunion de quartier Logbessou',
      time: 'Il y a 12 heures',
      isRead: true,
      type: NotificationType.message,
      sourceId: '3',
    ),
  ],
};

// ===== PRODUITS MARKETPLACE (exemple partiel) =====

final Map<CommuneId, List<Product>> kProductsByCommune = {
  CommuneId.douala2e: [],
  CommuneId.douala5e: [
    Product(
      id: 'd5_p1',
      name: 'Souris Gaming sans fil',
      description: 'Souris gaming haute performance sans fil',
      price: 0,
      image:
          'https://images.unsplash.com/photo-1527814050087-3793815479db?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1828&q=80',
      publicationDate: DateTime.now().subtract(const Duration(hours: 2)),
      sellerName: 'TechStore Logbessou',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électronique',
      location: 'Douala 5e, Logbessou',
      isPremium: true,
    ),
    Product(
      id: 'd5_p2',
      name: 'Carte SIM Orange',
      description: 'Nouvelle carte SIM Orange avec forfait data inclus',
      price: 11000,
      image:
          'https://images.unsplash.com/photo-1595941069915-4ebc5197c14a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(hours: 5)),
      sellerName: 'Orange Point PK10',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Télécommunications',
      location: 'Douala 5e, PK10',
    ),
    Product(
      id: 'd5_p3',
      name: 'Mini aspirateur USB',
      description: 'Mini aspirateur USB pour nettoyer votre clavier',
      price: 2500,
      image:
          'https://images.unsplash.com/photo-1629363447938-b2a71b727b4b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1828&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 1)),
      sellerName: 'GadgetShop Ndogbong',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électronique',
      location: 'Douala 5e, Ndogbong',
    ),
    Product(
      id: 'd5_p4',
      name: 'Batterie lithium 25.6V 100Ah',
      description: 'Batterie lithium haute capacité pour systèmes solaires',
      price: 250000,
      image:
          'https://images.unsplash.com/photo-1581090700227-1e37b190418e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 2)),
      sellerName: 'SolarPower PK12',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Énergie',
      location: 'Douala 5e, PK12',
      isPremium: true,
    ),
    Product(
      id: 'd5_p5',
      name: 'Climatiseur portable',
      description: 'Climatiseur portable pour petits espaces',
      price: 150000,
      image:
          'https://images.unsplash.com/photo-1614633833026-0820552978b6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 3)),
      sellerName: 'CoolAir Japoma',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électroménager',
      location: 'Douala 5e, Japoma',
    ),
  ],
};

// ===== EMPLOIS (exemple partiel) =====

final Map<CommuneId, List<Job>> kJobsByCommune = {
  CommuneId.douala2e: [],
  CommuneId.douala5e: [
    Job(
      id: 'd5_j1',
      title: 'Développeur Flutter Senior',
      description:
          'Nous recherchons un développeur Flutter expérimenté pour rejoindre notre équipe dynamique à Douala 5e.',
      company: 'TechInnovate Logbessou',
      location: 'Douala 5e, Logbessou',
      category: 'Informatique',
      postedDate: DateTime.now().subtract(const Duration(days: 5)),
      deadline: DateTime.now().add(const Duration(days: 25)),
      contactEmail: 'recrutement@techinnovate-d5.cm',
      contactPhone: '+237 655 123 456',
      logo:
          'https://images.unsplash.com/photo-1618477388954-7852f32655ec?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j2',
      title: 'Chef Cuisinier',
      description:
          'Restaurant renommé cherche un chef cuisinier créatif pour son établissement de Douala 5e.',
      company: 'Le Gourmet Logbessou',
      location: 'Douala 5e, Cité des Palmiers',
      category: 'Restauration',
      postedDate: DateTime.now().subtract(const Duration(days: 10)),
      deadline: DateTime.now().add(const Duration(days: 20)),
      contactEmail: 'careers@legourmetlogbessou.com',
      contactPhone: '+237 699 876 543',
      logo:
          'https://images.unsplash.com/photo-1577219491135-ce391730fb2c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j3',
      title: 'Infirmier(ère) en Pédiatrie',
      description:
          'Hôpital de district de Logbessou recherche un(e) infirmier(ère) spécialisé(e) en pédiatrie.',
      company: 'Hôpital de District de Logbessou',
      location: 'Douala 5e, Logbessou',
      category: 'Santé',
      postedDate: DateTime.now().subtract(const Duration(days: 3)),
      deadline: DateTime.now().add(const Duration(days: 27)),
      contactEmail: 'recrutement@hdl-d5.cm',
      contactPhone: '+237 677 889 900',
      logo:
          'https://images.unsplash.com/photo-1587351021759-3e566b3db3f9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j4',
      title: 'Professeur de Mathématiques',
      description:
          'Établissement secondaire recherche un professeur de mathématiques pour Douala 5e.',
      company: 'Lycée de Logbessou',
      location: 'Douala 5e, PK8',
      category: 'Éducation',
      postedDate: DateTime.now().subtract(const Duration(days: 15)),
      deadline: DateTime.now().add(const Duration(days: 15)),
      contactEmail: 'recrutement@lyceelogbessou.cm',
      contactPhone: '+237 633 445 566',
      logo:
          'https://images.unsplash.com/photo-1596496050827-8299e0220de1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j5',
      title: 'Responsable Marketing Digital',
      description:
          'Entreprise e-commerce cherche un responsable marketing digital pour son hub de Douala 5e.',
      company: 'Douala5 Marketplace',
      location: 'Douala 5e, Ndogbong',
      category: 'Commerce',
      postedDate: DateTime.now().subtract(const Duration(days: 7)),
      deadline: DateTime.now().add(const Duration(days: 23)),
      contactEmail: 'jobs@douala5market.cm',
      contactPhone: '+237 655 778 899',
      logo:
          'https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j6',
      title: 'Ingénieur en Énergie Solaire',
      description:
          'Société en énergies renouvelables cherche un ingénieur pour ses projets sur les quartiers de Douala 5e.',
      company: 'GreenEnergy PK12',
      location: 'Douala 5e, PK12',
      category: 'Autre',
      postedDate: DateTime.now().subtract(const Duration(days: 20)),
      deadline: DateTime.now().add(const Duration(days: 10)),
      contactEmail: 'recruitment@greenenergy-d5.cm',
      contactPhone: '+237 699 001 122',
      logo:
          'https://images.unsplash.com/photo-1508514177221-188b1cf16e9d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j7',
      title: 'Gestionnaire de Projet IT',
      description:
          'Nous recrutons un gestionnaire de projet IT pour piloter des initiatives numériques locales.',
      company: 'TechSolutions Douala 5e',
      location: 'Douala 5e, Logbessou',
      category: 'Informatique',
      postedDate: DateTime.now().subtract(const Duration(days: 8)),
      deadline: DateTime.now().add(const Duration(days: 22)),
      contactEmail: 'careers@techsolutions-d5.cm',
      contactPhone: '+237 677 334 455',
      logo:
          'https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
    Job(
      id: 'd5_j8',
      title: 'Serveur / Serveuse',
      description:
          'Restaurant haut de gamme recherche un serveur/serveuse professionnel(le) pour Douala 5e.',
      company: 'La Table de Japoma',
      location: 'Douala 5e, Japoma',
      category: 'Restauration',
      postedDate: DateTime.now().subtract(const Duration(days: 2)),
      deadline: DateTime.now().add(const Duration(days: 13)),
      contactEmail: 'jobs@latablejapoma.cm',
      contactPhone: '+237 655 667 788',
      logo:
          'https://images.unsplash.com/photo-1515779469466-9c8cd66c7ccd?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
    ),
      Job(
        id: 'd5_j9',
        title: 'Pharmacien(ne)',
        description:
          'Pharmacie de quartier cherche un(e) pharmacien(ne) diplômé(e) pour renforcer son équipe à Douala 5e.',
        company: 'Pharmacie Logbessou Santé',
        location: 'Douala 5e, Logbessou',
        category: 'Santé',
        postedDate: DateTime.now().subtract(const Duration(days: 12)),
        deadline: DateTime.now().add(const Duration(days: 18)),
        contactEmail: 'recrutement@pharmacielogbessou.cm',
        contactPhone: '+237 699 112 233',
        logo:
          'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
      Job(
        id: 'd5_j10',
        title: 'Professeur d\'Anglais',
        description:
          'École de langues de Douala 5e recherche un professeur d\'anglais bilingue pour adultes et adolescents.',
        company: 'Douala 5e Language Hub',
        location: 'Douala 5e, PK10',
        category: 'Éducation',
        postedDate: DateTime.now().subtract(const Duration(days: 25)),
        deadline: DateTime.now().add(const Duration(days: 8)),
        contactEmail: 'hiring@d5languagehub.cm',
        contactPhone: '+237 655 445 566',
        logo:
          'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
      Job(
        id: 'd5_j11',
        title: 'Responsable des Ventes',
        description:
          'Entreprise de distribution recherche un responsable des ventes pour développer la zone Douala 5e.',
        company: 'DistribExpress PK12',
        location: 'Douala 5e, PK12',
        category: 'Commerce',
        postedDate: DateTime.now().subtract(const Duration(days: 6)),
        deadline: DateTime.now().add(const Duration(days: 24)),
        contactEmail: 'careers@distribexpresspk12.cm',
        contactPhone: '+237 677 889 900',
        logo:
          'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
      Job(
        id: 'd5_j12',
        title: 'Architecte Paysagiste',
        description:
          'Cabinet d\'architecture cherche un architecte paysagiste pour projets d\'espaces verts à Douala 5e.',
        company: 'GreenScape Japoma',
        location: 'Douala 5e, Japoma',
        category: 'Autre',
        postedDate: DateTime.now().subtract(const Duration(days: 18)),
        deadline: DateTime.now().add(const Duration(days: 12)),
        contactEmail: 'jobs@greenscapejapoma.cm',
        contactPhone: '+237 655 001 122',
        logo:
          'https://images.unsplash.com/photo-1508615070457-7baeba4003ab?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
      Job(
        id: 'd5_j13',
        title: 'Développeur Backend Python',
        description:
          'Startup locale cherche un développeur backend Python pour renforcer son pôle tech à Douala 5e.',
        company: 'InnoTech Logbessou',
        location: 'Douala 5e, Logbessou',
        category: 'Informatique',
        postedDate: DateTime.now().subtract(const Duration(days: 4)),
        deadline: DateTime.now().add(const Duration(days: 26)),
        contactEmail: 'techrecruitment@innotechlogbessou.cm',
        contactPhone: '+237 699 223 344',
        logo:
          'https://images.unsplash.com/photo-1542831371-29b0f74f9713?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
      Job(
        id: 'd5_j14',
        title: 'Chef Pâtissier',
        description:
          'Pâtisserie artisanale recherche un chef pâtissier expérimenté pour son atelier à Douala 5e.',
        company: 'Délices PK10',
        location: 'Douala 5e, PK10',
        category: 'Restauration',
        postedDate: DateTime.now().subtract(const Duration(days: 9)),
        deadline: DateTime.now().add(const Duration(days: 21)),
        contactEmail: 'careers@delicespk10.cm',
        contactPhone: '+237 655 667 788',
        logo:
          'https://images.unsplash.com/photo-1517433367423-c7e5b0f35086?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=300&q=80',
      ),
  ],
};
