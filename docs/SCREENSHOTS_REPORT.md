# TravelMate : Rapport de captures d'écran

**Auteure** : Farah Frikha
**Cours** : Mobile Development, ISB Sfax
**Dépôt** : https://github.com/frikhafarah-spec/travelmate

Ce document présente les écrans de l'application TravelMate, avec pour chacun ses composants et ce qui déclenche la navigation. Les captures ont été prises dans Chrome, en émulation d'un écran de téléphone.

---

## 1. Écran d'accueil, affichage en grille (`HomeScreen`)

![Accueil en grille](screenshots/home_grid.png)

**Composants**
- Barre d'application (`AppBar`) avec le titre « TravelMate » et un bouton pour basculer entre la grille et la liste.
- Champ de recherche (`TextField`) avec icône de loupe.
- Puces de catégorie (`ChoiceChip`) : Tous, Plage, Montagne, Ville, Culture, Désert.
- Grille de destinations (`GridView.builder`) : chaque carte affiche la photo, le nom, le pays et la catégorie.
- Bouton flottant « Ajouter » (`FloatingActionButton`).

**Navigation et interactions**
- **Tap** sur une carte : ouvre l'écran de détail.
- **Appui long** : ajoute ou retire la destination des favoris (icône cœur).
- **Double-tap** : marque la destination en priorité (icône drapeau).
- **Bouton en haut à droite** : passe en affichage liste.
- **Bouton « Ajouter »** : ouvre le formulaire d'ajout.

---

## 2. Écran d'accueil, affichage en liste

![Accueil en liste](screenshots/home_list.png)

**Composants**
- Les mêmes éléments que la grille, mais les destinations sont présentées en lignes (`ListView.builder`) : photo à gauche, nom, pays et catégorie, note avec une étoile, et icônes de favori et de priorité à droite.

**Navigation et interactions**
- Les gestes tap, appui long et double-tap sont identiques à ceux de la grille.
- **Glissement vers la gauche** (`Dismissible`) : supprime la destination, avec un message de confirmation en bas de l'écran.

---

## 3. Recherche et filtre par catégorie

![Recherche et filtre](screenshots/filter_search.png)

**Composants**
- Le champ de recherche et les puces de catégorie de l'écran d'accueil, ici avec un filtre actif.

**Interactions**
- Taper du texte dans le champ (`onChanged`) filtre les destinations par nom ou par pays.
- Choisir une puce (`onSelected`) n'affiche que les destinations de cette catégorie ; la puce « Tous » les réaffiche toutes.
- Si aucun résultat ne correspond, le message « Aucune destination trouvée » apparaît.

---

## 4. Écran de détail (`DetailScreen`)

![Détail de Tunis](screenshots/detail_tunis.png)

**Composants**
- Photo de la destination (`Image.asset`) avec un badge de note superposé (`Stack`).
- Nom, pays, puce de catégorie et puce « Priorité » si le lieu est marqué.
- Deux cartes d'information : **Meilleure période** et **Budget**.
- Description du lieu.
- Bouton « Ouvrir dans la carte » (`ElevatedButton`).
- Bouton cœur dans la barre d'application pour gérer le favori.

**Navigation et interactions**
- L'écran reçoit l'objet `Destination` choisi sur l'accueil (passage par le constructeur).
- **Flèche de retour** : `Navigator.pop`, retour à l'accueil avec l'état mis à jour (favori).
- **Bouton « Ouvrir dans la carte »** : lance Google Maps avec `url_launcher`.

---

## 5. Écran d'ajout d'un lieu (`AddDestinationScreen`)

![Formulaire d'ajout](screenshots/add_form.png)

**Composants**
- Champs de texte (`TextField`) : nom, pays et description.
- Choix de la catégorie avec des boutons radio (`RadioListTile`).
- Case à cocher « À visiter en priorité » (`CheckboxListTile`).
- Boutons « Annuler » (`TextButton`) et « Enregistrer » (`ElevatedButton`).

**Navigation et interactions**
- **« Enregistrer »** : vérifie que le nom et le pays sont remplis, puis renvoie la nouvelle `Destination` à l'accueil avec `Navigator.pop(context, destination)`. Le lieu apparaît en tête de la liste.
- **« Annuler »** : retour à l'accueil sans rien enregistrer.
- Si le nom ou le pays est vide, un message d'erreur s'affiche en bas de l'écran.

---

## 6. Ouverture de la carte (service externe)

![Google Maps](screenshots/maps.png)

**Description**
- Depuis l'écran de détail, le bouton « Ouvrir dans la carte » construit une URL Google Maps à partir des coordonnées de la destination (ou de son nom et pays pour un lieu ajouté par l'utilisateur) et l'ouvre avec `url_launcher`.
- Si la carte ne peut pas être ouverte, un message d'erreur s'affiche.

---

## 7. Plan de navigation

```
HomeScreen ──tap carte──────────> DetailScreen ──retour──> HomeScreen
HomeScreen ──bouton Ajouter─────> AddDestinationScreen ──Enregistrer (Destination)──> HomeScreen
DetailScreen ──Ouvrir dans la carte──> Google Maps (externe)
```
