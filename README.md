# 🇫🇷 France Secrète

**Bonjour,**

<!-- Actualisation des captures de l’application -->

<p align="center">
  <strong>REDÉCOUVREZ LA FRANCE, UN SECRET À LA FOIS.</strong><br>
  Des paysages inattendus, des lieux de caractère et un patrimoine à explorer autrement.
</p>

<p align="center">
  <a href="https://coco921609.github.io/france/"><strong>🌐 Ouvrir l’application Web</strong></a>
  &nbsp;·&nbsp;
  <a href="https://play.google.com/store/apps/details?id=com.france_secrete.france_secrete"><strong>▶ Google Play</strong></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/Coco921609/france"><strong>Code source</strong></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Dart-5B8DEF?style=flat-square&logo=flutter&logoColor=white" alt="Flutter et Dart">
  <img src="https://img.shields.io/badge/Plateformes-Android%20%7C%20Web-222222?style=flat-square" alt="Android et Web">
  <img src="https://img.shields.io/badge/Langues-Français%20%7C%20English%20%7C%20العربية-9B835B?style=flat-square" alt="Trois langues">
</p>

---

## ✦ Le concept

**France Secrète** est une application de découverte qui rassemble des lieux français aux paysages variés : châteaux, monuments, montagnes, calanques, gorges, lacs, cascades, forêts, parcs et curiosités naturelles.

L’application ne se limite pas à une liste de destinations. Elle associe des fiches de lieux, une recherche, des favoris, des cartes interactives et un espace d’outils pour préparer et personnaliser ses découvertes.

L’interface est conçue autour d’un univers sombre, de visuels immersifs, de cartes illustrées et d’une navigation adaptée aux écrans mobiles et au Web.

## ✦ L’histoire du projet — frise chronologique

Cette frise retrace les grandes étapes de création et d’évolution de France Secrète, de la première idée jusqu’à la version de décembre 2026.

```mermaid
timeline
    title L’histoire de France Secrète
    section Mars 2026
      Mi-mars : Recherche d’une idée pour créer une première application
      Fin mars : Naissance de France Secrète
               : Début des recherches de lieux méconnus et remarquables
    section Avril 2026
      Début avril : Début du développement avec Android Studio et Flutter
      13 avril : Publication sur Google Play
               : Première version avec 15 lieux
               : Version iPhone et iPad accessible au format Web, depuis un navigateur
    section Avril à septembre 2026
      Après le lancement : Ajout de nouvelles destinations
                         : Enrichissement des contenus et évolution des fonctionnalités
                         : Améliorations progressives du design
      Août : Lancement de la page Instagram France Secrète
      Septembre : Le catalogue atteint 55 lieux
    section Octobre à décembre 2026
      Octobre : Début d’une nouvelle étape de refonte visuelle
      Octobre à décembre : Travail sur le design, les cartes, la navigation et l’expérience mobile et Web
      Décembre : Mise en place du design souhaité
               : Plus de 72 lieux référencés
```

<p align="center">
  <img src="docs/frise-chronologique.svg" alt="Frise chronologique illustrée de l’histoire de France Secrète, de mars à décembre 2026" width="100%">
</p>

## ✦ Explorer les lieux

L’accueil organise les destinations en quatre grandes familles :

| Famille | Exemples de lieux et de paysages présents dans le projet |
|:--|:--|
| 🏰 **Châteaux** | Versailles, Chambord, Chantilly, Pierrefonds, Foix, Vincennes, Menthon-Saint-Bernard, Duingt et Marcilly. |
| ⛪ **Monuments** | Mont-Saint-Michel, Palais Idéal, Le Havre et les Dragons. |
| 🏞️ **Paysages** | Canyons et reliefs, calanques et côtes, montagnes, panoramas, gorges, lacs et cascades. |
| 🌿 **Sites naturels** | Parcs, forêts, curiosités naturelles, gouffres, réserves et sites insolites. |

### Quelques destinations référencées dans `lib/`

