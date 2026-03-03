# Guide détaillé — Style de code frontend Flutter (MyCity)

## 1. Principes généraux

- Privilégier la lisibilité et la simplicité.
- Respecter les conventions Dart/Flutter existantes.
- Éviter les refactors hors périmètre de la demande.

## 2. Organisation des fichiers

- 1 module métier principal par fichier dans `lib/`.
- Éviter les classes utilitaires globales non nécessaires.
- Regrouper les modèles et états proches de leur domaine.

## 3. Conventions de nommage

- Classes / enums: `PascalCase`
- Variables / méthodes: `camelCase`
- Constantes: `camelCase` avec `const` explicite
- Fichiers: `snake_case.dart`

## 4. Widgets

- Utiliser `StatelessWidget` si aucun état local mutable n'est requis.
- Utiliser `StatefulWidget` uniquement pour état local d'UI.
- Extraire les sous-widgets privés si `build()` devient long.
- Utiliser `const` quand possible.

## 5. State management

- État global: `Provider` + `ChangeNotifier`.
- Lecture réactive: `context.watch<T>()`.
- Lecture non réactive: `context.read<T>()`.
- Éviter de dupliquer un état global en local.

## 6. Navigation

- Déclarer et maintenir les routes dans `MaterialApp.routes`.
- Naviguer avec `Navigator.pushNamed` / `pop`.
- Éviter d'introduire `MaterialPageRoute` pour les flux principaux.

## 7. Erreurs et résilience

- Encadrer les appels asynchrones sensibles avec `try/catch`.
- Ne pas exposer d'erreur brute au citoyen.
- Afficher un feedback UX (`SnackBar`, `Dialog`).
- Utiliser `debugPrint` plutôt que `print` pour le debug.

## 8. Formulaires et validation

- Utiliser `Form` + `GlobalKey<FormState>` pour les formulaires complexes.
- Valider les champs obligatoires avant soumission.
- Afficher des messages d'erreur explicites et actionnables.

## 9. Réseau, sécurité, configuration

- Aucun secret serveur dans le code client.
- Les clés sensibles doivent être côté backend.
- Centraliser les constantes d'endpoint, ne pas les disperser.
- Toute erreur backend bloquante doit générer un fichier d'incident.

## 10. UI/UX et design

- Conserver Material 3 et le `ThemeData` existant.
- Ne pas introduire un nouveau système visuel sans besoin validé.
- Réutiliser les patterns en place (cards, chips, badges, SliverAppBar).

## 11. Checklist rapide avant PR

- [ ] Compilation locale sans régression évidente.
- [ ] Analyse statique propre (`flutter analyze`).
- [ ] Parcours principal du module testé manuellement.
- [ ] Pas de secret/API key exposé.
- [ ] Navigation et état global cohérents.
