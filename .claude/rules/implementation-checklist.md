# Checklist détaillée d'implémentation — MyCity Frontend

## A. Compréhension

- [ ] Demande utilisateur comprise sans ambiguïté.
- [ ] Module(s) concerné(s) identifié(s).
- [ ] Dépendances impactées repérées.

## B. Conception

- [ ] Solution minimale et ciblée définie.
- [ ] Aucun changement de design system non demandé.
- [ ] Routes et navigation vérifiées dans `main.dart`.

## C. Développement

- [ ] Code complet, exécutable, sans pseudo-code.
- [ ] Provider utilisé pour état global cross-écrans.
- [ ] Validation formulaire en place si saisie utilisateur.
- [ ] Gestion d'erreurs explicite autour des appels asynchrones.
- [ ] Feedback UX utilisateur présent (succès/erreur).
- [ ] `const` ajouté quand pertinent.

## D. Sécurité

- [ ] Aucun secret/jeton serveur hardcodé.
- [ ] Aucune donnée sensible dans logs/UI.
- [ ] Paramètres de requête minimaux et pertinents.

## E. Qualité

- [ ] `flutter analyze` lancé (ou justification si non lancé).
- [ ] Build ou test ciblé lancé (ou justification).
- [ ] Pas de régression fonctionnelle évidente.

## F. Intégration backend

- [ ] Si blocage backend: fichier `BACKEND_ISSUE_...` créé.
- [ ] Étapes de repro et payloads documentés.
- [ ] Impact métier et priorité précisés.

## G. Livraison

- [ ] Résumé clair des changements.
- [ ] Fichiers impactés listés.
- [ ] Limites restantes explicitement signalées.
- [ ] Prochaine action utile proposée.
