# Guide détaillé — Documentation d'incident d'intégration

## Objectif

Dès qu'un blocage frontend vient du backend (API indisponible, contrat cassé, auth incohérente, payload invalide), créer une fiche d'incident traçable pour accélérer la résolution inter-équipe.

## Déclencheurs (triggers)

Créer un fichier d'incident si au moins un cas est vrai:

- Endpoint absent ou route backend inconnue.
- Réponse `4xx/5xx` inattendue bloquant une fonctionnalité frontend.
- Contrat de données non conforme (champs manquants, type incorrect, null inattendu).
- Erreur d'authentification/autorisation côté API.
- Timeout, indisponibilité, ou latence empêchant un flux critique.
- Régression backend après une livraison connue.

## Nommage obligatoire

Format:

`BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD].md`

Exemples:

- `BACKEND_ISSUE_AUTH_TOKEN_INVALID_SIGNALEMENT_20260303.md`
- `BACKEND_ISSUE_API_500_TAX_PAYMENT_20260303.md`
- `BACKEND_ISSUE_CONTRACT_MISSING_FIELD_MARKETPLACE_20260303.md`

`[TYPE]` recommandé: `AUTH`, `API`, `CONTRACT`, `PERF`, `SECURITY`, `DATA`.

## Emplacement recommandé

Créer dans `docs/backend-issues/`.

Si le dossier n'existe pas, le créer.

## Structure obligatoire (8 sections)

1. **Résumé**
2. **Contexte fonctionnel**
3. **Étapes de reproduction**
4. **Résultat observé**
5. **Résultat attendu**
6. **Analyse technique frontend**
7. **Impact utilisateur / métier**
8. **Attendu côté backend + priorité**

## Template

```markdown
# BACKEND_ISSUE_[TYPE]_[DESCRIPTION]_[YYYYMMDD]

## 1) Résumé
- Date:
- Auteur:
- Module frontend concerné:
- Environnement: dev / préprod / prod

## 2) Contexte fonctionnel
- Fonctionnalité:
- User story:

## 3) Étapes de reproduction
1.
2.
3.

## 4) Résultat observé
- Code HTTP:
- Message d'erreur:
- Payload reçu:

## 5) Résultat attendu
- Comportement attendu côté app:
- Contrat API attendu:

## 6) Analyse technique frontend
- Endpoint appelé:
- Méthode HTTP:
- Headers envoyés:
- Body envoyé:
- Logs frontend pertinents:

## 7) Impact utilisateur / métier
- Sévérité: Bloquant / Majeur / Mineur
- Population impactée:
- Contournement possible:

## 8) Attendu côté backend + priorité
- Correction demandée:
- Priorité: P0 / P1 / P2
- Équipe propriétaire:
- Deadline souhaitée:
```

## Bonnes pratiques

- Fournir des données factuelles (requête/réponse), pas d'hypothèse vague.
- Retirer ou masquer toute donnée sensible.
- Joindre captures/logs si utile, sans secret.
- Mettre à jour le ticket si la cause change.