- **Canyons et paysages minéraux :** Altschlossfelsen, dune du Pilat, Orgues d’Ille, Rougier de Camarès et sentier des Ocres.
- **Eaux, lacs et gorges :** gorges du Verdon, gorges du Fier, gorges du Tarn, gorges de Nouailles, lac d’Annecy, lac d’Allos, lac de Capitello, lac d’Oô, lac Bleu, lac de Lorceyrette, cascades du Hérisson, cascades des Tufs et Sillans-la-Cascade.
- **Calanques et littoral :** calanque de Sugiton, calanques de Cassis et de Piana, côte de Granit Rose, massif de l’Estérel et anses de Guadeloupe.
- **Montagnes et panoramas :** mont Blanc, pic du Canigou, aiguilles de Bavella, cirque de Navacelles, dentelles de Montmirail, montagne Sainte-Victoire, Étretat et puy de Dôme.
- **Parcs, forêts et curiosités :** forêt de Brocéliande, forêt de Fontainebleau, forêt des Makes, forêt des volcans de la montagne Pelée, chemin des Cimes, parc des Grandes Fougères, Camargue, réserve de Scandola, gouffre de Padirac et puits tournants de Fréchencourt.

Cette liste donne des exemples tirés des fichiers de destinations du projet ; elle n’est pas une liste exhaustive.

## ✦ Cartes interactives

Deux espaces cartographiques sont accessibles depuis l’accueil et la navigation :

- **Carte de France :** repères des lieux, exploration géographique, zoom et outils liés au parcours.
- **Carte d’Outre-mer :** espace distinct pour découvrir les destinations ultramarines, notamment en Guadeloupe, Martinique, à La Réunion et en Nouvelle-Calédonie.

Les cartes sont reliées aux lieux de l’application et à l’espace de voyage. Elles permettent de visualiser les destinations et de construire un parcours à partir des lieux disponibles.

## ✦ Atelier Voyage

L’Atelier Voyage rassemble des outils de découverte, d’organisation et de personnalisation. Les fonctionnalités déclarées dans `lib/accueil.dart` comprennent notamment :

| Thème | Outils |
|:--|:--|
| 🔎 **Explorer** | Recherche tolérante aux fautes, historique, tri, affichage en mosaïque, liste ou grille, filtres par saison, effort et durée. |
| 🧭 **Préparer** | Itinéraire réordonnable, road-trip, compte à rebours, valise, cagnotte voyage et heure dorée. |
| 📍 **Suivre** | Lieux visités, notes, passeport et tampons, série quotidienne, bilan et statistiques de voyage. |
| 🎲 **Jouer** | Roulette « Surprends-moi », quiz, bingo, duel de lieux, paires de lieux et défis. |
| ✨ **Personnaliser** | ADN du voyageur, lieux jumeaux, humeur, palette du lieu, trophées, carte postale et capsule temporelle. |
| 🗺️ **Cartographier** | Carte de France, carte d’Outre-mer, outils de carte et gestion des étapes du voyage. |

Les données de l’Atelier Voyage — comme les notes, visites, itinéraires, préférences d’affichage, défis et progression — sont enregistrées localement sur l’appareil.

## ✦ Favoris et espace personnel

- **Favoris :** retrouver les destinations enregistrées et accéder à leurs fiches.
- **Profil :** personnaliser son espace utilisateur et son avatar.
- **Paramètres :** gérer les préférences de l’application, la langue et la personnalisation.
- **Navigation :** accéder aux familles de lieux, aux cartes et à l’Atelier Voyage depuis les espaces prévus dans l’interface.

## ✦ Trois langues

L’application propose une interface en :
- 🇫🇷 Français
- 🇬🇧 Anglais
- 🇸🇦 Arabe

La prise en charge de l’arabe inclut une interface adaptée à la lecture de droite à gauche.

## ✦ Aperçu réel de l’application

<p align="center">
  <strong>16 CAPTURES · ÉCRANS DE L’APPLICATION</strong><br>
  <em>Un aperçu du parcours, de l’accueil, des espaces personnels et de plusieurs fiches de destination.</em>
</p>

