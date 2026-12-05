# TravelMate

Application mobile Flutter de guide de voyage : découvrir des destinations, les filtrer par catégorie, gérer ses favoris par gestes et ouvrir le lieu dans la carte.

Projet réalisé par Farah Frikha dans le cadre du cours Mobile Development (ISB Sfax).

## Fonctionnalités
- Liste des destinations en grille ou en liste
- Recherche par texte et filtre par catégorie
- Fiche détaillée avec note et bouton « Ouvrir dans la carte » (url_launcher)
- Ajout d'un lieu via un formulaire (TextField, Radio, Checkbox)
- Appui long : ajouter aux favoris ; double-tap : marquer en priorité
- Glissement (swipe) en mode liste : supprimer un lieu

## Structure du projet
- `lib/models/` : modèles de données (Destination, Category)
- `lib/data/` : données d'exemple
- `lib/screens/` : écrans (accueil, détail, ajout)
- `lib/widgets/` : composants réutilisables
- `assets/images/` : images locales
- `docs/` : spécification, rapport d'intégration de l'IA, captures d'écran

## Lancer le projet
```bash
flutter pub get
flutter run
```