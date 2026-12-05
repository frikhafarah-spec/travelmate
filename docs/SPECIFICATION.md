#TravelMate : Document de spécification du projet
	
Auteure	Farah Frikha (projet individuel, validé par l'enseignante)
Établissement	International School of Business (ISB), Sfax
Cours	Mobile Development, LBI3
Technologie	Flutter / Dart, Material 3
Version	1.1 : 5 décembre 2026
1. Aperçu du projet (Project Overview)

TravelMate est une application mobile Flutter qui aide un voyageur à découvrir, comparer, sélectionner et localiser des destinations depuis un seul endroit.

Domaine : tourisme et planification de voyage.
Proposition de valeur : transformer des idées de voyage dispersées (captures d'écran, notes, onglets) en une collection organisée, consultable hors connexion et reliée à la carte en un geste.
Description technique : application à trois écrans (accueil, détail, ajout) reposant sur une architecture en couches (models/, data/, screens/, widgets/), un état local réactif géré avec StatefulWidget et setState, une navigation impérative (Navigator.push / pop) avec passage d'objets modèles, et une intégration de service externe (url_launcher).
2. Problème et solution proposée (Problem Statement and Proposed Solution)
2.1 Problème

Lors de la préparation d'un voyage, l'utilisateur :

collecte ses idées dans plusieurs applications sans vue d'ensemble ;
a du mal à comparer rapidement des lieux (catégorie, note, période conseillée, budget) ;
perd du temps à retrouver ses favoris et à ouvrir l'itinéraire dans une application de cartes.
2.2 Solution

Une application unique qui :

affiche les destinations sous forme de grille ou de liste avec image, pays, catégorie et note ;
offre une fiche détaillée pour chaque destination, avec la meilleure période et le budget ;
permet d'ajouter ses propres lieux via un formulaire (texte, choix de catégorie, case « priorité ») ;
gère les favoris et les priorités par gestes (appui long, double-tap) avec retour visuel immédiat ;
ouvre la position dans Google Maps via url_launcher.
2.3 Solution architecturale
Couche	Rôle	Fichiers
Modèles	Structures de données	models/destination.dart, models/category.dart
Données	Jeu de 11 destinations d'exemple	data/destinations_data.dart
Écrans	Pages complètes, navigation et état	screens/home_screen.dart, detail_screen.dart, add_destination_screen.dart
Widgets	Composants réutilisables	widgets/destination_card.dart, category_chips.dart, destination_image.dart
Service externe	Ouverture d'URL	url_launcher

Principe de séparation : les écrans orchestrent, les widgets affichent, les modèles décrivent les données.

3. Utilisateurs cibles (Target Users)
	Persona 1 : Sarra	Persona 2 : Karim
Profil	22 ans, étudiante	35 ans, salarié, voyageur occasionnel
Besoin	Trouver des idées à petit budget, vite	Préparer un week-end, filtrer par type de lieu
Contexte	En transport, une main sur le téléphone	Le soir à la maison, planification posée
Attentes	Interface rapide, gestes simples	Recherche, filtres, accès direct à la carte

Environnement d'usage : smartphone (écran portrait), usage ponctuel, connexion variable (données et images embarquées dans l'application). L'application a été testée dans Chrome en émulation d'écran de téléphone.

4. Exigences fonctionnelles (Functional Requirements)
4.1 Fonctionnalités priorisées
#	Fonctionnalité	Priorité	Widgets / concepts Flutter	Statut
F1	Grille de destinations avec images	Haute	GridView.builder, Image.asset, Card	Fait
F2	Bascule grille / liste	Haute	ListView.builder, IconButton, setState	Fait
F3	Fiche détaillée (note, période, budget)	Haute	Navigator.push, constructeur paramétré, Column, Stack	Fait
F4	Ouverture dans la carte	Haute	url_launcher, ElevatedButton	Fait
F5	Ajout d'un lieu (formulaire)	Haute	TextField, Radio, Checkbox, Navigator.pop(context, valeur)	Fait
F6	Favoris par appui long, priorité par double-tap	Haute	InkWell (onLongPress, onDoubleTap), SnackBar	Fait
F7	Filtre par catégorie	Moyenne	ChoiceChip, onSelected	Fait
F8	Recherche par texte	Moyenne	TextField, onChanged	Fait
F9	Suppression par glissement (mode liste)	Moyenne	Dismissible	Fait
F10	Thème clair/sombre selon l'appareil	Basse	ThemeData, ColorScheme.fromSeed	Fait
F11	Partage d'un lieu	Basse	share_plus	Non réalisé
F12	Écran dédié aux favoris	Basse	Filtrage de liste	Non réalisé
4.2 Modèles de données

Category (enum) : plage, montagne, ville, culture, desert.

Destination

Champ	Type	Description
id	String	Identifiant unique
name	String	Nom du lieu
country	String	Pays
category	Category	Catégorie
description	String	Texte descriptif
imagePath	String	Chemin de l'asset (assets/images/...)
latitude / longitude	double?	Coordonnées pour la carte (facultatives)
rating	double	Note sur 5
bestPeriod	String	Meilleure période pour visiter
budget	String	Niveau de budget (Économique, Moyen, Élevé)
isFavorite	bool	État de favori (modifiable)
isPriority	bool	Marqué « à visiter en priorité »
4.3 Interactions utilisateur
Action	Geste / contrôle	Retour immédiat
Ouvrir une fiche	onTap sur une carte	Transition vers DetailScreen
Ajouter / retirer un favori	Appui long	Icône cœur + SnackBar
Marquer en priorité	Double-tap	Icône drapeau + SnackBar
Supprimer un lieu (mode liste)	Glissement horizontal	Élément retiré + SnackBar
Filtrer	Tap sur une puce de catégorie	Liste mise à jour
Chercher	Saisie dans le champ de recherche	Liste mise à jour
Ouvrir la carte	onPressed	Google Maps ouvert
4.4 Exigences non fonctionnelles
Interface adaptée à un écran de téléphone en portrait.
Accessibilité : contrastes suffisants, tooltip sur les boutons d'icône, zones tactiles confortables.
Maintenabilité : code modulaire, noms explicites, widgets réutilisables.
Robustesse : image de secours (errorBuilder) si un fichier image est absent.
5. Structure et navigation (Application Structure and Navigation)
5.1 Arborescence du projet
travelmate/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── category.dart
│   │   └── destination.dart
│   ├── data/
│   │   └── destinations_data.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── detail_screen.dart
│   │   └── add_destination_screen.dart
│   └── widgets/
│       ├── category_chips.dart
│       ├── destination_card.dart
│       └── destination_image.dart
├── assets/images/
├── docs/                      (spécification, rapport IA, captures)
├── pubspec.yaml
└── README.md