<table>
<tr>
<td align="center"><strong>Choix de la langue</strong><br><img src="docs/screenshots/01-choix-langue.png" alt="Choix de la langue" width="260"></td>
<td align="center"><strong>Présentation — Découverte</strong><br><img src="docs/screenshots/02-presentation-decouverte.png" alt="Présentation — Découverte" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Présentation — Évasion</strong><br><img src="docs/screenshots/03-presentation-evasion.png" alt="Présentation — Évasion" width="260"></td>
<td align="center"><strong>Présentation — Insolite</strong><br><img src="docs/screenshots/04-presentation-insolite.png" alt="Présentation — Insolite" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Présentation — Exploration</strong><br><img src="docs/screenshots/05-presentation-exploration.png" alt="Présentation — Exploration" width="260"></td>
<td align="center"><strong>Création du profil</strong><br><img src="docs/screenshots/06-profil.png" alt="Création du profil" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Accueil</strong><br><img src="docs/screenshots/07-accueil.png" alt="Accueil" width="260"></td>
<td align="center"><strong>Paramètres</strong><br><img src="docs/screenshots/08-parametres.png" alt="Paramètres" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Favoris</strong><br><img src="docs/screenshots/09-favoris.png" alt="Favoris" width="260"></td>
<td align="center"><strong>Château de Versailles</strong><br><img src="docs/screenshots/10-versailles.png" alt="Château de Versailles" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Château de Chambord</strong><br><img src="docs/screenshots/11-chambord.png" alt="Château de Chambord" width="260"></td>
<td align="center"><strong>Calanque de Sugiton</strong><br><img src="docs/screenshots/12-calanque-de-sugiton.png" alt="Calanque de Sugiton" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Dune du Pilat</strong><br><img src="docs/screenshots/13-dune-du-pilat.png" alt="Dune du Pilat" width="260"></td>
<td align="center"><strong>Gorges du Verdon</strong><br><img src="docs/screenshots/14-gorges-du-verdon.png" alt="Gorges du Verdon" width="260"></td>
</tr>
<tr>
<td align="center"><strong>Étretat</strong><br><img src="docs/screenshots/15-etretat.png" alt="Étretat" width="260"></td>
<td align="center"><strong>Mont-Saint-Michel</strong><br><img src="docs/screenshots/16-mont-saint-michel.png" alt="Mont-Saint-Michel" width="260"></td>
</tr>
</table>

<sub>Les images sont les captures présentes dans le dossier `docs/screenshots/` du dépôt. Les fiches affichées constituent un aperçu et non l’intégralité des destinations.</sub>

## ✦ Parcours dans l’application

1. **Choisir la langue** — français, anglais ou arabe.
2. **Découvrir la présentation** — parcourir les écrans d’introduction.
3. **Créer son profil** — configurer son espace personnel.
4. **Explorer l’accueil** — consulter les lieux mis en avant et les familles de destinations.
5. **Ouvrir une destination** — lire sa fiche et retrouver ses informations.
6. **Enregistrer ses favoris** — garder ses lieux préférés.
7. **Utiliser les cartes** — parcourir la France et les destinations d’Outre-mer.
8. **Préparer ses découvertes** — utiliser les outils de l’Atelier Voyage.
9. **Personnaliser l’expérience** — ajuster les paramètres et les préférences.

## ✦ Technologies du projet

| Technologie / package | Rôle dans le projet |
|:--|:--|
| **Flutter & Dart** | Interface et logique de l’application |
| **Material** | Composants d’interface |
| **Google Fonts** | Typographie |
| **Flutter Map & Latlong2** | Cartographie et coordonnées géographiques |
| **Geolocator** | Accès à la localisation |
| **Shared Preferences** | Enregistrement local des préférences et données |
| **Firebase Core & Messaging** | Services Firebase et notifications |
| **Google Mobile Ads** | Publicités mobiles |
| **Home Widget** | Intégration de widgets d’accueil |
| **Share Plus** | Partage de contenus |
| **In App Review** | Demande d’avis |
| **GitHub Actions** | Automatisation du dépôt et du déploiement |
| **Playwright & Chromium** | Automatisation des captures d’écran |

## ✦ Lancer le projet

### Prérequis

- Git
- Flutter SDK
- Android Studio ou un éditeur compatible Flutter

### Installation

```bash
git clone https://github.com/Coco921609/france.git
cd france
flutter pub get
flutter run
```

### Construire la version Web

```bash
flutter build web --base-href "/france/"
```

Pour compiler une application iOS native, un Mac équipé de Xcode est nécessaire.

## ✦ Liens

- **Application Web :** https://coco921609.github.io/france/
- **Google Play :** https://play.google.com/store/apps/details?id=com.france_secrete.france_secrete
- **Dépôt GitHub :** https://github.com/Coco921609/france
- **Documentation Flutter :** https://docs.flutter.dev/

---

<p align="center">
  <strong>FRANCE SECRÈTE</strong><br>
  <em>La beauté de la France se découvre aussi hors des sentiers battus.</em>
</p>
