# TravelMate

Application mobile Flutter de guide de voyage : découvrir des destinations, les filtrer par catégorie, gérer ses favoris par gestes et ouvrir le lieu dans l'application de cartes.

Projet réalisé individuellement par **Farah Frikha** dans le cadre du cours *Mobile Development* (International School of Business, Sfax), avec l'accord de l'enseignante.

## Fonctionnalités

- Liste de 11 destinations (Tunisie et international), affichée en **grille** ou en **liste**
- **Recherche** par nom ou pays et **filtre par catégorie** (plage, montagne, ville, culture, désert)
- **Fiche détaillée** : photo, note, description, meilleure période, budget
- Bouton **« Ouvrir dans la carte »** (`url_launcher`)
- **Ajout d'un lieu** via un formulaire (`TextField`, `Radio`, `Checkbox`)
- **Appui long** : ajouter ou retirer un lieu des favoris
- **Double-tap** : marquer un lieu « à visiter en priorité »
- **Glissement** (swipe) en mode liste : supprimer un lieu
- Thème clair et sombre (selon les réglages de l'appareil)

## Écrans

| Écran | Rôle | Navigation |
|---|---|---|
| `HomeScreen` | Grille ou liste des destinations, recherche, filtres | Tap sur une carte vers le détail ; bouton « Ajouter » vers le formulaire |
| `DetailScreen` | Fiche d'une destination, favori, ouverture de la carte | Reçoit l'objet `Destination` ; retour avec `Navigator.pop` |
| `AddDestinationScreen` | Formulaire de création d'un lieu | Renvoie la nouvelle `Destination` avec `Navigator.pop(context, destination)` |

## Concepts Flutter utilisés

- `StatelessWidget` (`DestinationCard`, `CategoryChips`, `DestinationImage`) et `StatefulWidget` (`HomeScreen`, `DetailScreen`, `AddDestinationScreen`)
- Mise en page : `Row`, `Column`, `Stack`, `Padding`, `Container`, `Card`, `Wrap`
- Défilement : `GridView.builder`, `ListView.builder`
- Gestes : `InkWell` (`onTap`, `onLongPress`, `onDoubleTap`) et `Dismissible`
- Événements : `onPressed`, `onChanged`, `onTap`
- Navigation : `Navigator.push` / `Navigator.pop` avec passage de modèles en paramètres
- Médias et style : `Image.asset`, icônes Material, `ThemeData` avec `ColorScheme.fromSeed`
- Service externe : `url_launcher`

## Structure du projet

```
lib/
├── main.dart
├── models/      # Destination, Category
├── data/        # Données d'exemple
├── screens/     # Écrans : accueil, détail, ajout
└── widgets/     # Composants réutilisables
assets/images/   # Images locales
docs/            # Spécification, rapport d'intégration de l'IA, captures d'écran
```

## Prérequis

- Flutter SDK (Dart 3.13 ou supérieur)
- Un navigateur Chrome, un émulateur Android ou un téléphone Android

## Lancer le projet

```bash
git clone https://github.com/frikhafarah-spec/travelmate.git
cd travelmate
flutter pub get
flutter run -d chrome
```

Pour Android, démarre un émulateur ou branche un téléphone, puis lance `flutter run`.

## Captures d'écran

Les captures de chaque écran sont dans [`docs/screenshots/`](docs/screenshots/).

## Documentation

- [Spécification du projet](docs/SPECIFICATION.md)
- Rapport d'intégration de l'IA (*AI Integration Report*) : dossier `docs/`

## Auteure

Farah Frikha, licence Business Intelligence, ISB Sfax.