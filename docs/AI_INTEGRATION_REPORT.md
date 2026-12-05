# AI Integration Report : TravelMate

**Auteure** : Farah Frikha (projet individuel)
**Cours** : Mobile Development, ISB Sfax
**Dépôt** : https://github.com/frikhafarah-spec/travelmate

## 1. Transparence sur l'outil utilisé

| | |
|---|---|
| Outil | Claude (assistant d'Anthropic), utilisé dans l'application web/mobile claude.ai |
| Usage | Planification du projet, génération de code Dart/Flutter, aide au débogage, rédaction de la spécification et du README |
| Ce qui reste personnel | Choix de l'idée (guide de voyage), choix des destinations, exécution et tests de l'application, correction des erreurs, captures d'écran, présentation orale |
| Méthode | Dialogue étape par étape : l'énoncé du projet a été fourni à l'outil, puis chaque étape a été exécutée dans VS Code et validée avant de passer à la suivante |

Les trois cas ci-dessous sont documentés avec le prompt, la sortie brute de l'IA (extraits) et le travail de validation et de correction réalisé.

---

## 2. Cas n°1 : Architecture initiale et génération du code des écrans

### 2.1 Prompt soumis
Après avoir joint l'énoncé complet du projet Flutter :

> « travailler ce projet step by step (document / code .. all) in VS Code »

Puis, en réponse aux questions de l'outil (idée, binôme, environnement) :

> « Idée choisie : B (guide de voyage). J'ai confirmé avec mon prof de travailler seule. Tout est installé. »

Et plus tard :

> « ok now start the first step : Preparation Phase (Deliverable : Project Specification Document) … »

> « donner moi tout ce qui doit faire » / « je veux le code »

### 2.2 Sortie brute de l'IA (extraits)

Modèle de données :

```dart
class Destination {
  final String id;
  final String name;
  final String country;
  final Category category;
  final String description;
  final String imagePath;
  final double? latitude;
  final double? longitude;
  final double rating;
  bool isFavorite;
  bool isPriority;
  // ...
  String get mapQuery => (latitude != null && longitude != null)
      ? '$latitude,$longitude'
      : '$name, $country';
}
```

Gestion des gestes dans l'écran d'accueil :

```dart
Widget _buildCard(Destination d, {required bool isGrid}) {
  return DestinationCard(
    destination: d,
    isGrid: isGrid,
    onTap: () => _openDetail(d),
    onLongPress: () => _toggleFavorite(d),
    onDoubleTap: () => _togglePriority(d),
  );
}
```

Navigation avec passage de données :

```dart
Future<void> _addDestination() async {
  final result = await Navigator.push<Destination>(
    context,
    MaterialPageRoute(builder: (_) => const AddDestinationScreen()),
  );
  if (result != null) {
    setState(() => _destinations.insert(0, result));
  }
}
```

### 2.3 Raffinement et validation par l'équipe

**Vérification par rapport au sujet** : le code a été relu point par point avec la liste des exigences (3 écrans, `StatelessWidget` / `StatefulWidget`, `Row` / `Column` / `Stack`, `TextField` / `Radio` / `Checkbox`, `InkWell`, `GridView` / `ListView`, `Navigator.push` / `pop`, `url_launcher`, `Image.asset`). Chaque exigence a été retrouvée dans un fichier précis.

**Problèmes rencontrés et corrigés lors de l'exécution :**

| Problème | Cause | Correction |
|---|---|---|
| `flutter pub add` : « Expected to find project root » | `pubspec.yaml` avait été créé comme **dossier** et non comme fichier | Suppression du dossier, création du vrai fichier `pubspec.yaml` |
| `flutter create` : « failed to create file » | Le projet était à la racine du disque `C:\`, protégée en écriture | Déplacement du projet dans le dossier Documents de l'utilisateur |
| `pub get` : « no lower-bound SDK constraint » | Contrainte SDK trop large dans `pubspec.yaml` | Remplacement par `sdk: ^3.13.0`, valeur indiquée par l'outil Dart lui-même |
| « No supported devices connected » | Aucun émulateur Android disponible, plateforme web non activée | Ajout de la plateforme web (`flutter create . --platforms=android,web`) et exécution avec `flutter run -d chrome` |
| `pubspec.yaml` : suppression de `flutter_lints` | Dépendance inutile ajoutée par défaut | Retirée pour simplifier le fichier |

**Décisions d'adaptation prises par l'équipe :**
- Les rôles des gestes ont été précisés : l'appui long gère les **favoris**, le double-tap gère la **priorité**. Cette règle a été reportée dans la spécification et le README.
- La suppression par glissement (`Dismissible`) n'est active qu'en **mode liste**, car elle n'a pas de sens dans une grille.
- La fonction « partage » prévue dans la spécification (F10) n'a **pas été implémentée** ; elle a été retirée de la liste des fonctionnalités pour que les documents correspondent à l'application réelle.
- Une image de secours (`errorBuilder` dans `DestinationImage`) évite le plantage lorsqu'une photo est absente.

**Test final** : application lancée dans Chrome en mode émulation téléphone ; chaque fonction a été testée manuellement (grille/liste, recherche, filtre, détail, appui long, double-tap, ajout, suppression par glissement, ouverture de la carte).

**Regard critique** : le code généré compilait dans l'ensemble, mais plusieurs blocages venaient de l'environnement de travail (chemin du dossier, `pubspec.yaml`, appareil de test), que l'IA ne pouvait pas deviner sans les messages d'erreur. Le débogage a donc demandé de lire les erreurs, de les comparer à la structure du projet et de les renvoyer à l'outil pour obtenir des corrections ciblées. De plus, `RadioListTile` utilisé dans le formulaire peut afficher des avertissements de dépréciation selon la version de Flutter ; [À COMPLÉTER : indique si tu as vu cet avertissement chez toi et ce que tu as fait].

---

## 3. Cas n°2 : Enrichissement du modèle de données et de la fiche détaillée

### 3.1 Prompt soumis

> « Je veux faire des modifications et des ajouts au code : la photo de Paris et de Sidi Bou Saïd et leurs descriptions / plus de destinations, ou d'autres informations sur la fiche (meilleure période, budget). »

### 3.2 Sortie brute de l'IA (extraits)

Deux champs ajoutés au modèle :

```dart
final String bestPeriod;
final String budget;
// valeurs par défaut dans le constructeur :
this.bestPeriod = 'Toute l\'année',
this.budget = 'À définir',
```

Nouveau composant d'affichage dans `detail_screen.dart` :

```dart
Widget _infoTile(IconData icon, String label, String value) {
  return Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    ),
  );
}
```

Ainsi qu'un jeu de 11 destinations avec descriptions, périodes conseillées et budgets.

### 3.3 Raffinement et validation par l'équipe

- **Erreur de compilation corrigée** : lors de la copie, la description de Tunis (`destinations_data.dart`, ligne 11) a été coupée et recollée avec une longue suite d'espaces, et l'apostrophe de « C'est » fermait la chaîne de caractères trop tôt. Dart a alors affiché une cascade d'erreurs (« String starting with ' must end with ' »). La correction a consisté à identifier la ligne fautive grâce au numéro de ligne de l'erreur, puis à entourer le texte de guillemets doubles et à supprimer les `\` devant les apostrophes.
- **Images** : les fichiers ont été renommés pour correspondre exactement aux chemins `assets/images/...` ; l'application a été redémarrée complètement (un simple rechargement à chaud ne prend pas en compte les nouveaux assets).
- **Contenu à vérifier** : les périodes conseillées, les budgets et les descriptions sont des indications générales produites par l'IA. [À COMPLÉTER : indique ce que tu as relu, vérifié ou modifié toi-même, par exemple une période ou un budget que tu as ajusté].
- **Cohérence des documents** : la spécification et le README ont été mis à jour pour mentionner la période et le budget.

**Regard critique** : l'IA a produit rapidement un contenu cohérent, mais les informations touristiques (périodes, budgets) restent des approximations non sourcées. Elles ont été présentées comme des indications et non comme des données exactes. Un copier-coller incorrect suffit à casser un fichier : toute sortie de l'IA doit être relue, exécutée et corrigée avant d'être acceptée.

---

## 4. Cas n°3 : Aide au contrôle de version avec Git et GitHub

### 4.1 Prompt soumis

> « Donne-moi tout ce qui doit être fait sur GitHub (c'est la première fois que je travaille avec GitHub). »

> « Qu'est-ce que je dois faire exactement sur GitHub ? »

### 4.2 Sortie brute de l'IA (extrait)

```bash
git init
git add .
git commit -m "Initial Flutter project structure"
git branch -M main
git remote add origin https://github.com/TON_COMPTE/travelmate.git
git push -u origin main
```

### 4.3 Raffinement et validation par l'équipe

- L'URL générique a été remplacée par l'adresse réelle du dépôt (`frikhafarah-spec/travelmate`) et l'authentification a été faite via le navigateur.
- En vérifiant le dépôt sur github.com, il est apparu que seul le dossier `lib/` avait été envoyé (le projet Flutter n'était pas encore généré). Cela a permis de détecter le problème de `pubspec.yaml` et de dossier décrit au cas n°1, puis de pousser un projet complet.
- Les messages de commit ont été choisis pour décrire chaque étape de la construction de l'application.

**Regard critique** : les commandes proposées étaient correctes, mais seule la vérification visuelle sur GitHub a révélé que le dépôt était incomplet.

---

## 5. Conclusion

L'IA a servi d'assistant : elle a proposé une structure, du code et des procédures. Le travail de l'auteure a consisté à comprendre ce code, à l'exécuter, à diagnostiquer les erreurs de compilation et d'environnement, à adapter le comportement de l'application (rôles des gestes, périmètre des fonctionnalités) et à garder les documents en accord avec l'application finale. Chaque sortie a été testée avant d'être conservée.
