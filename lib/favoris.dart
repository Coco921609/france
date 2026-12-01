import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'accueil.dart' show ModernTheme, LuxBackdrop, LuxGlass, LuxPress, LuxCategory, luxClean, luxDisplay, luxGradient, luxPlaces;

import 'chateaux/chateau_de_verseilles.dart';
import 'chateaux/chateau_de_chambord.dart';

import 'paysages/canyons/sentier_des_ocres.dart' as sentier_des_ocres;
import 'paysages/canyons/orgues_d_ille.dart' as orgues_d_ille;
import 'paysages/canyons/rougier_de_camares.dart' as rougier_de_camares;
import 'paysages/canyons/altschlossfelsen.dart' as altschlossfelsen;
import 'paysages/canyons/dune_du_pilat.dart' as dune_du_pilat;

import 'paysages/eaux/gorges_du_verdon.dart' as gorges_du_verdon;
import 'paysages/eaux/ile_de_la_vierge.dart' as ile_de_la_vierge;
import 'paysages/eaux/gorges_du_fier.dart' as gorges_du_fier;
import 'paysages/eaux/cascades_des_tufs.dart' as cascades_des_tufs;
import 'paysages/eaux/meandre_de_queuille.dart' as meandre_de_queuille;
import 'paysages/eaux/lac_de_lorceyrette.dart' as lac_de_lorceyrette;
import 'paysages/eaux/lac_d_allos.dart' as lac_d_allos;
import 'paysages/eaux/plateau_des_1000_etangs.dart' as plateau_des_1000_etangs;

import 'paysages/parcs/buttes_chaumont.dart' as buttes_chaumont;
import 'paysages/parcs/palais_ideal.dart' as palais_ideal;
import 'paysages/parcs/parc_monceau.dart' as parc_monceau;
import 'paysages/parcs/foret_fontainebleau.dart' as foret_fontainebleau;
import 'paysages/parcs/chemin_des_cimes.dart' as chemin_des_cimes;
import 'paysages/parcs/mont_saint_michel.dart' as mont_saint_michel;
import 'paysages/parcs/foret_de_broceliande.dart' as foret_de_broceliande;
import 'paysages/parcs/gouffre_de_padirac.dart' as gouffre_de_padirac;

import 'paysages/panoramas/puy_de_dome.dart' as puy_de_dome;
import 'paysages/panoramas/pont_du_gard.dart' as pont_du_gard;
import 'paysages/panoramas/marais_d_aigues_mortes.dart' as marais_d_aigues_mortes;
import 'paysages/panoramas/etretat.dart' as etretat;

import 'paysages/calanques/calanque_de_sugiton.dart' as sugiton;
import 'paysages/calanques/calanques_de_cassis.dart' as cassis;
import 'paysages/calanques/calanques_de_piana.dart' as piana;

class FavorisPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const FavorisPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF8B5CF6),
  });

  @override
  State<FavorisPage> createState() => _FavorisPageState();
}

class _FavorisPageState extends State<FavorisPage> {
  List<String> _favoriteKeys = [];
  bool _isLoading = true;

  // --- Nouvelles fonctionnalités ---
  Map<String, String> _visited = {}; // clé du lieu -> date de visite (ISO)
  String? _mood; // humeur active (filtre)
  bool _seasonOnly = false; // filtre « au top ce mois-ci »
  String? _stampedNow; // dernier lieu tamponné (pour l'animation)

  final List<Map<String, dynamic>> _masterCatalog = [
    {
      'key': 'chateau_de_verseilles',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/versailles/1.jpg',
      'title': {'fr': '🏰 Château de Versailles', 'en': '🏰 Palace of Versailles', 'ar': '🏰 قصر فرساي'},
      'subtitle': {'fr': 'Île-de-France', 'en': 'Île-de-France', 'ar': 'إيل دي فرانس'},
    },
    {
      'key': 'chateau_de_chambord',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/cham/2.jpg',
      'title': {'fr': '🏰 Château de Chambord', 'en': '🏰 Chambord Castle', 'ar': '🏰 قلعة شامبور'},
      'subtitle': {'fr': 'Centre-Val de Loire', 'en': 'Centre-Val de Loire', 'ar': 'سانتر-فال دو لوار'},
    },
    {
      'key': 'sentier_des_ocres',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/20190528-165859-largejpg.jpg',
      'title': {'fr': '🏜️ Sentier des ocres', 'en': '🏜️ Ochre Trail', 'ar': '🏜️ مسار الأوكر'},
      'subtitle': {'fr': 'Roussillon, Provence', 'en': 'Roussillon, Provence', 'ar': 'روسيون، بروفانس'},
    },
    {
      'key': 'orgues_d_ille',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/108ff4_bbb7dcb34a5d4da58a2da3b0ff554797~mv2.jpg',
      'title': {'fr': '⛰️ Les orgues d’Ille', 'en': '⛰️ Orgues d’Ille', 'ar': '⛰️ أورغ إيل'},
      'subtitle': {'fr': 'Pyrénées-Orientales', 'en': 'Pyrénées-Orientales', 'ar': 'بايرنيس أوريينتالس'},
    },
    {
      'key': 'rougier_de_camares',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/45.jpg',
      'title': {'fr': '🤠 Rougier de Camarès', 'en': '🤠 Rougier de Camarès', 'ar': '🤠 روجيه دي كاماريس'},
      'subtitle': {'fr': 'Aveyron', 'en': 'Aveyron', 'ar': 'أافيرون'},
    },
    {
      'key': 'altschlossfelsen',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/_MG_8016_bearb_Andere_080e7196a8b9e1f41bbd39c0768d7f94.jpg',
      'title': {'fr': '🧗 Altschlossfelsen', 'en': '🧗 Altschlossfelsen', 'ar': '🧗 ألتشلوسفيلسن'},
      'subtitle': {'fr': 'Moselle', 'en': 'Moselle', 'ar': 'موزيل'},
    },
    {
      'key': 'dune_du_pilat',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/sudouest-photo-1-32378160-1600.jpg',
      'title': {'fr': '🐪 La dune du Pilat', 'en': '🐪 Dune of Pilat', 'ar': '🐪 كثبان بيلا'},
      'subtitle': {'fr': 'Bassin d\'Arcachon', 'en': 'Arcachon Bay', 'ar': 'خليج أركاشون'},
    },
    {
      'key': 'gorges_du_verdon',
      'categoryKey': 'catGorges',
      'image': 'assets/images/VERDON.jpg',
      'title': {'fr': '🛶 Gorges du Verdon', 'en': '🛶 Verdon Gorges', 'ar': '🛶 مضيق فيردون'},
      'subtitle': {'fr': 'Provence-Alpes-Côte d\'Azur', 'en': 'French Riviera', 'ar': 'بروفانس ألب كوت دازور'},
    },
    {
      'key': 'ile_de_la_vierge',
      'categoryKey': 'catGorges',
      'image': 'assets/images/crique-ile-vierge-crozon.jpg',
      'title': {'fr': '🏝️ Île de la Vierge', 'en': '🏝️ Virgin Island', 'ar': '🏝️ جزيرة العذراء'},
      'subtitle': {'fr': 'Crozon, Bretagne', 'en': 'Crozon, Brittany', 'ar': 'كروئون، بريتاني'},
    },
    {
      'key': 'gorges_du_fier',
      'categoryKey': 'catGorges',
      'image': 'assets/images/gorges-du-fier-annecy-15.jpg',
      'title': {'fr': '🌉 Gorges du Fier', 'en': '🌉 Fier Gorges', 'ar': '🌉 مضيق فيير'},
      'subtitle': {'fr': 'Haute-Savoie', 'en': 'Haute-Savoie', 'ar': 'هوت سافوا'},
    },
    {
      'key': 'cascades_des_tufs',
      'categoryKey': 'catGorges',
      'image': 'assets/images/Cascade-des-Tuffes-Les-Planches-pres-Arbois.jpg',
      'title': {'fr': '💧 Cascades des Tufs', 'en': '💧 Tufs Waterfalls', 'ar': '💧 شلالات توف'},
      'subtitle': {'fr': 'Jura', 'en': 'Jura', 'ar': 'جورا'},
    },
    {
      'key': 'meandre_de_queuille',
      'categoryKey': 'catGorges',
      'image': 'assets/images/4e582873ad7ec56c2ad9a98a3cca8ed8.jpg',
      'title': {'fr': '🌿 Méandre de Queuille', 'en': '🌿 Queuille Meander', 'ar': '🌿 منعطف كويي'},
      'subtitle': {'fr': 'Auvergne', 'en': 'Auvergne', 'ar': 'أوفيرني'},
    },
    {
      'key': 'lac_de_lorceyrette',
      'categoryKey': 'catGorges',
      'image': 'assets/images/780_lac-de-lorceyrette-mducroux.jpg',
      'title': {'fr': '🇨🇦 Lac de l’Orceyrette', 'en': '🇨🇦 Lake Lorceyrette', 'ar': '🇨🇦 بحيرة لورسيريت'},
      'subtitle': {'fr': 'Hautes-Alpes', 'en': 'Hautes-Alpes', 'ar': 'هوت ألب'},
    },
    {
      'key': 'lac_d_allos',
      'categoryKey': 'catGorges',
      'image': 'assets/images/19.jpg',
      'title': {'fr': '🇳🇴 Lac d’Allos', 'en': '🇳🇴 Lake Allos', 'ar': '🇳🇴 بحيرة ألوس'},
      'subtitle': {'fr': 'Mercantour', 'en': 'Mercantour', 'ar': 'ميركانتور'},
    },
    {
      'key': 'plateau_des_1000_etangs',
      'categoryKey': 'catGorges',
      'image': 'assets/image/4.jpg',
      'title': {'fr': '🇫🇮 Plateau des 1000 Étangs', 'en': '🇫🇮 Plateau of 1000 Ponds', 'ar': '🇫🇮 هضبة ألف بركة'},
      'subtitle': {'fr': 'Haute-Saône', 'en': 'Haute-Saône', 'ar': 'هوت سون'},
    },
    {
      'key': 'buttes_chaumont',
      'categoryKey': 'catParks',
      'image': 'assets/images/parc-des-Buttes-Chaumont-de-Paris.jpg',
      'title': {'fr': '🌳 Parc Buttes-Chaumont', 'en': '🌳 Buttes-Chaumont Park', 'ar': '🌳 حديقة بوت شومون'},
      'subtitle': {'fr': 'Paris', 'en': 'Paris', 'ar': 'باريس'},
    },
    {
      'key': 'palais_ideal',
      'categoryKey': 'catParks',
      'image': 'assets/images/facteur-cheval.jpg',
      'title': {'fr': '🏯 Palais Idéal du Facteur Cheval', 'en': '🏯 Ideal Palace', 'ar': '🏯 القصر المثالي'},
      'subtitle': {'fr': 'Drôme', 'en': 'Drôme', 'ar': 'دروم'},
    },
    {
      'key': 'parc_monceau',
      'categoryKey': 'catParks',
      'image': 'assets/images/597240-visuel-paris-parc-monceau.jpg',
      'title': {'fr': '⛲ Parc Monceau', 'en': '⛲ Monceau Park', 'ar': '⛲ حديقة مونصو'},
      'subtitle': {'fr': 'Paris', 'en': 'Paris', 'ar': 'باريس'},
    },
    {
      'key': 'foret_fontainebleau',
      'categoryKey': 'catParks',
      'image': 'assets/images/foret-de-fontainebleau.jpg',
      'title': {'fr': '🌲 Forêt de Fontainebleau', 'en': '🌲 Fontainebleau Forest', 'ar': '🌲 غابة فونتينبلو'},
      'subtitle': {'fr': 'Seine-et-Marne', 'en': 'Seine-et-Marne', 'ar': 'سين ومارن'},
    },
    {
      'key': 'chemin_des_cimes',
      'categoryKey': 'catParks',
      'image': 'assets/images/88.jpg',
      'title': {'fr': '🌳 Chemin des Cimes', 'en': '🌳 Treetop Walk', 'ar': '🌳 مسار القمم'},
      'subtitle': {'fr': 'Alsace', 'en': 'Alsace', 'ar': 'ألزاس'},
    },
    {
      'key': 'mont_saint_michel',
      'categoryKey': 'catParks',
      'image': 'assets/image/24.webp',
      'title': {'fr': '🏰 Mont Saint-Michel', 'en': '🏰 Mont Saint-Michel', 'ar': '🏰 مون سان ميشل'},
      'subtitle': {'fr': 'Normandie', 'en': 'Normandy', 'ar': 'نورماندي'},
    },
    {
      'key': 'foret_de_broceliande',
      'categoryKey': 'catParks',
      'image': 'assets/image/51.jpg',
      'title': {'fr': '🧙‍♂️ Forêt de Brocéliande', 'en': '🧙‍♂️ Brocéliande Forest', 'ar': '🧙‍♂️ غابة بروسيلياند'},
      'subtitle': {'fr': 'Bretagne', 'en': 'Brittany', 'ar': 'بريتاني'},
    },
    {
      'key': 'gouffre_de_padirac',
      'categoryKey': 'catParks',
      'image': 'assets/image/58.jpg',
      'title': {'fr': '🕳️ Gouffre de Padirac', 'en': '🕳️ Padirac Cave', 'ar': '🕳️ كهف باديراك'},
      'subtitle': {'fr': 'Lot', 'en': 'Lot', 'ar': 'لوت'},
    },
    {
      'key': 'puy_de_dome',
      'categoryKey': 'catPanoramas',
      'image': 'assets/images/dome.webp',
      'title': {'fr': '🌋 Puy de Dôme', 'en': '🌋 Puy de Dôme', 'ar': '🌋 بوي دي دوم'},
      'subtitle': {'fr': 'Massif Central', 'en': 'Massif Central', 'ar': 'ماسيف سنترال'},
    },
    {
      'key': 'pont_du_gard',
      'categoryKey': 'catPanoramas',
      'image': 'assets/images/pont.webp',
      'title': {'fr': '🏛️ Pont du Gard', 'en': '🏛️ Pont du Gard', 'ar': '🏛️ بونت du غار'},
      'subtitle': {'fr': 'Gard, Occitanie', 'en': 'Gard, Occitanie', 'ar': 'غار، أوكسيتاني'},
    },
    {
      'key': 'marais_d_aigues_mortes',
      'categoryKey': 'catPanoramas',
      'image': 'assets/images/5.jpg',
      'title': {'fr': '🧂 Marais d’Aigues-Mortes', 'en': '🧂 Aigues-Mortes Salt Marshes', 'ar': '🧂 ملاحات إيغ مورت'},
      'subtitle': {'fr': 'Camargue', 'en': 'Camargue', 'ar': 'كامارغ'},
    },
    {
      'key': 'etretat',
      'categoryKey': 'catPanoramas',
      'image': 'assets/imag/33.webp',
      'title': {'fr': '🌊 Étretat', 'en': '🌊 Étretat Cliffs', 'ar': '🌊 إتريتا'},
      'subtitle': {'fr': 'Normandie', 'en': 'Normandy', 'ar': 'نورماندي'},
    },
    {
      'key': 'calanque_de_sugiton',
      'categoryKey': 'catCalanques',
      'image': 'assets/images/sugiton.jpg',
      'title': {'fr': '🌊 Calanque de Sugiton', 'en': '🌊 Sugiton Cove', 'ar': '🌊 خليج سوغيتون'},
      'subtitle': {'fr': 'Marseille', 'en': 'Marseille', 'ar': 'مارسيليا'},
    },
    {
      'key': 'calanques_de_cassis',
      'categoryKey': 'catCalanques',
      'image': 'assets/image/33.webp',
      'title': {'fr': '🚤 Calanques de Cassis', 'en': '🚤 Cassis Coves', 'ar': '🚤 خلجان كاسييس'},
      'subtitle': {'fr': 'Cassis', 'en': 'Cassis', 'ar': 'كاسيس'},
    },
    {
      'key': 'calanques_de_piana',
      'categoryKey': 'catCalanques',
      'image': 'assets/image/41.webp',
      'title': {'fr': '🌋 Calanques de Piana', 'en': '🌋 Piana Coves', 'ar': '🌋 خلجان بيانا'},
      'subtitle': {'fr': 'Corse', 'en': 'Corsica', 'ar': 'كورسيكا'},
    },
  ];

  final Map<String, Map<String, String>> _categoryNames = {
    'catChateauxHeritage': {'fr': '🏰 Châteaux & Patrimoine', 'en': '🏰 Castles & Heritage', 'ar': '🏰 القلاع والتراث'},
    'catCanyons': {'fr': '🏜️ Canyons & Déserts', 'en': '🏜️ Canyons & Deserts', 'ar': '🏜️ الأخدود والصحاري'},
    'catGorges': {'fr': '🛶 Gorges & Eaux Turquoises', 'en': '🛶 Gorges & Turquoise Waters', 'ar': '🛶 المضايق والمياه الفيروزية'},
    'catParks': {'fr': '🏛️ Parcs & Monuments Insolites', 'en': '🏛️ Unusual Parks', 'ar': '🏛️ الحدائق والآثار'},
    'catPanoramas': {'fr': '🌋 Panoramas Uniques', 'en': '🌋 Unique Panoramas', 'ar': '🌋 المناظر الطبيعية الفريدة'},
    'catCalanques': {'fr': '🌊 Les Calanques', 'en': '🌊 The Coves', 'ar': '🌊 خلجان فرنسا'},
  };

  // ==========================================================================
  //  DONNÉES DES NOUVELLES FONCTIONNALITÉS
  //  (coordonnées approximatives, meilleurs mois et humeurs : à ajuster)
  // ==========================================================================
  static const double _roadFactor = 1.3; // vol d'oiseau -> route (estimation)
  static const double _avgSpeed = 75.0; // km/h moyen
  static const Set<String> _islands = {'calanques_de_piana'};
  static const List<String> _moodOrder = ['adventure', 'relax', 'romance', 'photo', 'family'];

  final Map<String, double> _kmCache = {};

  static const Map<String, List<double>> _coords = {
    'chateau_de_verseilles': [48.8049, 2.1204],
    'chateau_de_chambord': [47.6162, 1.5170],
    'sentier_des_ocres': [43.9020, 5.2930],
    'orgues_d_ille': [42.6700, 2.6210],
    'rougier_de_camares': [43.8170, 2.8670],
    'altschlossfelsen': [49.0530, 7.4770],
    'dune_du_pilat': [44.5894, -1.2130],
    'gorges_du_verdon': [43.7480, 6.3300],
    'ile_de_la_vierge': [48.2600, -4.5500],
    'gorges_du_fier': [45.9330, 6.0230],
    'cascades_des_tufs': [46.8860, 5.7740],
    'meandre_de_queuille': [46.0000, 2.7900],
    'lac_de_lorceyrette': [44.9300, 6.7000],
    'lac_d_allos': [44.2360, 6.7130],
    'plateau_des_1000_etangs': [47.8800, 6.5700],
    'buttes_chaumont': [48.8809, 2.3831],
    'palais_ideal': [45.2547, 5.0289],
    'parc_monceau': [48.8796, 2.3089],
    'foret_fontainebleau': [48.4047, 2.6980],
    'chemin_des_cimes': [48.3600, 7.3000],
    'mont_saint_michel': [48.6361, -1.5115],
    'foret_de_broceliande': [48.0180, -2.1700],
    'gouffre_de_padirac': [44.8580, 1.7450],
    'puy_de_dome': [45.7723, 2.9640],
    'pont_du_gard': [43.9475, 4.5350],
    'marais_d_aigues_mortes': [43.5660, 4.1920],
    'etretat': [49.7070, 0.2060],
    'calanque_de_sugiton': [43.2100, 5.4400],
    'calanques_de_cassis': [43.2150, 5.5390],
    'calanques_de_piana': [42.2560, 8.6370],
  };

  static const Map<String, List<int>> _bestMonths = {
    'chateau_de_verseilles': [4, 5, 6, 7, 8, 9, 10],
    'chateau_de_chambord': [4, 5, 6, 7, 8, 9, 10],
    'sentier_des_ocres': [4, 5, 6, 9, 10],
    'orgues_d_ille': [3, 4, 5, 6, 9, 10, 11],
    'rougier_de_camares': [4, 5, 6, 9, 10],
    'altschlossfelsen': [4, 5, 6, 7, 8, 9, 10],
    'dune_du_pilat': [5, 6, 7, 8, 9],
    'gorges_du_verdon': [5, 6, 7, 8, 9],
    'ile_de_la_vierge': [6, 7, 8, 9],
    'gorges_du_fier': [4, 5, 6, 7, 8, 9, 10],
    'cascades_des_tufs': [4, 5, 6, 9, 10],
    'meandre_de_queuille': [5, 6, 7, 8, 9, 10],
    'lac_de_lorceyrette': [6, 7, 8, 9],
    'lac_d_allos': [6, 7, 8, 9],
    'plateau_des_1000_etangs': [5, 6, 7, 8, 9, 10],
    'buttes_chaumont': [4, 5, 6, 7, 8, 9, 10],
    'palais_ideal': [4, 5, 6, 7, 8, 9, 10],
    'parc_monceau': [4, 5, 6, 7, 8, 9],
    'foret_fontainebleau': [4, 5, 6, 9, 10, 11],
    'chemin_des_cimes': [4, 5, 6, 7, 8, 9, 10],
    'mont_saint_michel': [4, 5, 6, 9, 10],
    'foret_de_broceliande': [4, 5, 6, 9, 10, 11],
    'gouffre_de_padirac': [4, 5, 6, 7, 8, 9, 10],
    'puy_de_dome': [5, 6, 7, 8, 9, 10],
    'pont_du_gard': [4, 5, 6, 9, 10],
    'marais_d_aigues_mortes': [4, 5, 6, 9, 10],
    'etretat': [4, 5, 6, 7, 8, 9, 10],
    'calanque_de_sugiton': [4, 5, 6, 9, 10],
    'calanques_de_cassis': [5, 6, 9, 10],
    'calanques_de_piana': [5, 6, 9, 10],
  };

  // Humeurs classées de la plus forte à la plus faible affinité.
  static const Map<String, List<String>> _moodTags = {
    'chateau_de_verseilles': ['photo', 'family', 'romance'],
    'chateau_de_chambord': ['romance', 'photo', 'family'],
    'sentier_des_ocres': ['photo', 'family', 'relax'],
    'orgues_d_ille': ['adventure', 'photo', 'family'],
    'rougier_de_camares': ['photo', 'adventure'],
    'altschlossfelsen': ['adventure', 'photo'],
    'dune_du_pilat': ['adventure', 'family', 'photo'],
    'gorges_du_verdon': ['adventure', 'romance', 'photo'],
    'ile_de_la_vierge': ['relax', 'romance', 'photo'],
    'gorges_du_fier': ['family', 'photo', 'adventure'],
    'cascades_des_tufs': ['relax', 'family', 'photo'],
    'meandre_de_queuille': ['relax', 'romance'],
    'lac_de_lorceyrette': ['relax', 'adventure', 'photo'],
    'lac_d_allos': ['adventure', 'relax', 'photo'],
    'plateau_des_1000_etangs': ['relax', 'family'],
    'buttes_chaumont': ['relax', 'romance', 'family'],
    'palais_ideal': ['photo', 'family'],
    'parc_monceau': ['relax', 'romance'],
    'foret_fontainebleau': ['adventure', 'relax', 'family'],
    'chemin_des_cimes': ['family', 'adventure'],
    'mont_saint_michel': ['photo', 'romance', 'family'],
    'foret_de_broceliande': ['relax', 'romance', 'adventure'],
    'gouffre_de_padirac': ['adventure', 'family'],
    'puy_de_dome': ['adventure', 'photo', 'family'],
    'pont_du_gard': ['family', 'photo', 'relax'],
    'marais_d_aigues_mortes': ['relax', 'photo', 'romance'],
    'etretat': ['photo', 'romance', 'adventure'],
    'calanque_de_sugiton': ['adventure', 'relax', 'photo'],
    'calanques_de_cassis': ['romance', 'relax', 'photo'],
    'calanques_de_piana': ['adventure', 'romance', 'photo'],
  };

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, String> visited = {};
    final String? rawVisited = prefs.getString('user_visited');
    if (rawVisited != null) {
      try {
        final dynamic decoded = jsonDecode(rawVisited);
        if (decoded is Map) {
          decoded.forEach((k, v) => visited[k.toString()] = v.toString());
        }
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _favoriteKeys = prefs.getStringList('user_favorites') ?? [];
      _visited = visited;
      _isLoading = false;
    });
  }

  Future<void> _toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favoriteKeys.contains(key)) {
        _favoriteKeys.remove(key);
      } else {
        _favoriteKeys.add(key);
      }
    });
    await prefs.setStringList('user_favorites', _favoriteKeys);
  }

  Future<void> _clearAllFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favoriteKeys.clear();
    });
    await prefs.setStringList('user_favorites', _favoriteKeys);
  }

  Future<void> _navigateToPage(String key) async {
    Widget page;
    switch (key) {
      case 'chateau_de_verseilles':
        page = ChateauDeVersaillesPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'chateau_de_chambord':
        page = ChateauDeChambordPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'calanque_de_sugiton':
        page = sugiton.CalanqueDeSugitonPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'calanques_de_cassis':
        page = cassis.CalanquesDeCassisPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'calanques_de_piana':
        page = piana.CalanquesDePianaPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'altschlossfelsen':
        page = altschlossfelsen.AltschlossfelsenPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'orgues_d_ille':
        page = orgues_d_ille.OrguesIlleSurTetPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'dune_du_pilat':
        page = dune_du_pilat.DuneDuPilatPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'rougier_de_camares':
        page = rougier_de_camares.RougierCamaresPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'buttes_chaumont':
        page = buttes_chaumont.ButtesChaumontPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'palais_ideal':
        page = palais_ideal.PalaisIdealPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'foret_fontainebleau':
        page = foret_fontainebleau.ForetFontainebleauPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'chemin_des_cimes':
        page = chemin_des_cimes.CheminCimesAlsacePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'foret_de_broceliande':
        page = foret_de_broceliande.ForetDeBroceliandePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'parc_monceau':
        page = parc_monceau.ParcMonceauPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'gouffre_de_padirac':
        page = gouffre_de_padirac.LeGouffreDePadiracPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'mont_saint_michel':
        page = mont_saint_michel.MontSaintMichelPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'gorges_du_verdon':
        page = gorges_du_verdon.GorgesDuVerdonPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'ile_de_la_vierge':
        page = ile_de_la_vierge.IleDeLaViergePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'gorges_du_fier':
        page = gorges_du_fier.GorgesDuFierPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'cascades_des_tufs':
        page = cascades_des_tufs.CascadesDesTufsPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'meandre_de_queuille':
        page = meandre_de_queuille.MeandreQueuillePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_de_lorceyrette':
        page = lac_de_lorceyrette.LacOrceyrettePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_d_allos':
        page = lac_d_allos.LacDAllosPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'plateau_des_1000_etangs':
        page = plateau_des_1000_etangs.PlateauMilleEtangsPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'puy_de_dome':
        page = puy_de_dome.PuyDeDomePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'pont_du_gard':
        page = pont_du_gard.PontDuGardPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'marais_d_aigues_mortes':
        page = marais_d_aigues_mortes.MaraisSalantsAiguesMortesPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'etretat':
        page = etretat.EtretatPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'sentier_des_ocres':
        page = sentier_des_ocres.SentierDesOcresPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      default:
        return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
    await _loadFavorites();
  }

  // ==========================================================================
  //  TEXTES
  // ==========================================================================
  String _tr(String fr, String en, String ar) {
    if (widget.languageCode == 'ar') return ar;
    if (widget.languageCode == 'en') return en;
    return fr;
  }

  // ==========================================================================
  //  ACTIONS (avec possibilité d'annuler)
  // ==========================================================================
  Timer? _undoTimer;

  @override
  void dispose() {
    _undoTimer?.cancel();
    super.dispose();
  }

  void _showUndoBar(String message, VoidCallback onUndo) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    _undoTimer?.cancel();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: ModernTheme.surfaceCard,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(0.12)),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        action: SnackBarAction(
          label: _tr('Annuler', 'Undo', 'تراجع'),
          textColor: widget.themeColor,
          onPressed: onUndo,
        ),
      ),
    );
    _undoTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) ScaffoldMessenger.of(context).hideCurrentSnackBar();
    });
  }

  Future<void> _removeFavorite(String key) async {
    HapticFeedback.selectionClick();
    await _toggleFavorite(key);
    if (!mounted) return;
    _showUndoBar(
      _tr('Retiré des favoris', 'Removed from favorites', 'تمت الإزالة من المفضلة'),
          () => _toggleFavorite(key),
    );
  }

  Future<void> _clearWithUndo() async {
    HapticFeedback.mediumImpact();
    final List<String> previous = List<String>.from(_favoriteKeys);
    await _clearAllFavorites();
    if (!mounted) return;
    _showUndoBar(
      _tr('Tous les favoris retirés', 'All favorites removed', 'تمت إزالة كل المفضلة'),
          () async {
        final prefs = await SharedPreferences.getInstance();
        if (!mounted) return;
        setState(() => _favoriteKeys = previous);
        await prefs.setStringList('user_favorites', _favoriteKeys);
      },
    );
  }

  // ==========================================================================
  //  NOUVELLES FONCTIONNALITÉS
  //  1. Passeport à tampons    2. Radar de saison    3. Moteur d’humeur
  //  4. Roulette du destin     5. Road-trip malin
  // ==========================================================================
  String _titleOf(Map<String, dynamic> item) {
    final Map<String, String> m = item['title'] as Map<String, String>;
    return luxClean(m[widget.languageCode] ?? m['fr']!);
  }

  String _subtitleOf(Map<String, dynamic> item) {
    final Map<String, String> m = item['subtitle'] as Map<String, String>;
    return m[widget.languageCode] ?? m['fr']!;
  }

  void _toast(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: ModernTheme.surfaceCard,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(0.12)),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _pill(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color.withOpacity(0.16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: _WholeWordText(
              text,
              style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  //  1. PASSEPORT À TAMPONS
  // --------------------------------------------------------------------------
  Future<void> _toggleVisited(String key) async {
    final bool wasVisited = _visited.containsKey(key);
    if (wasVisited) {
      HapticFeedback.selectionClick();
    } else {
      HapticFeedback.heavyImpact();
    }
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (wasVisited) {
        _visited.remove(key);
        _stampedNow = null;
      } else {
        _visited[key] = DateTime.now().toIso8601String();
        _stampedNow = key;
      }
    });
    await prefs.setString('user_visited', jsonEncode(_visited));
  }

  String _rankLabel(int visitedCount) {
    if (visitedCount == 0) return _tr('Rêveur', 'Dreamer', 'حالم');
    if (visitedCount <= 2) return _tr('Voyageur', 'Traveler', 'مسافر');
    if (visitedCount <= 5) return _tr('Explorateur', 'Explorer', 'مستكشف');
    if (visitedCount <= 9) return _tr('Aventurier', 'Adventurer', 'مغامر');
    return _tr('Globe-trotter', 'Globetrotter', 'رحّالة');
  }

  Widget _buildStamp(String iso, {required bool animate}) {
    const Color ink = Color(0xFFE8484D);
    final bool isAr = widget.languageCode == 'ar';
    final DateTime d = DateTime.tryParse(iso) ?? DateTime.now();
    final String date =
        '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${(d.year % 100).toString().padLeft(2, '0')}';

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: animate ? 0.0 : 1.0, end: 1.0),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutBack,
      builder: (context, t, child) {
        return Opacity(
          opacity: t.clamp(0.0, 1.0).toDouble(),
          child: Transform.rotate(
            angle: -0.32,
            child: Transform.scale(scale: 2.0 - t, child: child),
          ),
        );
      },
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withOpacity(0.38),
          border: Border.all(color: ink, width: 2.2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ink.withOpacity(0.6), width: 1),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _tr('VISITÉ', 'VISITED', 'تمت الزيارة'),
                    style: TextStyle(
                      color: ink,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: isAr ? 0 : 0.8,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    date,
                    style: const TextStyle(
                      color: ink,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPassport(List<Map<String, dynamic>> allFav, bool isRtl) {
    final int total = allFav.length;
    final int visitedFav = allFav.where((i) => _visited.containsKey(i['key'])).length;
    final int visitedAll = _masterCatalog.where((i) => _visited.containsKey(i['key'])).length;
    final double p = total == 0 ? 0.0 : visitedFav / total;

    return LuxGlass(
      radius: 28,
      padding: const EdgeInsets.all(16),
      borderOpacity: 0.14,
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: p),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeOutCubic,
                    builder: (context, v, _) => CircularProgressIndicator(
                      value: v,
                      strokeWidth: 6,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(widget.themeColor),
                    ),
                  ),
                ),
                Text(
                  '$visitedFav/$total',
                  style: const TextStyle(
                    color: ModernTheme.textLight,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _WholeWordText(
                      _tr('Passeport de voyage', 'Travel passport', 'جواز السفر'),
                      style: luxDisplay(18, rtl: isRtl, letterSpacing: -0.3),
                    ),
                    _pill(Icons.workspace_premium_rounded, _rankLabel(visitedAll), widget.themeColor),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  _tr(
                    '$visitedAll/${_masterCatalog.length} lieux tamponnés',
                    '$visitedAll/${_masterCatalog.length} places stamped',
                    'تم ختم $visitedAll من ${_masterCatalog.length} مكاناً',
                  ),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _tr(
                    'Touchez le tampon d’un lieu pour valider votre visite.',
                    'Tap a place’s stamp button to log your visit.',
                    'اضغط على زر الختم في أي مكان لتسجيل زيارتك.',
                  ),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  //  2. RADAR DE SAISON
  // --------------------------------------------------------------------------
  bool _isPeak(String key) =>
      (_bestMonths[key] ?? const <int>[]).contains(DateTime.now().month);

  int? _nextPeakMonth(String key) {
    final List<int> best = _bestMonths[key] ?? const <int>[];
    final int now = DateTime.now().month;
    for (int i = 1; i <= 12; i++) {
      final int m = ((now - 1 + i) % 12) + 1;
      if (best.contains(m)) return m;
    }
    return null;
  }

  String _monthName(int m) {
    const List<String> fr = [
      'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
      'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
    ];
    const List<String> en = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    const List<String> ar = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    final List<String> list = widget.languageCode == 'ar'
        ? ar
        : (widget.languageCode == 'en' ? en : fr);
    return list[(m - 1) % 12];
  }

  Widget _buildSeasonStrip(String key, Color catColor) {
    final int now = DateTime.now().month;
    final List<int> best = _bestMonths[key] ?? const <int>[];
    return Row(
      children: [
        for (int m = 1; m <= 12; m++)
          Expanded(
            child: Container(
              height: m == now ? 9 : 5,
              margin: const EdgeInsetsDirectional.only(end: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: best.contains(m)
                    ? catColor.withOpacity(m == now ? 1.0 : 0.75)
                    : Colors.white.withOpacity(0.1),
                border: m == now ? Border.all(color: Colors.white, width: 1.2) : null,
              ),
            ),
          ),
      ],
    );
  }

  Widget _seasonPill(String key) {
    if (_isPeak(key)) {
      return _pill(
        Icons.wb_sunny_rounded,
        _tr('Au top ce mois-ci', 'At its best now', 'في أوجه الآن'),
        const Color(0xFF34D399),
      );
    }
    final int? next = _nextPeakMonth(key);
    if (next == null) return const SizedBox.shrink();
    final String month = _monthName(next);
    return _pill(
      Icons.schedule_rounded,
      _tr('Idéal dès $month', 'Best from $month', 'الأفضل من $month'),
      const Color(0xFF9CA3AF),
    );
  }

  // --------------------------------------------------------------------------
  //  3. MOTEUR D’HUMEUR
  // --------------------------------------------------------------------------
  int _affinity(String key, String mood) {
    final List<String> tags = _moodTags[key] ?? const <String>[];
    final int i = tags.indexOf(mood);
    return i < 0 ? 0 : 100 - i * 20;
  }

  IconData _moodIcon(String mood) {
    switch (mood) {
      case 'adventure':
        return Icons.terrain_rounded;
      case 'relax':
        return Icons.spa_rounded;
      case 'romance':
        return Icons.favorite_rounded;
      case 'photo':
        return Icons.photo_camera_rounded;
      default:
        return Icons.family_restroom_rounded;
    }
  }

  Color _moodColor(String mood) {
    switch (mood) {
      case 'adventure':
        return const Color(0xFFFF7A45);
      case 'relax':
        return const Color(0xFF34D399);
      case 'romance':
        return const Color(0xFFFF5C93);
      case 'photo':
        return const Color(0xFF60A5FA);
      default:
        return const Color(0xFFFBBF24);
    }
  }

  String _moodLabel(String mood) {
    switch (mood) {
      case 'adventure':
        return _tr('Aventure', 'Adventure', 'مغامرة');
      case 'relax':
        return _tr('Détente', 'Relax', 'استرخاء');
      case 'romance':
        return _tr('Romance', 'Romance', 'رومانسية');
      case 'photo':
        return _tr('Photo', 'Photo', 'تصوير');
      default:
        return _tr('Famille', 'Family', 'عائلة');
    }
  }

  bool _passesFilters(String key) {
    if (_seasonOnly && !_isPeak(key)) return false;
    if (_mood != null && !(_moodTags[key]?.contains(_mood) ?? false)) return false;
    return true;
  }

  Widget _filterChip({
    required IconData icon,
    required String label,
    required bool active,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: LuxPress(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: active ? color.withOpacity(0.22) : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: active ? color : Colors.white.withOpacity(0.12),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: active ? color : ModernTheme.textMuted),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  color: active ? ModernTheme.textLight : ModernTheme.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters(List<Map<String, dynamic>> allFav) {
    final int peakCount = allFav.where((i) => _isPeak(i['key'] as String)).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _tr('Quelle envie aujourd’hui ?', 'What are you in the mood for?', 'ما هو مزاجك اليوم؟'),
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            children: [
              _filterChip(
                icon: Icons.wb_sunny_rounded,
                label:
                '${_tr('Au top ce mois-ci', 'Best this month', 'الأفضل هذا الشهر')} · $peakCount',
                active: _seasonOnly,
                color: const Color(0xFFFBBF24),
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _seasonOnly = !_seasonOnly);
                },
              ),
              for (final String m in _moodOrder)
                _filterChip(
                  icon: _moodIcon(m),
                  label: _moodLabel(m),
                  active: _mood == m,
                  color: _moodColor(m),
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _mood = _mood == m ? null : m);
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNoMatch() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded, size: 40, color: ModernTheme.textMuted),
            const SizedBox(height: 12),
            Text(
              _tr('Aucun favori ne correspond', 'No favorite matches', 'لا يوجد مفضل مطابق'),
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            LuxPress(
              onTap: () => setState(() {
                _mood = null;
                _seasonOnly = false;
              }),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.18)),
                  color: Colors.white.withOpacity(0.06),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.refresh_rounded, size: 18, color: ModernTheme.textLight),
                    const SizedBox(width: 8),
                    Text(
                      _tr('Réinitialiser', 'Reset filters', 'إعادة الضبط'),
                      style: const TextStyle(
                        color: ModernTheme.textLight,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  //  OUTILS : boutons Roulette + Road-trip
  // --------------------------------------------------------------------------
  Widget _buildToolsRow(List<Map<String, dynamic>> allFav) {
    return Row(
      children: [
        Expanded(
          child: LuxPress(
            onTap: () => _openDestiny(allFav),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: luxGradient(widget.themeColor),
                boxShadow: [
                  BoxShadow(
                    color: widget.themeColor.withOpacity(0.4),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.casino_rounded, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Flexible(
                    child: _WholeWordText(
                      _tr('Roulette du destin', 'Destiny spin', 'عجلة القدر'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: LuxPress(
            onTap: () => _showRoadTrip(allFav),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white.withOpacity(0.07),
                border: Border.all(color: Colors.white.withOpacity(0.16)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.route_rounded, color: widget.themeColor, size: 20),
                  const SizedBox(width: 8),
                  Flexible(
                    child: _WholeWordText(
                      _tr('Road-trip malin', 'Smart road trip', 'رحلة ذكية'),
                      style: const TextStyle(
                        color: ModernTheme.textLight,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------------------------------
  //  4. ROULETTE DU DESTIN
  // --------------------------------------------------------------------------
  void _openDestiny(List<Map<String, dynamic>> allFav) {
    if (allFav.length < 2) {
      _toast(_tr(
        'Ajoutez au moins 2 favoris pour lancer la roulette.',
        'Add at least 2 favorites to spin the wheel.',
        'أضف مكانين مفضلين على الأقل لتدوير العجلة.',
      ));
      return;
    }
    final List<Map<String, dynamic>> unvisited =
    allFav.where((i) => !_visited.containsKey(i['key'])).toList();
    final List<Map<String, dynamic>> pool = unvisited.length >= 2 ? unvisited : allFav;
    final Set<String> boosted = {
      for (final Map<String, dynamic> i in pool)
        if (_isPeak(i['key'] as String)) i['key'] as String,
    };
    HapticFeedback.mediumImpact();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _DestinySheet(
        pool: pool,
        boosted: boosted,
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        imageBuilder: _image,
        onGo: _navigateToPage,
      ),
    );
  }

  // --------------------------------------------------------------------------
  //  5. ROAD-TRIP MALIN
  // --------------------------------------------------------------------------
  double _km(String a, String b) {
    final String id = a.compareTo(b) < 0 ? '$a|$b' : '$b|$a';
    final double? cached = _kmCache[id];
    if (cached != null) return cached;
    final List<double> p = _coords[a]!;
    final List<double> q = _coords[b]!;
    const double r = 6371.0;
    final double dLat = (q[0] - p[0]) * pi / 180;
    final double dLng = (q[1] - p[1]) * pi / 180;
    final double h = sin(dLat / 2) * sin(dLat / 2) +
        cos(p[0] * pi / 180) * cos(q[0] * pi / 180) * sin(dLng / 2) * sin(dLng / 2);
    final double d = 2 * r * asin(sqrt(h));
    _kmCache[id] = d;
    return d;
  }

  double _routeLength(List<String> r) {
    double s = 0;
    for (int i = 0; i < r.length - 1; i++) {
      s += _km(r[i], r[i + 1]);
    }
    return s;
  }

  // Plus proche voisin depuis chaque départ possible + amélioration 2-opt.
  List<String> _optimizeRoute(List<String> keys) {
    if (keys.length <= 2) return List<String>.from(keys);
    List<String> best = List<String>.from(keys);
    double bestLen = double.infinity;

    for (final String start in keys) {
      final List<String> left = List<String>.from(keys)..remove(start);
      final List<String> route = <String>[start];
      while (left.isNotEmpty) {
        final String last = route.last;
        left.sort((a, b) => _km(last, a).compareTo(_km(last, b)));
        route.add(left.removeAt(0));
      }

      bool improved = true;
      while (improved) {
        improved = false;
        for (int i = 1; i < route.length - 1; i++) {
          for (int j = i + 1; j < route.length; j++) {
            final List<String> cand = <String>[
              ...route.sublist(0, i),
              ...route.sublist(i, j + 1).reversed,
              ...route.sublist(j + 1),
            ];
            if (_routeLength(cand) + 1e-9 < _routeLength(route)) {
              route
                ..clear()
                ..addAll(cand);
              improved = true;
            }
          }
        }
      }

      final double len = _routeLength(route);
      if (len < bestLen) {
        bestLen = len;
        best = List<String>.from(route);
      }
    }
    return best;
  }

  String _fmtHours(double h) {
    final int totalMin = (h * 60).round();
    final int hh = totalMin ~/ 60;
    final int mm = totalMin % 60;
    if (hh == 0) return '$mm min';
    return '${hh}h${mm.toString().padLeft(2, '0')}';
  }

  Widget _statBox(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white.withOpacity(0.06),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: ModernTheme.textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roadStop(int n, Map<String, dynamic> item) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: luxGradient(widget.themeColor),
          ),
          child: Text(
            '$n',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withOpacity(0.06),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _image(item['image'].toString(), 52),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _WholeWordText(
                        _titleOf(item),
                        style: const TextStyle(
                          color: ModernTheme.textLight,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      _WholeWordText(
                        _subtitleOf(item),
                        style: const TextStyle(
                          color: ModernTheme.textMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _roadLeg(double km) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 15, top: 4, bottom: 4),
      child: Row(
        children: [
          Container(width: 2, height: 36, color: widget.themeColor.withOpacity(0.45)),
          const SizedBox(width: 26),
          const Icon(Icons.directions_car_rounded, size: 15, color: ModernTheme.textMuted),
          const SizedBox(width: 6),
          Text(
            '${km.round()} km · ${_fmtHours(km / _avgSpeed)}',
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _showRoadTrip(List<Map<String, dynamic>> allFav) {
    final Map<String, Map<String, dynamic>> byKey = {
      for (final Map<String, dynamic> i in allFav) i['key'] as String: i,
    };
    final List<String> mainland = byKey.keys
        .where((k) => _coords.containsKey(k) && !_islands.contains(k))
        .toList();
    final bool hasIsland = byKey.keys.any((k) => _islands.contains(k));

    if (mainland.length < 2) {
      _toast(_tr(
        'Ajoutez au moins 2 favoris sur le continent pour tracer un road-trip.',
        'Add at least 2 mainland favorites to plan a road trip.',
        'أضف مكانين مفضلين على الأقل في البر الرئيسي لرسم رحلة.',
      ));
      return;
    }

    HapticFeedback.mediumImpact();
    final List<String> route = _optimizeRoute(mainland);
    final List<double> legs = [
      for (int i = 0; i < route.length - 1; i++) _km(route[i], route[i + 1]) * _roadFactor,
    ];
    final double totalKm = legs.fold<double>(0.0, (a, b) => a + b);
    final bool isRtl = widget.languageCode == 'ar';
    bool copied = false;

    String buildText() {
      final StringBuffer sb = StringBuffer();
      sb.writeln(_tr('Mon road-trip', 'My road trip', 'رحلتي'));
      for (int i = 0; i < route.length; i++) {
        sb.writeln('${i + 1}. ${_titleOf(byKey[route[i]]!)}');
        if (i < legs.length) {
          sb.writeln('   ↓ ${legs[i].round()} km · ${_fmtHours(legs[i] / _avgSpeed)}');
        }
      }
      sb.writeln('≈ ${totalKm.round()} km · ${_fmtHours(totalKm / _avgSpeed)}');
      return sb.toString();
    }

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            final String footnote = _tr(
              'Estimation d’après la distance à vol d’oiseau (+30 %), à 75 km/h de moyenne.',
              'Estimate based on straight-line distance (+30%), at an average of 75 km/h.',
              'تقدير مبني على المسافة المباشرة (+30٪) بمتوسط سرعة 75 كم/س.',
            );
            final String islandNote = _tr(
              'La Corse est exclue du circuit : traversée en ferry ou avion.',
              'Corsica is excluded from the route: ferry or flight needed.',
              'تم استبعاد كورسيكا من المسار: يلزم عبّارة أو طائرة.',
            );
            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: Container(
                height: MediaQuery.of(ctx).size.height * 0.82,
                decoration: BoxDecoration(
                  color: ModernTheme.background,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Icon(Icons.route_rounded, color: widget.themeColor, size: 26),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              _tr('Road-trip malin', 'Smart road trip', 'رحلة ذكية'),
                              style: luxDisplay(26, rtl: isRtl, letterSpacing: -0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          _statBox('${route.length}', _tr('étapes', 'stops', 'محطات')),
                          const SizedBox(width: 10),
                          _statBox('≈ ${totalKm.round()}', 'km'),
                          const SizedBox(width: 10),
                          _statBox(
                            _fmtHours(totalKm / _avgSpeed),
                            _tr('de route', 'driving', 'قيادة'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(24, 6, 24, 12),
                        children: [
                          for (int i = 0; i < route.length; i++) ...[
                            _roadStop(i + 1, byKey[route[i]]!),
                            if (i < route.length - 1) _roadLeg(legs[i]),
                          ],
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        24,
                        6,
                        24,
                        MediaQuery.of(ctx).padding.bottom + 16,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            hasIsland ? '$footnote\n$islandNote' : footnote,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: ModernTheme.textMuted,
                              fontSize: 11.5,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          LuxPress(
                            onTap: () async {
                              await Clipboard.setData(ClipboardData(text: buildText()));
                              HapticFeedback.selectionClick();
                              setSheet(() => copied = true);
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                gradient: luxGradient(widget.themeColor),
                                boxShadow: [
                                  BoxShadow(
                                    color: widget.themeColor.withOpacity(0.4),
                                    blurRadius: 18,
                                    offset: const Offset(0, 7),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    copied ? Icons.check_rounded : Icons.content_copy_rounded,
                                    color: Colors.white,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    copied
                                        ? _tr('Itinéraire copié', 'Route copied', 'تم نسخ المسار')
                                        : _tr('Copier l’itinéraire', 'Copy route', 'نسخ المسار'),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================================================
  //  LE LABO : 5 NOUVEAUTÉS
  //  1. Capsule temporelle   2. Duel des favoris   3. Constellation de France
  //  4. ADN de voyageur      5. Heure dorée
  // ==========================================================================
  void _openLab(Widget Function(BuildContext) builder) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: builder,
    );
  }

  void _openCapsules(List<Map<String, dynamic>> allFav) {
    _openLab(
          (ctx) => _CapsuleSheet(
        favorites: allFav,
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        imageBuilder: _image,
      ),
    );
  }

  void _openDuel(List<Map<String, dynamic>> allFav) {
    if (allFav.length < 2) {
      _toast(_tr(
        'Ajoutez au moins 2 favoris pour lancer un duel.',
        'Add at least 2 favorites to start a duel.',
        'أضف مكانين مفضلين على الأقل لبدء مواجهة.',
      ));
      return;
    }
    _openLab(
          (ctx) => _DuelSheet(
        favorites: allFav,
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        imageBuilder: _image,
      ),
    );
  }

  void _openConstellation(List<Map<String, dynamic>> allFav) {
    final List<String> mainland = [
      for (final Map<String, dynamic> i in allFav)
        if (_coords.containsKey(i['key']) && !_islands.contains(i['key'])) i['key'] as String,
    ];
    final List<String> route = mainland.length >= 2 ? _optimizeRoute(mainland) : mainland;
    _openLab(
          (ctx) => _ConstellationSheet(
        favorites: allFav,
        route: route,
        visited: Map<String, String>.from(_visited),
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
      ),
    );
  }

  void _openDna(List<Map<String, dynamic>> allFav) {
    _openLab(
          (ctx) => _DnaSheet(
        favorites: allFav,
        catalog: _masterCatalog,
        visited: Map<String, String>.from(_visited),
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        imageBuilder: _image,
        onGo: _navigateToPage,
      ),
    );
  }

  void _openGolden(List<Map<String, dynamic>> allFav) {
    _openLab(
          (ctx) => _GoldenSheet(
        favorites: allFav,
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
      ),
    );
  }

  Widget _labTile({
    required IconData icon,
    required Color color,
    required String title,
    required String desc,
    required VoidCallback onTap,
  }) {
    return LuxPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.2), Colors.white.withOpacity(0.04)],
          ),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: color.withOpacity(0.2),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 12),
            _WholeWordText(
              title,
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              style: const TextStyle(
                color: ModernTheme.textMuted,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLab(List<Map<String, dynamic>> allFav) {
    final List<Widget> tiles = [
      _labTile(
        icon: Icons.hourglass_top_rounded,
        color: const Color(0xFFFBBF24),
        title: _tr('Capsule temporelle', 'Time capsule', 'كبسولة الزمن'),
        desc: _tr(
          'Écrivez à votre futur vous : elle s’ouvre quand la saison du lieu arrive.',
          'Write to your future self: it opens when the place’s season arrives.',
          'اكتب لنفسك في المستقبل: تُفتح عند حلول موسم المكان.',
        ),
        onTap: () => _openCapsules(allFav),
      ),
      _labTile(
        icon: Icons.sports_kabaddi_rounded,
        color: const Color(0xFFFF5C93),
        title: _tr('Duel des favoris', 'Favorites duel', 'مواجهة المفضلة'),
        desc: _tr(
          'Choisissez entre deux lieux : votre classement Elo se construit tout seul.',
          'Pick between two places: your personal Elo ranking builds itself.',
          'اختر بين مكانين: يُبنى ترتيبك الشخصي تلقائياً.',
        ),
        onTap: () => _openDuel(allFav),
      ),
      _labTile(
        icon: Icons.auto_awesome_rounded,
        color: const Color(0xFF60A5FA),
        title: _tr('Constellation de France', 'France constellation', 'كوكبة فرنسا'),
        desc: _tr(
          'Vos lieux deviennent des étoiles reliées par votre road-trip.',
          'Your places become stars linked by your road trip.',
          'أماكنك تتحول إلى نجوم يربطها مسار رحلتك.',
        ),
        onTap: () => _openConstellation(allFav),
      ),
      _labTile(
        icon: Icons.fingerprint_rounded,
        color: const Color(0xFF34D399),
        title: _tr('ADN de voyageur', 'Traveler DNA', 'بصمة المسافر'),
        desc: _tr(
          'Votre profil secret, calculé depuis vos favoris, et les lieux faits pour vous.',
          'Your hidden profile from your favorites, plus places made for you.',
          'ملفك الخفي من مفضلتك، وأماكن صُنعت لك.',
        ),
        onTap: () => _openDna(allFav),
      ),
      _labTile(
        icon: Icons.wb_twilight_rounded,
        color: const Color(0xFFFF7A45),
        title: _tr('Heure dorée', 'Golden hour', 'الساعة الذهبية'),
        desc: _tr(
          'Lever, coucher du soleil et meilleure lumière photo sur chaque lieu.',
          'Sunrise, sunset and the best photo light at each place.',
          'الشروق والغروب وأفضل إضاءة للتصوير في كل مكان.',
        ),
        onTap: () => _openGolden(allFav),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _tr('Le Labo', 'The Lab', 'المختبر'),
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _tr(
            '5 nouvelles façons de vivre vos favoris.',
            '5 new ways to live your favorites.',
            '5 طرق جديدة لتعيش مفضلتك.',
          ),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.4),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, c) {
            final double w = (c.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (int i = 0; i < tiles.length; i++)
                  SizedBox(
                    width: i == tiles.length - 1 ? c.maxWidth : w,
                    child: tiles[i],
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  // ==========================================================================
  //  PETITS COMPOSANTS
  // ==========================================================================
  Widget _image(String path, double size) {
    final Widget fallback = Container(
      width: size,
      height: size,
      color: ModernTheme.surfaceCard,
      child: const Icon(
        Icons.image_not_supported_rounded,
        color: ModernTheme.textMuted,
        size: 22,
      ),
    );
    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: (size * 3).round(),
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }
    return Image.network(
      path,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  Widget _roundButton({required IconData icon, required VoidCallback? onTap}) {
    final bool enabled = onTap != null;
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(
        radius: 22,
        width: 44,
        height: 44,
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 20,
          textDirection: TextDirection.ltr,
          color: enabled ? ModernTheme.textLight : Colors.white.withOpacity(0.25),
        ),
      ),
    );
  }

  Widget _buildSummary(List<Map<String, dynamic>> all, int total, bool isRtl) {
    final List<Map<String, dynamic>> shown = all.take(4).toList();
    const double d = 54;
    const double step = 32;

    return LuxGlass(
      radius: 30,
      padding: const EdgeInsets.all(16),
      borderOpacity: 0.16,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          widget.themeColor.withOpacity(0.28),
          widget.themeColor.withOpacity(0.07),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: d + (shown.length - 1) * step,
            height: d,
            child: Stack(
              children: [
                for (int i = 0; i < shown.length; i++)
                  PositionedDirectional(
                    start: i * step,
                    child: Container(
                      width: d,
                      height: d,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ModernTheme.background, width: 3),
                      ),
                      child: ClipOval(child: _image(shown[i]['image'].toString(), d - 6)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  luxPlaces(total, widget.languageCode),
                  style: luxDisplay(24, rtl: isRtl, letterSpacing: -0.4),
                ),
                const SizedBox(height: 4),
                Text(
                  _tr(
                    'enregistrés dans vos favoris',
                    'saved to your favorites',
                    'محفوظة في مفضلتك',
                  ),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String catKey, int count) {
    final Color c = LuxCategory.color(catKey);
    final Map<String, String> names = _categoryNames[catKey] ?? {};
    final String label = luxClean(names[widget.languageCode] ?? names['fr'] ?? catKey);

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: c.withOpacity(0.15),
            border: Border.all(color: c.withOpacity(0.4), width: 1),
          ),
          child: Icon(LuxCategory.icon(catKey), color: c, size: 21),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _WholeWordText(
            label,
            style: const TextStyle(
              color: ModernTheme.textLight,
              fontSize: 16.5,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          luxPlaces(count, widget.languageCode),
          style: const TextStyle(
            color: ModernTheme.textMuted,
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildFavCard(Map<String, dynamic> item, String catKey, bool isRtl) {
    final String title = _titleOf(item);
    final String subtitle = _subtitleOf(item);
    final String key = item['key'] as String;
    final Color catColor = LuxCategory.color(catKey);
    final bool visited = _visited.containsKey(key);
    const Color ink = Color(0xFFE8484D);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: LuxPress(
        onTap: () => _navigateToPage(key),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.09),
                Colors.white.withOpacity(0.03),
              ],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 92,
                height: 92,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: _image(item['image'].toString(), 92),
                    ),
                    if (visited)
                      PositionedDirectional(
                        end: 3,
                        bottom: 3,
                        child: _buildStamp(_visited[key]!, animate: key == _stampedNow),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _WholeWordText(
                      title,
                      style: luxDisplay(
                        18,
                        rtl: isRtl,
                        height: 1.15,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.place_rounded, size: 15, color: catColor),
                        const SizedBox(width: 5),
                        Expanded(
                          child: _WholeWordText(
                            subtitle,
                            style: const TextStyle(
                              color: ModernTheme.textMuted,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _seasonPill(key),
                        if (_mood != null)
                          _pill(
                            _moodIcon(_mood!),
                            '${_tr('Affinité', 'Match', 'توافق')} ${_affinity(key, _mood!)}%',
                            _moodColor(_mood!),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildSeasonStrip(key, catColor),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _removeFavorite(key),
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ModernTheme.secondaryAccent,
                        boxShadow: [
                          BoxShadow(
                            color: ModernTheme.secondaryAccent.withOpacity(0.45),
                            blurRadius: 14,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Tooltip(
                    message: visited
                        ? _tr('Retirer le tampon', 'Remove stamp', 'إزالة الختم')
                        : _tr('Tamponner : j’y suis allé', 'Stamp: I’ve been here', 'اختم: زرت هذا المكان'),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _toggleVisited(key),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: visited ? ink.withOpacity(0.2) : Colors.white.withOpacity(0.07),
                          border: Border.all(
                            color: visited ? ink : Colors.white.withOpacity(0.18),
                            width: 1.2,
                          ),
                        ),
                        child: Icon(
                          visited ? Icons.verified_rounded : Icons.where_to_vote_outlined,
                          size: 19,
                          color: visited ? ink : ModernTheme.textMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty(bool isRtl, String emptyText) {
    return Padding(
      padding: const EdgeInsets.only(top: 56),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    widget.themeColor.withOpacity(0.30),
                    widget.themeColor.withOpacity(0.0),
                  ],
                ),
              ),
              child: const Center(
                child: LuxGlass(
                  radius: 40,
                  width: 82,
                  height: 82,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.favorite_border_rounded,
                    size: 38,
                    color: ModernTheme.secondaryAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              emptyText,
              textAlign: TextAlign.center,
              style: luxDisplay(24, rtl: isRtl, height: 1.15, letterSpacing: -0.4),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                _tr(
                  'Touchez le cœur d’un lieu pour le retrouver ici.',
                  'Tap the heart on a place to find it here.',
                  'اضغط على القلب في أي مكان لتجده هنا.',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: ModernTheme.textMuted,
                  fontSize: 14,
                  height: 1.55,
                ),
              ),
            ),
            const SizedBox(height: 28),
            LuxPress(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: luxGradient(widget.themeColor),
                  boxShadow: [
                    BoxShadow(
                      color: widget.themeColor.withOpacity(0.45),
                      blurRadius: 22,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.explore_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 9),
                    Text(
                      _tr('Explorer les lieux', 'Explore places', 'استكشف الأماكن'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  //  BUILD
  // ==========================================================================
  @override
  Widget build(BuildContext context) {
    final bool isRtl = widget.languageCode == 'ar';
    final MediaQueryData mq = MediaQuery.of(context);

    final String titleText = _tr('Mes Favoris', 'Favorites', 'المفضلة');
    final String subtitleText = _tr(
      'Vos lieux enregistrés par catégorie',
      'Your saved places by category',
      'أماكنك المحفوظة حسب الفئات',
    );
    final String emptyText = _tr(
      'Aucun favori ajouté pour le moment',
      'No favorites added yet',
      'لا توجد أماكن مفضلة حالياً',
    );
    final String clearText = _tr('Retirer tout', 'Clear all', 'إزالة الكل');

    // Tous les favoris (non filtrés) : résumé, passeport, roulette, road-trip.
    final List<Map<String, dynamic>> allFav =
    _masterCatalog.where((i) => _favoriteKeys.contains(i['key'])).toList();
    final int total = allFav.length;

    // Favoris visibles après filtres (saison / humeur), groupés par catégorie.
    final Map<String, List<Map<String, dynamic>>> groupedFavorites = {};
    for (final Map<String, dynamic> item in allFav) {
      if (!_passesFilters(item['key'] as String)) continue;
      final String catKey = item['categoryKey'] as String;
      groupedFavorites.putIfAbsent(catKey, () => []);
      groupedFavorites[catKey]!.add(item);
    }
    if (_mood != null) {
      final String mood = _mood!;
      for (final List<Map<String, dynamic>> list in groupedFavorites.values) {
        list.sort((a, b) =>
            _affinity(b['key'] as String, mood).compareTo(_affinity(a['key'] as String, mood)));
      }
    }

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: ModernTheme.background,
        body: LuxBackdrop(
          color: widget.themeColor,
          child: _isLoading
              ? Center(child: CircularProgressIndicator(color: widget.themeColor))
              : SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(20, mq.padding.top + 12, 20, mq.padding.bottom + 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _roundButton(
                      icon: isRtl
                          ? Icons.arrow_forward_ios_rounded
                          : Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Tooltip(
                      message: clearText,
                      child: _roundButton(
                        icon: Icons.delete_sweep_rounded,
                        onTap: total == 0 ? null : _clearWithUndo,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Flexible(
                      child: _WholeWordText(
                        titleText,
                        style: luxDisplay(50, rtl: isRtl, height: 1.0, letterSpacing: -1.8),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Icon(
                        Icons.favorite_rounded,
                        color: ModernTheme.secondaryAccent,
                        size: 30,
                        shadows: [
                          Shadow(
                            color: ModernTheme.secondaryAccent.withOpacity(0.6),
                            blurRadius: 18,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  subtitleText,
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 26),
                if (allFav.isEmpty)
                  _buildEmpty(isRtl, emptyText)
                else ...[
                  _buildSummary(allFav, total, isRtl),
                  const SizedBox(height: 16),
                  _buildToolsRow(allFav),
                  const SizedBox(height: 16),
                  _buildPassport(allFav, isRtl),
                  const SizedBox(height: 24),
                  _buildLab(allFav),
                  const SizedBox(height: 24),
                  _buildFilters(allFav),
                  const SizedBox(height: 26),
                  if (groupedFavorites.isEmpty)
                    _buildNoMatch()
                  else
                    for (final entry in groupedFavorites.entries) ...[
                      _buildSectionTitle(entry.key, entry.value.length),
                      const SizedBox(height: 14),
                      for (final item in entry.value)
                        _buildFavCard(item, entry.key, isRtl),
                      const SizedBox(height: 14),
                    ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  ROULETTE DU DESTIN : tire au sort ta prochaine escapade parmi tes favoris
//  (privilégie les lieux pas encore visités et ceux de saison)
// ============================================================================
class _DestinySheet extends StatefulWidget {
  final List<Map<String, dynamic>> pool;
  final Set<String> boosted;
  final String languageCode;
  final Color themeColor;
  final Widget Function(String path, double size) imageBuilder;
  final void Function(String key) onGo;

  const _DestinySheet({
    required this.pool,
    required this.boosted,
    required this.languageCode,
    required this.themeColor,
    required this.imageBuilder,
    required this.onGo,
  });

  @override
  State<_DestinySheet> createState() => _DestinySheetState();
}

class _DestinySheetState extends State<_DestinySheet> {
  final Random _rng = Random();
  Timer? _timer;
  Map<String, dynamic>? _current;
  int _tick = 0;
  bool _done = false;

  String _tr(String fr, String en, String ar) {
    if (widget.languageCode == 'ar') return ar;
    if (widget.languageCode == 'en') return en;
    return fr;
  }

  @override
  void initState() {
    super.initState();
    _startSpin();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startSpin() {
    _timer?.cancel();
    _done = false;

    // Tirage pondéré : les lieux de saison ont 3 fois plus de chances.
    final List<Map<String, dynamic>> weighted = [
      for (final Map<String, dynamic> it in widget.pool)
        for (int k = 0; k < (widget.boosted.contains(it['key']) ? 3 : 1); k++) it,
    ];
    final Map<String, dynamic> winner = weighted[_rng.nextInt(weighted.length)];

    const int steps = 24;
    int i = 0;

    void next() {
      if (!mounted) return;
      i++;
      final bool last = i >= steps;
      Map<String, dynamic> pick = winner;
      if (!last) {
        do {
          pick = widget.pool[_rng.nextInt(widget.pool.length)];
        } while (widget.pool.length > 1 && pick['key'] == _current?['key']);
      }
      HapticFeedback.selectionClick();
      setState(() {
        _current = pick;
        _tick++;
        _done = last;
      });
      if (last) {
        HapticFeedback.heavyImpact();
        return;
      }
      // Décélération : ~55 ms au début, ~290 ms à la fin.
      final int delay = 55 + (i * i * 0.45).round();
      _timer = Timer(Duration(milliseconds: delay), next);
    }

    _timer = Timer(const Duration(milliseconds: 350), next);
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = widget.languageCode == 'ar';
    final Map<String, dynamic>? item = _current;
    String title = '';
    String subtitle = '';
    String image = '';
    bool inSeason = false;
    if (item != null) {
      final Map<String, String> t = item['title'] as Map<String, String>;
      final Map<String, String> s = item['subtitle'] as Map<String, String>;
      title = luxClean(t[widget.languageCode] ?? t['fr']!);
      subtitle = s[widget.languageCode] ?? s['fr']!;
      image = item['image'].toString();
      inSeason = widget.boosted.contains(item['key']);
    }
    const double size = 230;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        decoration: BoxDecoration(
          color: ModernTheme.background,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        padding: EdgeInsets.fromLTRB(24, 12, 24, MediaQuery.of(context).padding.bottom + 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _done
                    ? _tr('Ta prochaine escapade !', 'Your next getaway!', 'وجهتك القادمة!')
                    : _tr('Le destin choisit…', 'Destiny is choosing…', 'القدر يختار…'),
                key: ValueKey<bool>(_done),
                textAlign: TextAlign.center,
                style: luxDisplay(24, rtl: isRtl, letterSpacing: -0.4),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: size + 12,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 110),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.25),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: item == null
                      ? const SizedBox(key: ValueKey<int>(-1), width: size, height: size)
                      : Container(
                    key: ValueKey<int>(_tick),
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(38),
                      border: Border.all(
                        color: _done ? widget.themeColor : Colors.white.withOpacity(0.12),
                        width: _done ? 3 : 1,
                      ),
                      boxShadow: _done
                          ? [
                        BoxShadow(
                          color: widget.themeColor.withOpacity(0.55),
                          blurRadius: 40,
                        ),
                      ]
                          : const [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(34),
                      child: widget.imageBuilder(image, size),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 84),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _WholeWordText(
                    title,
                    textAlign: TextAlign.center,
                    style: luxDisplay(22, rtl: isRtl, height: 1.15, letterSpacing: -0.4),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: ModernTheme.textMuted,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_done && inSeason) ...[
                    const SizedBox(height: 6),
                    Text(
                      _tr(
                        'Parfait en cette saison',
                        'Perfect at this time of year',
                        'مثالي في هذا الموسم',
                      ),
                      style: const TextStyle(
                        color: Color(0xFF34D399),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _done ? 1.0 : 0.0,
              child: Row(
                children: [
                  Expanded(
                    child: LuxPress(
                      onTap: _done
                          ? () {
                        setState(() => _done = false);
                        _startSpin();
                      }
                          : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          color: Colors.white.withOpacity(0.07),
                          border: Border.all(color: Colors.white.withOpacity(0.16)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.replay_rounded, size: 19, color: ModernTheme.textLight),
                            const SizedBox(width: 7),
                            Flexible(
                              child: _WholeWordText(
                                _tr('Relancer', 'Spin again', 'أعد السحب'),
                                style: const TextStyle(
                                  color: ModernTheme.textLight,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: LuxPress(
                      onTap: (_done && item != null)
                          ? () {
                        Navigator.pop(context);
                        widget.onGo(item['key'] as String);
                      }
                          : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          gradient: luxGradient(widget.themeColor),
                          boxShadow: [
                            BoxShadow(
                              color: widget.themeColor.withOpacity(0.45),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.explore_rounded, size: 19, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              _tr('Découvrir', 'Discover', 'اكتشف'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  OUTILS COMMUNS DU LABO
//  Texte qui ne coupe jamais un mot, fenêtre modale, bouton dégradé.
// ============================================================================
String _trL(String lang, String fr, String en, String ar) {
  if (lang == 'ar') return ar;
  if (lang == 'en') return en;
  return fr;
}

String _itemTitle(Map<String, dynamic> item, String lang) {
  final Map<String, String> m = item['title'] as Map<String, String>;
  return luxClean(m[lang] ?? m['fr']!);
}

String _itemSubtitle(Map<String, dynamic> item, String lang) {
  final Map<String, String> m = item['subtitle'] as Map<String, String>;
  return m[lang] ?? m['fr']!;
}

String _fmtDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

/// Texte qui retourne à la ligne entre les mots et qui réduit sa taille
/// si un seul mot est plus large que la place disponible : aucun mot n'est
/// jamais coupé en deux et il n'y a jamais de « … ».
class _WholeWordText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  const _WholeWordText(this.text, {required this.style, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxW = constraints.maxWidth;
        double fontSize = style.fontSize ?? 14.0;
        if (maxW.isFinite && maxW > 0) {
          final TextDirection dir = Directionality.of(context);
          final TextScaler scaler = MediaQuery.textScalerOf(context);
          double longest = 0;
          for (final String w in text.split(RegExp(r'\s+'))) {
            if (w.isEmpty) continue;
            final TextPainter tp = TextPainter(
              text: TextSpan(text: w, style: style),
              textDirection: dir,
              textScaler: scaler,
            )..layout();
            if (tp.width > longest) longest = tp.width;
            tp.dispose();
          }
          if (longest > maxW) {
            fontSize = fontSize * (maxW / longest) * 0.98;
          }
        }
        return Text(
          text,
          textAlign: textAlign,
          style: style.copyWith(fontSize: fontSize),
        );
      },
    );
  }
}

class _SheetShell extends StatelessWidget {
  final String languageCode;
  final Color themeColor;
  final IconData icon;
  final String title;
  final Widget child;

  const _SheetShell({
    required this.languageCode,
    required this.themeColor,
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final bool isRtl = languageCode == 'ar';
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.88,
        decoration: BoxDecoration(
          color: ModernTheme.background,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Icon(icon, color: themeColor, size: 26),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _WholeWordText(
                      title,
                      style: luxDisplay(26, rtl: isRtl, letterSpacing: -0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

Widget _gradButton({
  required Color color,
  required IconData icon,
  required String label,
  required VoidCallback? onTap,
}) {
  return LuxPress(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: luxGradient(color),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 19),
          const SizedBox(width: 8),
          Flexible(
            child: _WholeWordText(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// ============================================================================
//  NOUVEAUTÉ 1 : CAPSULE TEMPORELLE
//  On écrit un message à son futur soi, scellé jusqu'à l'ouverture de la
//  saison idéale du lieu. Il ne s'ouvre qu'au bon moment.
// ============================================================================
class _CapsuleSheet extends StatefulWidget {
  final List<Map<String, dynamic>> favorites;
  final String languageCode;
  final Color themeColor;
  final Widget Function(String path, double size) imageBuilder;

  const _CapsuleSheet({
    required this.favorites,
    required this.languageCode,
    required this.themeColor,
    required this.imageBuilder,
  });

  @override
  State<_CapsuleSheet> createState() => _CapsuleSheetState();
}

class _CapsuleSheetState extends State<_CapsuleSheet> {
  Map<String, Map<String, dynamic>> _caps = {};
  bool _loading = true;

  String _tr(String fr, String en, String ar) => _trL(widget.languageCode, fr, en, ar);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString('user_capsules');
    final Map<String, Map<String, dynamic>> caps = {};
    if (raw != null) {
      try {
        final dynamic d = jsonDecode(raw);
        if (d is Map) {
          d.forEach((k, v) {
            if (v is Map) caps[k.toString()] = Map<String, dynamic>.from(v);
          });
        }
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _caps = caps;
      _loading = false;
    });
  }

  Future<void> _save() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_capsules', jsonEncode(_caps));
  }

  // Début de la prochaine saison idéale du lieu (premier mois d'une série).
  DateTime _seasonStart(String key) {
    final List<int> best = _FavorisPageState._bestMonths[key] ?? const <int>[];
    final DateTime now = DateTime.now();
    if (best.isNotEmpty) {
      for (int i = 1; i <= 24; i++) {
        final DateTime d = DateTime(now.year, now.month + i, 1);
        final DateTime prev = DateTime(d.year, d.month - 1, 1);
        if (best.contains(d.month) && !best.contains(prev.month)) return d;
      }
    }
    return DateTime(now.year, now.month + 3, 1);
  }

  Future<void> _compose(Map<String, dynamic> item) async {
    final String key = item['key'] as String;
    final DateTime season = _seasonStart(key);
    final Map<String, String>? result = await showDialog<Map<String, String>>(
      context: context,
      builder: (ctx) => _CapsuleComposer(
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        placeTitle: _itemTitle(item, widget.languageCode),
        seasonDate: season,
      ),
    );
    if (result == null || !mounted) return;
    final DateTime now = DateTime.now();
    late final DateTime openAt;
    switch (result['mode']) {
      case '3m':
        openAt = DateTime(now.year, now.month + 3, now.day);
        break;
      case '1y':
        openAt = DateTime(now.year + 1, now.month, now.day);
        break;
      default:
        openAt = season;
    }
    HapticFeedback.heavyImpact();
    setState(() {
      _caps[key] = <String, dynamic>{
        'text': result['text'] ?? '',
        'created': now.toIso8601String(),
        'open': openAt.toIso8601String(),
        'opened': false,
      };
    });
    await _save();
  }

  Future<void> _read(Map<String, dynamic> item) async {
    final String key = item['key'] as String;
    final Map<String, dynamic>? cap = _caps[key];
    if (cap == null) return;
    final bool firstTime = cap['opened'] != true;
    if (firstTime) {
      HapticFeedback.heavyImpact();
      setState(() => cap['opened'] = true);
      await _save();
    }
    if (!mounted) return;
    final bool? erase = await showDialog<bool>(
      context: context,
      builder: (ctx) => _CapsuleReader(
        languageCode: widget.languageCode,
        themeColor: widget.themeColor,
        placeTitle: _itemTitle(item, widget.languageCode),
        text: cap['text']?.toString() ?? '',
        created: DateTime.tryParse(cap['created']?.toString() ?? '') ?? DateTime.now(),
      ),
    );
    if (erase == true && mounted) {
      setState(() => _caps.remove(key));
      await _save();
    }
  }

  Future<void> _confirmDelete(String key) async {
    final bool? yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: widget.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          backgroundColor: ModernTheme.surfaceCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          content: Text(
            _tr(
              'Détruire cette capsule scellée ? Son message sera perdu.',
              'Destroy this sealed capsule? Its message will be lost.',
              'هل تريد إتلاف هذه الكبسولة المختومة؟ ستفقد رسالتها.',
            ),
            style: const TextStyle(color: ModernTheme.textLight, fontSize: 15, height: 1.4),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(
                _tr('Garder', 'Keep', 'احتفظ'),
                style: const TextStyle(color: ModernTheme.textMuted),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(
                _tr('Détruire', 'Destroy', 'إتلاف'),
                style: const TextStyle(color: Color(0xFFE8484D), fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
    if (yes == true && mounted) {
      setState(() => _caps.remove(key));
      await _save();
    }
  }

  Widget _card(Map<String, dynamic> item) {
    final String key = item['key'] as String;
    final Map<String, dynamic>? cap = _caps[key];
    final DateTime now = DateTime.now();
    DateTime? openAt;
    bool opened = false;
    if (cap != null) {
      openAt = DateTime.tryParse(cap['open']?.toString() ?? '');
      opened = cap['opened'] == true;
    }
    final bool sealed = cap != null && openAt != null && now.isBefore(openAt);
    final bool ready = cap != null && !sealed && !opened;

    Color accent = ModernTheme.textMuted;
    IconData icon = Icons.lock_open_rounded;
    String status = _tr('Aucune capsule pour ce lieu.', 'No capsule for this place.', 'لا توجد كبسولة لهذا المكان.');
    if (sealed) {
      accent = const Color(0xFFFBBF24);
      icon = Icons.lock_rounded;
      final DateTime open = openAt!;
      final int days = open.difference(now).inDays + 1;
      status = _tr(
        'Scellée jusqu’au ${_fmtDate(open)} · encore $days jours',
        'Sealed until ${_fmtDate(open)} · $days days left',
        'مختومة حتى ${_fmtDate(open)} · متبقي $days يوماً',
      );
    } else if (ready) {
      accent = const Color(0xFF34D399);
      icon = Icons.mark_email_unread_rounded;
      status = _tr('Elle est prête à s’ouvrir !', 'It is ready to open!', 'إنها جاهزة للفتح!');
    } else if (opened) {
      accent = widget.themeColor;
      icon = Icons.mark_email_read_rounded;
      status = _tr('Déjà ouverte. Vous pouvez la relire.', 'Already opened. You can read it again.', 'تم فتحها. يمكنك قراءتها مجدداً.');
    }

    final bool isRtl = widget.languageCode == 'ar';
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: Colors.white.withOpacity(0.06),
          border: Border.all(
            color: ready ? accent : Colors.white.withOpacity(0.1),
            width: ready ? 1.6 : 1,
          ),
          boxShadow: ready
              ? [BoxShadow(color: accent.withOpacity(0.35), blurRadius: 18)]
              : const [],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: widget.imageBuilder(item['image'].toString(), 66),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _WholeWordText(
                    _itemTitle(item, widget.languageCode),
                    style: luxDisplay(16, rtl: isRtl, height: 1.15, letterSpacing: -0.2),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icon, size: 15, color: accent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          status,
                          style: TextStyle(
                            color: accent,
                            fontSize: 12.5,
                            height: 1.35,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (cap == null)
                        _smallAction(
                          Icons.edit_note_rounded,
                          _tr('Sceller un message', 'Seal a message', 'اختم رسالة'),
                          widget.themeColor,
                              () => _compose(item),
                        ),
                      if (ready)
                        _smallAction(
                          Icons.lock_open_rounded,
                          _tr('Ouvrir', 'Open', 'افتح'),
                          accent,
                              () => _read(item),
                        ),
                      if (opened)
                        _smallAction(
                          Icons.menu_book_rounded,
                          _tr('Relire', 'Read again', 'اقرأ مجدداً'),
                          accent,
                              () => _read(item),
                        ),
                      if (sealed)
                        _smallAction(
                          Icons.delete_outline_rounded,
                          _tr('Détruire', 'Destroy', 'إتلاف'),
                          const Color(0xFFE8484D),
                              () => _confirmDelete(key),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _smallAction(IconData icon, String label, Color color, VoidCallback onTap) {
    return LuxPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: color.withOpacity(0.16),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Flexible(
              child: _WholeWordText(
                label,
                style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int sealedCount = widget.favorites.where((i) {
      final Map<String, dynamic>? c = _caps[i['key']];
      final DateTime? o = DateTime.tryParse(c?['open']?.toString() ?? '');
      return c != null && o != null && DateTime.now().isBefore(o);
    }).length;
    final int readyCount = widget.favorites.where((i) {
      final Map<String, dynamic>? c = _caps[i['key']];
      final DateTime? o = DateTime.tryParse(c?['open']?.toString() ?? '');
      return c != null && o != null && !DateTime.now().isBefore(o) && c['opened'] != true;
    }).length;

    return _SheetShell(
      languageCode: widget.languageCode,
      themeColor: widget.themeColor,
      icon: Icons.hourglass_top_rounded,
      title: _tr('Capsule temporelle', 'Time capsule', 'كبسولة الزمن'),
      child: _loading
          ? Center(child: CircularProgressIndicator(color: widget.themeColor))
          : ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          24,
          4,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        children: [
          Text(
            _tr(
              'Écrivez à votre futur vous. Le message reste scellé jusqu’à l’ouverture de la meilleure saison du lieu, puis il s’ouvre.',
              'Write to your future self. The message stays sealed until the best season of the place begins, then it opens.',
              'اكتب لنفسك في المستقبل. تبقى الرسالة مختومة حتى يبدأ أفضل موسم للمكان، ثم تُفتح.',
            ),
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _pillStatic(
                Icons.lock_rounded,
                '$sealedCount ${_tr('scellées', 'sealed', 'مختومة')}',
                const Color(0xFFFBBF24),
              ),
              _pillStatic(
                Icons.mark_email_unread_rounded,
                '$readyCount ${_tr('prêtes', 'ready', 'جاهزة')}',
                const Color(0xFF34D399),
              ),
            ],
          ),
          const SizedBox(height: 18),
          for (final Map<String, dynamic> item in widget.favorites) _card(item),
        ],
      ),
    );
  }
}

Widget _pillStatic(IconData icon, String text, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: color.withOpacity(0.16),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 5),
        Flexible(
          child: _WholeWordText(
            text,
            style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    ),
  );
}

class _CapsuleComposer extends StatefulWidget {
  final String languageCode;
  final Color themeColor;
  final String placeTitle;
  final DateTime seasonDate;

  const _CapsuleComposer({
    required this.languageCode,
    required this.themeColor,
    required this.placeTitle,
    required this.seasonDate,
  });

  @override
  State<_CapsuleComposer> createState() => _CapsuleComposerState();
}

class _CapsuleComposerState extends State<_CapsuleComposer> {
  final TextEditingController _ctl = TextEditingController();
  String _mode = 'season';

  String _tr(String fr, String en, String ar) => _trL(widget.languageCode, fr, en, ar);

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  Widget _option(String mode, String label) {
    final bool active = _mode == mode;
    return LuxPress(
      onTap: () => setState(() => _mode = mode),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: active ? widget.themeColor.withOpacity(0.22) : Colors.white.withOpacity(0.06),
          border: Border.all(
            color: active ? widget.themeColor : Colors.white.withOpacity(0.12),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              active ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
              size: 17,
              color: active ? widget.themeColor : ModernTheme.textMuted,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: _WholeWordText(
                label,
                style: TextStyle(
                  color: active ? ModernTheme.textLight : ModernTheme.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = widget.languageCode == 'ar';
    final bool canSeal = _ctl.text.trim().isNotEmpty;
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        backgroundColor: ModernTheme.surfaceCard,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WholeWordText(
                widget.placeTitle,
                style: luxDisplay(22, rtl: isRtl, height: 1.15, letterSpacing: -0.4),
              ),
              const SizedBox(height: 6),
              Text(
                _tr(
                  'Que voulez-vous dire à votre futur vous ?',
                  'What do you want to tell your future self?',
                  'ماذا تريد أن تقول لنفسك في المستقبل؟',
                ),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.4),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _ctl,
                minLines: 4,
                maxLines: 8,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 15, height: 1.4),
                decoration: InputDecoration(
                  hintText: _tr(
                    'Quand tu liras ceci, j’espère que…',
                    'When you read this, I hope that…',
                    'عندما تقرأ هذا، آمل أن…',
                  ),
                  hintStyle: const TextStyle(color: ModernTheme.textMuted),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.06),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _tr('S’ouvrira…', 'Opens…', 'ستُفتح…'),
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _option(
                    'season',
                    _tr(
                      'À l’ouverture de la saison · ${_fmtDate(widget.seasonDate)}',
                      'When the season opens · ${_fmtDate(widget.seasonDate)}',
                      'عند بدء الموسم · ${_fmtDate(widget.seasonDate)}',
                    ),
                  ),
                  _option('3m', _tr('Dans 3 mois', 'In 3 months', 'بعد 3 أشهر')),
                  _option('1y', _tr('Dans 1 an', 'In 1 year', 'بعد سنة')),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      _tr('Annuler', 'Cancel', 'إلغاء'),
                      style: const TextStyle(color: ModernTheme.textMuted),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Opacity(
                    opacity: canSeal ? 1.0 : 0.4,
                    child: _gradButton(
                      color: widget.themeColor,
                      icon: Icons.lock_rounded,
                      label: _tr('Sceller', 'Seal', 'اختم'),
                      onTap: canSeal
                          ? () => Navigator.pop(context, <String, String>{
                        'text': _ctl.text.trim(),
                        'mode': _mode,
                      })
                          : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CapsuleReader extends StatelessWidget {
  final String languageCode;
  final Color themeColor;
  final String placeTitle;
  final String text;
  final DateTime created;

  const _CapsuleReader({
    required this.languageCode,
    required this.themeColor,
    required this.placeTitle,
    required this.text,
    required this.created,
  });

  @override
  Widget build(BuildContext context) {
    final bool isRtl = languageCode == 'ar';
    String tr(String fr, String en, String ar) => _trL(languageCode, fr, en, ar);
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        backgroundColor: ModernTheme.surfaceCard,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.85, end: 1.0),
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutBack,
          builder: (context, t, child) => Opacity(
            opacity: t.clamp(0.0, 1.0).toDouble(),
            child: Transform.scale(scale: t, child: child),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.mark_email_read_rounded, color: themeColor, size: 26),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _WholeWordText(
                        placeTitle,
                        style: luxDisplay(21, rtl: isRtl, height: 1.15, letterSpacing: -0.3),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  tr(
                    'Écrit le ${_fmtDate(created)}, par votre ancien vous.',
                    'Written on ${_fmtDate(created)}, by your past self.',
                    'كُتبت في ${_fmtDate(created)} بقلم نفسك السابقة.',
                  ),
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white.withOpacity(0.06),
                    border: Border.all(color: themeColor.withOpacity(0.4)),
                  ),
                  child: Text(
                    text,
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(
                        tr('Effacer', 'Erase', 'مسح'),
                        style: const TextStyle(color: Color(0xFFE8484D)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _gradButton(
                      color: themeColor,
                      icon: Icons.check_rounded,
                      label: tr('Garder', 'Keep', 'احتفظ'),
                      onTap: () => Navigator.pop(context, false),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  NOUVEAUTÉ 2 : DUEL DES FAVORIS
//  Deux lieux s'affrontent, vous choisissez : un classement Elo personnel
//  se construit tout seul (comme aux échecs).
// ============================================================================
class _DuelSheet extends StatefulWidget {
  final List<Map<String, dynamic>> favorites;
  final String languageCode;
  final Color themeColor;
  final Widget Function(String path, double size) imageBuilder;

  const _DuelSheet({
    required this.favorites,
    required this.languageCode,
    required this.themeColor,
    required this.imageBuilder,
  });

  @override
  State<_DuelSheet> createState() => _DuelSheetState();
}

class _DuelSheetState extends State<_DuelSheet> {
  final Random _rng = Random();
  Map<String, double> _elo = {};
  int _duels = 0;
  bool _loading = true;
  bool _showRank = false;
  String? _a;
  String? _b;
  String? _picked;

  late final Map<String, Map<String, dynamic>> _byKey = {
    for (final Map<String, dynamic> i in widget.favorites) i['key'] as String: i,
  };

  String _tr(String fr, String en, String ar) => _trL(widget.languageCode, fr, en, ar);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString('user_elo');
    final Map<String, double> elo = {};
    int duels = 0;
    if (raw != null) {
      try {
        final dynamic d = jsonDecode(raw);
        if (d is Map) {
          final dynamic e = d['elo'];
          if (e is Map) {
            e.forEach((k, v) {
              final double? x = double.tryParse(v.toString());
              if (x != null) elo[k.toString()] = x;
            });
          }
          duels = int.tryParse(d['duels'].toString()) ?? 0;
        }
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _elo = elo;
      _duels = duels;
      _loading = false;
    });
    _nextPair();
  }

  Future<void> _save() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_elo', jsonEncode(<String, dynamic>{'elo': _elo, 'duels': _duels}));
  }

  double _eloOf(String k) => _elo[k] ?? 1000.0;

  void _nextPair() {
    final List<String> keys = _byKey.keys.toList();
    if (keys.length < 2) return;
    final String? pa = _a;
    final String? pb = _b;
    final String a = keys[_rng.nextInt(keys.length)];
    String b = a;
    double bestGap = double.infinity;
    for (int t = 0; t < 6; t++) {
      final String c = keys[_rng.nextInt(keys.length)];
      if (c == a) continue;
      final bool same = (a == pa && c == pb) || (a == pb && c == pa);
      if (same && keys.length > 2) continue;
      final double gap = (_eloOf(a) - _eloOf(c)).abs();
      if (gap < bestGap) {
        bestGap = gap;
        b = c;
      }
    }
    if (b == a) b = keys.firstWhere((k) => k != a);
    if (!mounted) return;
    setState(() {
      _a = a;
      _b = b;
      _picked = null;
    });
  }

  Future<void> _vote(String winner, String loser) async {
    if (_picked != null) return;
    HapticFeedback.mediumImpact();
    final double rw = _eloOf(winner);
    final double rl = _eloOf(loser);
    final double expected = 1.0 / (1.0 + pow(10, (rl - rw) / 400.0));
    const double k = 32.0;
    setState(() {
      _picked = winner;
      _elo[winner] = rw + k * (1.0 - expected);
      _elo[loser] = rl - k * (1.0 - expected);
      _duels++;
    });
    await _save();
    await Future<void>.delayed(const Duration(milliseconds: 420));
    if (!mounted) return;
    _nextPair();
  }

  Future<void> _reset() async {
    HapticFeedback.selectionClick();
    setState(() {
      _elo = {};
      _duels = 0;
    });
    await _save();
    _nextPair();
  }

  Widget _toggle(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: LuxPress(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: active ? widget.themeColor.withOpacity(0.24) : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: active ? widget.themeColor : Colors.white.withOpacity(0.12),
              width: 1.2,
            ),
          ),
          child: Center(
            child: _WholeWordText(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: active ? ModernTheme.textLight : ModernTheme.textMuted,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _duelCard(String key, String otherKey) {
    final Map<String, dynamic> item = _byKey[key]!;
    final bool chosen = _picked == key;
    final bool lost = _picked != null && !chosen;
    final bool isRtl = widget.languageCode == 'ar';
    return Expanded(
      child: AnimatedScale(
        scale: chosen ? 1.04 : (lost ? 0.94 : 1.0),
        duration: const Duration(milliseconds: 220),
        child: AnimatedOpacity(
          opacity: lost ? 0.45 : 1.0,
          duration: const Duration(milliseconds: 220),
          child: LuxPress(
            onTap: _picked == null ? () => _vote(key, otherKey) : null,
            child: LayoutBuilder(
              builder: (context, c) {
                final double w = c.maxWidth - 20;
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: Colors.white.withOpacity(0.06),
                    border: Border.all(
                      color: chosen ? widget.themeColor : Colors.white.withOpacity(0.12),
                      width: chosen ? 2.4 : 1,
                    ),
                    boxShadow: chosen
                        ? [BoxShadow(color: widget.themeColor.withOpacity(0.5), blurRadius: 24)]
                        : const [],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: widget.imageBuilder(item['image'].toString(), w),
                      ),
                      const SizedBox(height: 10),
                      _WholeWordText(
                        _itemTitle(item, widget.languageCode),
                        textAlign: TextAlign.center,
                        style: luxDisplay(15, rtl: isRtl, height: 1.15, letterSpacing: -0.2),
                      ),
                      const SizedBox(height: 4),
                      _WholeWordText(
                        _itemSubtitle(item, widget.languageCode),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: ModernTheme.textMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDuel() {
    final String? a = _a;
    final String? b = _b;
    if (a == null || b == null) {
      return Center(child: CircularProgressIndicator(color: widget.themeColor));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _tr('Quel lieu préférez-vous ?', 'Which place do you prefer?', 'أي مكان تفضّل؟'),
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _duelCard(a, b),
            Padding(
              padding: const EdgeInsets.only(top: 60, left: 6, right: 6),
              child: Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: luxGradient(widget.themeColor),
                ),
                child: const Text(
                  'VS',
                  style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900),
                ),
              ),
            ),
            _duelCard(b, a),
          ],
        ),
        const SizedBox(height: 18),
        Center(
          child: Text(
            _tr('$_duels duels joués', '$_duels duels played', '$_duels مواجهة'),
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: LuxPress(
            onTap: _picked == null ? _nextPair : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white.withOpacity(0.16)),
                color: Colors.white.withOpacity(0.06),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.skip_next_rounded, size: 18, color: ModernTheme.textLight),
                  const SizedBox(width: 6),
                  Text(
                    _tr('Autre duel', 'Another duel', 'مواجهة أخرى'),
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRank() {
    final bool isRtl = widget.languageCode == 'ar';
    final List<String> keys = _byKey.keys.toList()
      ..sort((x, y) => _eloOf(y).compareTo(_eloOf(x)));
    final double maxE = keys.map(_eloOf).reduce(max);
    final double minE = keys.map(_eloOf).reduce(min);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _duels == 0
              ? _tr(
            'Jouez quelques duels pour faire apparaître votre classement.',
            'Play a few duels to reveal your ranking.',
            'العب بعض المواجهات ليظهر ترتيبك.',
          )
              : _tr('Votre classement personnel', 'Your personal ranking', 'ترتيبك الشخصي'),
          style: const TextStyle(
            color: ModernTheme.textLight,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        for (int i = 0; i < keys.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.white.withOpacity(i == 0 && _duels > 0 ? 0.1 : 0.05),
                border: Border.all(
                  color: i == 0 && _duels > 0
                      ? const Color(0xFFFBBF24)
                      : Colors.white.withOpacity(0.1),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 30,
                    child: i == 0 && _duels > 0
                        ? const Icon(Icons.emoji_events_rounded, color: Color(0xFFFBBF24), size: 24)
                        : Text(
                      '${i + 1}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ModernTheme.textMuted,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: widget.imageBuilder(_byKey[keys[i]]!['image'].toString(), 48),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _WholeWordText(
                          _itemTitle(_byKey[keys[i]]!, widget.languageCode),
                          style: luxDisplay(14.5, rtl: isRtl, height: 1.15, letterSpacing: -0.1),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            minHeight: 6,
                            value: (_duels == 0 || maxE - minE < 1e-6)
                                ? 0.1
                                : (0.1 + 0.9 * (_eloOf(keys[i]) - minE) / (maxE - minE)),
                            backgroundColor: Colors.white.withOpacity(0.08),
                            valueColor: AlwaysStoppedAnimation<Color>(widget.themeColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${_eloOf(keys[i]).round()}',
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 6),
        Center(
          child: LuxPress(
            onTap: _reset,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white.withOpacity(0.16)),
                color: Colors.white.withOpacity(0.06),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.restart_alt_rounded, size: 18, color: ModernTheme.textLight),
                  const SizedBox(width: 6),
                  Text(
                    _tr('Réinitialiser le classement', 'Reset the ranking', 'إعادة ضبط الترتيب'),
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return _SheetShell(
      languageCode: widget.languageCode,
      themeColor: widget.themeColor,
      icon: Icons.sports_kabaddi_rounded,
      title: _tr('Duel des favoris', 'Favorites duel', 'مواجهة المفضلة'),
      child: _loading
          ? Center(child: CircularProgressIndicator(color: widget.themeColor))
          : SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          24,
          4,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _toggle(_tr('Duel', 'Duel', 'مواجهة'), !_showRank, () => setState(() => _showRank = false)),
                const SizedBox(width: 10),
                _toggle(_tr('Classement', 'Ranking', 'الترتيب'), _showRank, () => setState(() => _showRank = true)),
              ],
            ),
            const SizedBox(height: 18),
            if (_showRank) _buildRank() else _buildDuel(),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  NOUVEAUTÉ 3 : CONSTELLATION DE FRANCE
//  Chaque favori devient une étoile placée à sa vraie position. Les lieux
//  déjà visités brillent, et votre road-trip les relie comme une constellation.
// ============================================================================
const double _cMinLat = 41.0;
const double _cMaxLat = 51.5;
const double _cMinLng = -5.8;
const double _cMaxLng = 10.0;

// Contour très simplifié de la France (latitude, longitude).
const List<List<double>> _franceOutline = [
  [51.05, 2.45], [50.75, 3.15], [50.35, 4.20], [49.95, 4.85], [49.55, 5.85],
  [49.20, 6.40], [49.05, 8.15], [48.60, 7.80], [47.60, 7.55], [47.40, 7.00],
  [46.30, 6.10], [45.90, 6.85], [45.10, 7.10], [44.15, 7.60], [43.78, 7.52],
  [43.30, 6.60], [43.10, 5.90], [43.30, 5.30], [43.45, 4.50], [43.40, 3.40],
  [42.75, 3.05], [42.45, 2.50], [42.80, 1.40], [42.80, 0.20], [43.30, -1.40],
  [43.55, -1.50], [44.65, -1.25], [45.60, -1.10], [46.20, -1.30], [47.20, -2.20],
  [47.60, -3.10], [47.85, -4.30], [48.45, -4.80], [48.75, -3.50], [48.65, -2.00],
  [48.80, -1.50], [49.65, -1.65], [49.40, -0.20], [49.75, 0.20], [50.20, 1.60],
  [50.95, 1.85],
];

const List<List<double>> _corsicaOutline = [
  [43.00, 9.40], [42.60, 9.50], [41.95, 9.40], [41.40, 9.15],
  [41.45, 8.70], [42.00, 8.60], [42.55, 8.60], [42.95, 9.10],
];

Offset _cProj(double lat, double lng, Size s) {
  final double x = (lng - _cMinLng) / (_cMaxLng - _cMinLng) * s.width;
  final double y = (_cMaxLat - lat) / (_cMaxLat - _cMinLat) * s.height;
  return Offset(x, y);
}

class _Star {
  final String key;
  final double lat;
  final double lng;
  final bool visited;

  const _Star(this.key, this.lat, this.lng, this.visited);
}

class _ConstellationSheet extends StatefulWidget {
  final List<Map<String, dynamic>> favorites;
  final List<String> route;
  final Map<String, String> visited;
  final String languageCode;
  final Color themeColor;

  const _ConstellationSheet({
    required this.favorites,
    required this.route,
    required this.visited,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<_ConstellationSheet> createState() => _ConstellationSheetState();
}

class _ConstellationSheetState extends State<_ConstellationSheet>
    with TickerProviderStateMixin {
  late final AnimationController _draw;
  late final AnimationController _pulse;
  late final List<_Star> _stars;
  late final Map<String, Map<String, dynamic>> _byKey;
  String? _selected;

  String _tr(String fr, String en, String ar) => _trL(widget.languageCode, fr, en, ar);

  @override
  void initState() {
    super.initState();
    _byKey = {
      for (final Map<String, dynamic> i in widget.favorites) i['key'] as String: i,
    };
    _stars = [
      for (final Map<String, dynamic> i in widget.favorites)
        if (_FavorisPageState._coords.containsKey(i['key']))
          _Star(
            i['key'] as String,
            _FavorisPageState._coords[i['key']]![0],
            _FavorisPageState._coords[i['key']]![1],
            widget.visited.containsKey(i['key']),
          ),
    ];
    _draw = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))
      ..forward();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _draw.dispose();
    _pulse.dispose();
    super.dispose();
  }

  void _onTap(Offset p, Size size) {
    String? best;
    double bestD = 30.0;
    for (final _Star s in _stars) {
      final double d = (_cProj(s.lat, s.lng, size) - p).distance;
      if (d < bestD) {
        bestD = d;
        best = s.key;
      }
    }
    if (best != null) HapticFeedback.selectionClick();
    setState(() => _selected = best);
  }

  Widget _selectedCard() {
    final bool isRtl = widget.languageCode == 'ar';
    final String? key = _selected;
    if (key == null) {
      return Text(
        _tr(
          'Touchez une étoile pour voir le lieu.',
          'Tap a star to see the place.',
          'المس نجمة لرؤية المكان.',
        ),
        textAlign: TextAlign.center,
        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.4),
      );
    }
    final Map<String, dynamic> item = _byKey[key]!;
    final String? iso = widget.visited[key];
    final DateTime? d = iso == null ? null : DateTime.tryParse(iso);
    return LuxGlass(
      radius: 24,
      padding: const EdgeInsets.all(14),
      borderOpacity: 0.14,
      child: Row(
        children: [
          Icon(
            iso != null ? Icons.star_rounded : Icons.star_border_rounded,
            color: iso != null ? const Color(0xFFFBBF24) : ModernTheme.textMuted,
            size: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _WholeWordText(
                  _itemTitle(item, widget.languageCode),
                  style: luxDisplay(17, rtl: isRtl, height: 1.15, letterSpacing: -0.2),
                ),
                const SizedBox(height: 4),
                _WholeWordText(
                  _itemSubtitle(item, widget.languageCode),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  iso != null
                      ? _tr(
                    'Étoile allumée · visité le ${_fmtDate(d ?? DateTime.now())}',
                    'Star lit · visited on ${_fmtDate(d ?? DateTime.now())}',
                    'نجمة مضيئة · زرته في ${_fmtDate(d ?? DateTime.now())}',
                  )
                      : _tr(
                    'Étoile éteinte · pas encore visité',
                    'Star unlit · not visited yet',
                    'نجمة مطفأة · لم تزره بعد',
                  ),
                  style: TextStyle(
                    color: iso != null ? const Color(0xFFFBBF24) : ModernTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int lit = _stars.where((s) => s.visited).length;
    return _SheetShell(
      languageCode: widget.languageCode,
      themeColor: widget.themeColor,
      icon: Icons.auto_awesome_rounded,
      title: _tr('Constellation de France', 'France constellation', 'كوكبة فرنسا'),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          24,
          4,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _tr(
                'Vos favoris deviennent des étoiles. Celles que vous avez visitées brillent, et votre road-trip les relie.',
                'Your favorites become stars. The ones you visited shine, and your road trip links them together.',
                'تتحول مفضلتك إلى نجوم. التي زرتها تلمع، ويربط مسار رحلتك بينها.',
              ),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _pillStatic(
                  Icons.star_rounded,
                  '$lit ${_tr('allumées', 'lit', 'مضيئة')}',
                  const Color(0xFFFBBF24),
                ),
                _pillStatic(
                  Icons.star_border_rounded,
                  '${_stars.length - lit} ${_tr('à allumer', 'to light up', 'لتضيء')}',
                  ModernTheme.textMuted,
                ),
              ],
            ),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1.04,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.0, -0.2),
                      radius: 1.0,
                      colors: [
                        widget.themeColor.withOpacity(0.18),
                        const Color(0xFF070A18),
                      ],
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final Size size = Size(c.maxWidth, c.maxHeight);
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTapDown: (d) => _onTap(d.localPosition, size),
                        child: AnimatedBuilder(
                          animation: Listenable.merge(<Listenable>[_draw, _pulse]),
                          builder: (context, _) => CustomPaint(
                            size: size,
                            painter: _ConstellationPainter(
                              progress: _draw.value,
                              pulse: _pulse.value,
                              stars: _stars,
                              route: widget.route,
                              color: widget.themeColor,
                              selected: _selected,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _selectedCard(),
            const SizedBox(height: 16),
            Center(
              child: _gradButton(
                color: widget.themeColor,
                icon: Icons.replay_rounded,
                label: _tr('Rejouer le tracé', 'Replay the drawing', 'أعد الرسم'),
                onTap: () {
                  HapticFeedback.selectionClick();
                  _draw.forward(from: 0.0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConstellationPainter extends CustomPainter {
  final double progress;
  final double pulse;
  final List<_Star> stars;
  final List<String> route;
  final Color color;
  final String? selected;

  const _ConstellationPainter({
    required this.progress,
    required this.pulse,
    required this.stars,
    required this.route,
    required this.color,
    required this.selected,
  });

  Path _starPath(Offset c, double outer, double inner) {
    final Path p = Path();
    for (int i = 0; i < 10; i++) {
      final double r = i.isEven ? outer : inner;
      final double a = -pi / 2 + i * pi / 5;
      final Offset o = Offset(c.dx + r * cos(a), c.dy + r * sin(a));
      if (i == 0) {
        p.moveTo(o.dx, o.dy);
      } else {
        p.lineTo(o.dx, o.dy);
      }
    }
    p.close();
    return p;
  }

  void _outline(Canvas canvas, Size size, List<List<double>> pts) {
    final Path path = Path();
    for (int i = 0; i < pts.length; i++) {
      final Offset o = _cProj(pts[i][0], pts[i][1], size);
      if (i == 0) {
        path.moveTo(o.dx, o.dy);
      } else {
        path.lineTo(o.dx, o.dy);
      }
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withOpacity(0.04)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withOpacity(0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Fond étoilé (positions fixes : même graine à chaque dessin).
    final Random rng = Random(7);
    final Paint dot = Paint();
    for (int i = 0; i < 70; i++) {
      final double x = rng.nextDouble() * size.width;
      final double y = rng.nextDouble() * size.height;
      final double r = 0.5 + rng.nextDouble() * 1.1;
      dot.color = Colors.white.withOpacity(0.08 + rng.nextDouble() * 0.22);
      canvas.drawCircle(Offset(x, y), r, dot);
    }

    _outline(canvas, size, _franceOutline);
    _outline(canvas, size, _corsicaOutline);

    // Tracé du road-trip, dessiné progressivement.
    final Map<String, _Star> byKey = {for (final _Star s in stars) s.key: s};
    final int segs = route.length - 1;
    if (segs > 0) {
      final Paint glow = Paint()
        ..color = color.withOpacity(0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      final Paint line = Paint()
        ..color = color.withOpacity(0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round;
      for (int i = 0; i < segs; i++) {
        final _Star? a = byKey[route[i]];
        final _Star? b = byKey[route[i + 1]];
        if (a == null || b == null) continue;
        final double t = (progress * segs - i).clamp(0.0, 1.0).toDouble();
        if (t <= 0) continue;
        final Offset pa = _cProj(a.lat, a.lng, size);
        final Offset pb = _cProj(b.lat, b.lng, size);
        final Offset end = Offset.lerp(pa, pb, t)!;
        canvas.drawLine(pa, end, glow);
        canvas.drawLine(pa, end, line);
      }
    }

    // Étoiles.
    final double appear = (progress * 3.0).clamp(0.0, 1.0).toDouble();
    for (final _Star s in stars) {
      final Offset o = _cProj(s.lat, s.lng, size);
      if (s.visited) {
        canvas.drawCircle(
          o,
          12 + 5 * pulse,
          Paint()
            ..color = color.withOpacity(0.28 * appear)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
        );
        canvas.drawPath(
          _starPath(o, 8.5 * appear, 3.6 * appear),
          Paint()..color = Colors.white.withOpacity(appear),
        );
      } else {
        canvas.drawCircle(
          o,
          4.2 * appear,
          Paint()
            ..color = Colors.white.withOpacity(0.5 * appear)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4,
        );
        canvas.drawCircle(
          o,
          1.6 * appear,
          Paint()..color = Colors.white.withOpacity(0.5 * appear),
        );
      }
      if (s.key == selected) {
        canvas.drawCircle(
          o,
          17,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConstellationPainter old) => true;
}

// ============================================================================
//  NOUVEAUTÉ 4 : ADN DE VOYAGEUR
//  Un profil calculé à partir de vos favoris (les lieux visités comptent
//  davantage), un radar à 5 axes et des lieux faits pour vous.
// ============================================================================
IconData _moodIconL(String mood) {
  switch (mood) {
    case 'adventure':
      return Icons.terrain_rounded;
    case 'relax':
      return Icons.spa_rounded;
    case 'romance':
      return Icons.favorite_rounded;
    case 'photo':
      return Icons.photo_camera_rounded;
    default:
      return Icons.family_restroom_rounded;
  }
}

Color _moodColorL(String mood) {
  switch (mood) {
    case 'adventure':
      return const Color(0xFFFF7A45);
    case 'relax':
      return const Color(0xFF34D399);
    case 'romance':
      return const Color(0xFFFF5C93);
    case 'photo':
      return const Color(0xFF60A5FA);
    default:
      return const Color(0xFFFBBF24);
  }
}

String _moodLabelL(String lang, String mood) {
  switch (mood) {
    case 'adventure':
      return _trL(lang, 'Aventure', 'Adventure', 'مغامرة');
    case 'relax':
      return _trL(lang, 'Détente', 'Relax', 'استرخاء');
    case 'romance':
      return _trL(lang, 'Romance', 'Romance', 'رومانسية');
    case 'photo':
      return _trL(lang, 'Photo', 'Photo', 'تصوير');
    default:
      return _trL(lang, 'Famille', 'Family', 'عائلة');
  }
}

int _affinityL(String key, String mood) {
  final List<String> tags = _FavorisPageState._moodTags[key] ?? const <String>[];
  final int i = tags.indexOf(mood);
  return i < 0 ? 0 : 100 - i * 20;
}

String _dnaTitle(String lang, String m1, String m2) {
  const Map<String, List<String>> nounFr = {
    'adventure': ['Aventurier'],
    'relax': ['Contemplatif'],
    'romance': ['Rêveur'],
    'photo': ['Chasseur d’images'],
    'family': ['Bâtisseur de souvenirs'],
  };
  const Map<String, String> adjFr = {
    'adventure': 'intrépide',
    'relax': 'zen',
    'romance': 'romantique',
    'photo': 'esthète',
    'family': 'attentionné',
  };
  const Map<String, String> nounEn = {
    'adventure': 'Adventurer',
    'relax': 'Contemplative',
    'romance': 'Dreamer',
    'photo': 'Image hunter',
    'family': 'Memory builder',
  };
  const Map<String, String> adjEn = {
    'adventure': 'Bold',
    'relax': 'Zen',
    'romance': 'Romantic',
    'photo': 'Artistic',
    'family': 'Caring',
  };
  const Map<String, String> nounAr = {
    'adventure': 'مغامر',
    'relax': 'متأمل',
    'romance': 'حالم',
    'photo': 'صائد صور',
    'family': 'صانع ذكريات',
  };
  const Map<String, String> adjAr = {
    'adventure': 'جريء',
    'relax': 'هادئ',
    'romance': 'رومانسي',
    'photo': 'ذواق',
    'family': 'حنون',
  };
  if (lang == 'ar') return '${nounAr[m1]} ${adjAr[m2]}';
  if (lang == 'en') return '${adjEn[m2]} ${nounEn[m1]}';
  return '${nounFr[m1]![0]} ${adjFr[m2]}';
}

class _DnaSheet extends StatelessWidget {
  final List<Map<String, dynamic>> favorites;
  final List<Map<String, dynamic>> catalog;
  final Map<String, String> visited;
  final String languageCode;
  final Color themeColor;
  final Widget Function(String path, double size) imageBuilder;
  final void Function(String key) onGo;

  const _DnaSheet({
    required this.favorites,
    required this.catalog,
    required this.visited,
    required this.languageCode,
    required this.themeColor,
    required this.imageBuilder,
    required this.onGo,
  });

  String _tr(String fr, String en, String ar) => _trL(languageCode, fr, en, ar);

  double _norm(List<double> x) => sqrt(x.fold<double>(0.0, (a, b) => a + b * b));

  Widget _recCard(BuildContext context, Map<String, dynamic> item, int pct) {
    final bool isRtl = languageCode == 'ar';
    final String key = item['key'] as String;
    final List<String> tags =
    (_FavorisPageState._moodTags[key] ?? const <String>[]).take(2).toList();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: LuxPress(
        onTap: () {
          Navigator.pop(context);
          onGo(key);
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: Colors.white.withOpacity(0.06),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: imageBuilder(item['image'].toString(), 70),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _WholeWordText(
                      _itemTitle(item, languageCode),
                      style: luxDisplay(16, rtl: isRtl, height: 1.15, letterSpacing: -0.2),
                    ),
                    const SizedBox(height: 4),
                    _WholeWordText(
                      _itemSubtitle(item, languageCode),
                      style: const TextStyle(
                        color: ModernTheme.textMuted,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _pillStatic(
                          Icons.bolt_rounded,
                          '$pct% ${_tr('compatible', 'match', 'توافق')}',
                          themeColor,
                        ),
                        for (final String m in tags)
                          _pillStatic(_moodIconL(m), _moodLabelL(languageCode, m), _moodColorL(m)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                color: ModernTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = languageCode == 'ar';
    final List<String> moods = _FavorisPageState._moodOrder;

    // Vecteur de goûts : les lieux visités pèsent 1,5 fois plus.
    final List<double> v = [for (final String m in moods) 0.0];
    for (final Map<String, dynamic> item in favorites) {
      final String k = item['key'] as String;
      final double w = visited.containsKey(k) ? 1.5 : 1.0;
      for (int i = 0; i < moods.length; i++) {
        v[i] += w * _affinityL(k, moods[i]) / 100.0;
      }
    }
    final double maxV = v.reduce(max);
    final double sumV = v.fold<double>(0.0, (a, b) => a + b);
    final List<double> radar = [for (final double x in v) maxV <= 0 ? 0.0 : x / maxV];
    final List<int> order = List<int>.generate(moods.length, (i) => i)
      ..sort((a, b) => v[b].compareTo(v[a]));
    final String profile = _dnaTitle(languageCode, moods[order[0]], moods[order[1]]);

    // Lieux du catalogue (hors favoris) les plus proches de votre profil.
    final Set<String> favKeys = {for (final Map<String, dynamic> i in favorites) i['key'] as String};
    final double nv = _norm(v);
    final List<MapEntry<Map<String, dynamic>, int>> recs = [];
    for (final Map<String, dynamic> item in catalog) {
      final String k = item['key'] as String;
      if (favKeys.contains(k)) continue;
      final List<double> u = [for (final String m in moods) _affinityL(k, m) / 100.0];
      final double nu = _norm(u);
      if (nu <= 0 || nv <= 0) continue;
      double dot = 0.0;
      for (int i = 0; i < moods.length; i++) {
        dot += v[i] * u[i];
      }
      recs.add(MapEntry<Map<String, dynamic>, int>(item, (dot / (nv * nu) * 100).round()));
    }
    recs.sort((a, b) => b.value.compareTo(a.value));
    final List<MapEntry<Map<String, dynamic>, int>> top = recs.take(3).toList();

    return _SheetShell(
      languageCode: languageCode,
      themeColor: themeColor,
      icon: Icons.fingerprint_rounded,
      title: _tr('ADN de voyageur', 'Traveler DNA', 'بصمة المسافر'),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          24,
          4,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        children: [
          LuxGlass(
            radius: 28,
            padding: const EdgeInsets.all(18),
            borderOpacity: 0.16,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [themeColor.withOpacity(0.28), themeColor.withOpacity(0.06)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tr('Votre profil de voyageur', 'Your traveler profile', 'ملفك كمسافر'),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                _WholeWordText(
                  profile,
                  style: luxDisplay(28, rtl: isRtl, height: 1.1, letterSpacing: -0.6),
                ),
                const SizedBox(height: 8),
                Text(
                  _tr(
                    'Calculé à partir de ${favorites.length} favoris. Les lieux visités comptent davantage.',
                    'Computed from ${favorites.length} favorites. Visited places count more.',
                    'محسوب من ${favorites.length} مفضلة. الأماكن التي زرتها تُحسب أكثر.',
                  ),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 12.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 280,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, t, _) => CustomPaint(
                size: Size.infinite,
                painter: _RadarPainter(
                  values: radar,
                  t: t,
                  labels: [for (final String m in moods) _moodLabelL(languageCode, m)],
                  colors: [for (final String m in moods) _moodColorL(m)],
                  color: themeColor,
                  dir: Directionality.of(context),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          for (final int i in order)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(_moodIconL(moods[i]), size: 20, color: _moodColorL(moods[i])),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _moodLabelL(languageCode, moods[i]),
                                style: const TextStyle(
                                  color: ModernTheme.textLight,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              '${sumV <= 0 ? 0 : (v[i] / sumV * 100).round()}%',
                              style: const TextStyle(
                                color: ModernTheme.textLight,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            minHeight: 6,
                            value: radar[i].clamp(0.0, 1.0).toDouble(),
                            backgroundColor: Colors.white.withOpacity(0.08),
                            valueColor: AlwaysStoppedAnimation<Color>(_moodColorL(moods[i])),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          if (top.isNotEmpty) ...[
            Text(
              _tr('Faits pour vous', 'Made for you', 'مصنوعة لأجلك'),
              style: luxDisplay(21, rtl: isRtl, letterSpacing: -0.4),
            ),
            const SizedBox(height: 4),
            Text(
              _tr(
                'Des lieux pas encore dans vos favoris, proches de votre ADN.',
                'Places not yet in your favorites, close to your DNA.',
                'أماكن ليست بعد في مفضلتك وقريبة من بصمتك.',
              ),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 14),
            for (final MapEntry<Map<String, dynamic>, int> e in top) _recCard(context, e.key, e.value),
          ],
        ],
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final List<double> values;
  final double t;
  final List<String> labels;
  final List<Color> colors;
  final Color color;
  final TextDirection dir;

  const _RadarPainter({
    required this.values,
    required this.t,
    required this.labels,
    required this.colors,
    required this.color,
    required this.dir,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = min(size.width, size.height) / 2 - 40;
    final int n = values.length;

    Offset pt(int i, double r) {
      final double a = -pi / 2 + 2 * pi * i / n;
      return Offset(center.dx + r * cos(a), center.dy + r * sin(a));
    }

    final Paint grid = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (int ring = 1; ring <= 4; ring++) {
      final Path p = Path();
      for (int i = 0; i < n; i++) {
        final Offset o = pt(i, radius * ring / 4);
        if (i == 0) {
          p.moveTo(o.dx, o.dy);
        } else {
          p.lineTo(o.dx, o.dy);
        }
      }
      p.close();
      canvas.drawPath(p, grid);
    }
    for (int i = 0; i < n; i++) {
      canvas.drawLine(center, pt(i, radius), grid);
    }

    final Path data = Path();
    for (int i = 0; i < n; i++) {
      final Offset o = pt(i, radius * (0.08 + 0.92 * values[i]) * t);
      if (i == 0) {
        data.moveTo(o.dx, o.dy);
      } else {
        data.lineTo(o.dx, o.dy);
      }
    }
    data.close();
    canvas.drawPath(
      data,
      Paint()
        ..color = color.withOpacity(0.28)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      data,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round,
    );
    for (int i = 0; i < n; i++) {
      canvas.drawCircle(
        pt(i, radius * (0.08 + 0.92 * values[i]) * t),
        4.2,
        Paint()..color = colors[i],
      );
    }

    for (int i = 0; i < n; i++) {
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(color: colors[i], fontSize: 12.5, fontWeight: FontWeight.w800),
        ),
        textDirection: dir,
      )..layout();
      final Offset o = pt(i, radius + 24);
      tp.paint(canvas, Offset(o.dx - tp.width / 2, o.dy - tp.height / 2));
      tp.dispose();
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter old) => old.t != t || old.values != values;
}

// ============================================================================
//  NOUVEAUTÉ 5 : HEURE DORÉE
//  Lever / coucher du soleil, heure dorée et heure bleue calculés sur place
//  pour chaque favori, sans connexion (formule astronomique).
// ============================================================================
double _rad(double d) => d * pi / 180.0;
double _deg(double r) => r * 180.0 / pi;
double _mod(double a, double b) => ((a % b) + b) % b;

/// Heure locale (0 à 24) à laquelle le soleil atteint l'angle zénithal donné.
double? _sunEvent(DateTime date, double lat, double lng, double zenith, bool rising) {
  final int n = DateTime.utc(date.year, date.month, date.day)
      .difference(DateTime.utc(date.year, 1, 1))
      .inDays +
      1;
  final double lngHour = lng / 15.0;
  final double t = n + ((rising ? 6.0 : 18.0) - lngHour) / 24.0;
  final double m = 0.9856 * t - 3.289;
  final double l = _mod(
    m + 1.916 * sin(_rad(m)) + 0.020 * sin(_rad(2 * m)) + 282.634,
    360.0,
  );
  double ra = _mod(_deg(atan(0.91764 * tan(_rad(l)))), 360.0);
  final double lQuadrant = (l / 90.0).floor() * 90.0;
  final double raQuadrant = (ra / 90.0).floor() * 90.0;
  ra = (ra + (lQuadrant - raQuadrant)) / 15.0;
  final double sinDec = 0.39782 * sin(_rad(l));
  final double cosDec = cos(asin(sinDec));
  final double cosH =
      (cos(_rad(zenith)) - sinDec * sin(_rad(lat))) / (cosDec * cos(_rad(lat)));
  if (cosH > 1.0 || cosH < -1.0) return null;
  double h = rising ? 360.0 - _deg(acos(cosH)) : _deg(acos(cosH));
  h = h / 15.0;
  final double tt = h + ra - 0.06571 * t - 6.622;
  final double ut = _mod(tt - lngHour, 24.0);
  final double offset =
      DateTime(date.year, date.month, date.day, 12).timeZoneOffset.inMinutes / 60.0;
  return _mod(ut + offset, 24.0);
}

String _hm(double h) {
  final int total = (h * 60).round() % 1440;
  final int hh = total ~/ 60;
  final int mm = total % 60;
  return '${hh.toString().padLeft(2, '0')}:${mm.toString().padLeft(2, '0')}';
}

String _dur(double h) {
  final int total = (h * 60).round();
  final int hh = total ~/ 60;
  final int mm = total % 60;
  if (hh == 0) return '$mm min';
  return '${hh}h${mm.toString().padLeft(2, '0')}';
}

class _Seg {
  final double from;
  final double to;
  final Color color;

  const _Seg(this.from, this.to, this.color);
}

class _GoldenSheet extends StatefulWidget {
  final List<Map<String, dynamic>> favorites;
  final String languageCode;
  final Color themeColor;

  const _GoldenSheet({
    required this.favorites,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<_GoldenSheet> createState() => _GoldenSheetState();
}

class _GoldenSheetState extends State<_GoldenSheet> {
  late String _key;
  int _dayOffset = 0;

  static const Color _night = Color(0xFF0B1026);
  static const Color _blue = Color(0xFF4C6EF5);
  static const Color _gold = Color(0xFFFFB347);
  static const Color _day = Color(0xFF8EC9FF);

  String _tr(String fr, String en, String ar) => _trL(widget.languageCode, fr, en, ar);

  @override
  void initState() {
    super.initState();
    _key = widget.favorites.first['key'] as String;
  }

  Widget _placeChip(Map<String, dynamic> item) {
    final String k = item['key'] as String;
    final bool active = k == _key;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: LuxPress(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _key = k);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: active ? _gold.withOpacity(0.22) : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: active ? _gold : Colors.white.withOpacity(0.12),
              width: 1.2,
            ),
          ),
          child: Center(
            child: Text(
              _itemTitle(item, widget.languageCode),
              style: TextStyle(
                color: active ? ModernTheme.textLight : ModernTheme.textMuted,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(IconData icon, Color color, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white.withOpacity(0.05),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.2),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              value,
              style: TextStyle(color: color, fontSize: 14.5, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = widget.languageCode == 'ar';
    final List<double> c = _FavorisPageState._coords[_key] ?? const <double>[46.6, 2.4];
    final DateTime now = DateTime.now();
    final DateTime date = DateTime(now.year, now.month, now.day + _dayOffset);

    double? ev(double z, bool rising) => _sunEvent(date, c[0], c[1], z, rising);
    final double? sunrise = ev(90.833, true);
    final double? sunset = ev(90.833, false);
    final double? goldMS = ev(94.0, true);
    final double? goldME = ev(84.0, true);
    final double? goldES = ev(84.0, false);
    final double? goldEE = ev(94.0, false);
    final double? blueMS = ev(98.0, true);
    final double? blueEE = ev(98.0, false);
    final bool ok = sunrise != null &&
        sunset != null &&
        goldMS != null &&
        goldME != null &&
        goldES != null &&
        goldEE != null &&
        blueMS != null &&
        blueEE != null;

    final Map<String, dynamic> item =
    widget.favorites.firstWhere((i) => i['key'] == _key);

    Widget content;
    if (!ok) {
      content = Text(
        _tr(
          'Le soleil ne suit pas un cycle normal ce jour-là à cet endroit.',
          'The sun does not follow a normal cycle on that day at this place.',
          'لا تتبع الشمس دورة عادية في ذلك اليوم في هذا المكان.',
        ),
        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 14, height: 1.5),
      );
    } else {
      final double sr = sunrise!;
      final double ss = sunset!;
      final double gms = goldMS!;
      final double gme = goldME!;
      final double ges = goldES!;
      final double gee = goldEE!;
      final double bms = blueMS!;
      final double bee = blueEE!;

      final List<_Seg> segs = [
        _Seg(0, bms, _night),
        _Seg(bms, gms, _blue),
        _Seg(gms, gme, _gold),
        _Seg(gme, ges, _day),
        _Seg(ges, gee, _gold),
        _Seg(gee, bee, _blue),
        _Seg(bee, 24, _night),
      ];

      final double nowH = now.hour + now.minute / 60.0;
      String advice;
      Color adviceColor = _gold;
      if (_dayOffset == 0) {
        if ((nowH >= gms && nowH <= gme) || (nowH >= ges && nowH <= gee)) {
          advice = _tr(
            'C’est l’heure dorée en ce moment sur ce lieu. Sortez l’appareil photo !',
            'It is golden hour right now at this place. Grab your camera!',
            'إنها الساعة الذهبية الآن في هذا المكان. أخرج الكاميرا!',
          );
          adviceColor = const Color(0xFF34D399);
        } else if (nowH < gms) {
          advice = _tr(
            'Prochaine heure dorée à ${_hm(gms)}, dans ${_dur(gms - nowH)}.',
            'Next golden hour at ${_hm(gms)}, in ${_dur(gms - nowH)}.',
            'الساعة الذهبية القادمة عند ${_hm(gms)}، بعد ${_dur(gms - nowH)}.',
          );
        } else if (nowH < ges) {
          advice = _tr(
            'Prochaine heure dorée à ${_hm(ges)}, dans ${_dur(ges - nowH)}.',
            'Next golden hour at ${_hm(ges)}, in ${_dur(ges - nowH)}.',
            'الساعة الذهبية القادمة عند ${_hm(ges)}، بعد ${_dur(ges - nowH)}.',
          );
        } else {
          advice = _tr(
            'La lumière du jour est passée. Prochain rendez-vous demain vers ${_hm(gms)}.',
            'Today’s light is gone. Next chance tomorrow around ${_hm(gms)}.',
            'انتهى ضوء اليوم. الفرصة القادمة غداً حوالي ${_hm(gms)}.',
          );
          adviceColor = ModernTheme.textMuted;
        }
      } else {
        advice = _tr(
          'Arrivez 20 minutes avant l’heure dorée pour être prêt quand la lumière devient magique.',
          'Arrive 20 minutes before golden hour to be ready when the light turns magical.',
          'احضر قبل الساعة الذهبية بـ 20 دقيقة لتكون جاهزاً عندما يصبح الضوء ساحراً.',
        );
      }

      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 64,
            child: CustomPaint(
              size: Size.infinite,
              painter: _DayBarPainter(segs: segs, nowHour: _dayOffset == 0 ? nowH : null),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: adviceColor.withOpacity(0.14),
              border: Border.all(color: adviceColor.withOpacity(0.5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.camera_alt_rounded, color: adviceColor, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    advice,
                    style: TextStyle(
                      color: adviceColor == ModernTheme.textMuted
                          ? ModernTheme.textLight
                          : adviceColor,
                      fontSize: 13.5,
                      height: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _row(Icons.wb_twilight_rounded, _gold, _tr('Lever du soleil', 'Sunrise', 'شروق الشمس'), _hm(sr)),
          _row(
            Icons.wb_sunny_rounded,
            _gold,
            _tr('Heure dorée du matin', 'Morning golden hour', 'الساعة الذهبية صباحاً'),
            '${_hm(gms)} – ${_hm(gme)}',
          ),
          _row(
            Icons.wb_sunny_rounded,
            _gold,
            _tr('Heure dorée du soir', 'Evening golden hour', 'الساعة الذهبية مساءً'),
            '${_hm(ges)} – ${_hm(gee)}',
          ),
          _row(Icons.nightlight_round, _gold, _tr('Coucher du soleil', 'Sunset', 'غروب الشمس'), _hm(ss)),
          _row(
            Icons.nights_stay_rounded,
            _blue,
            _tr('Heure bleue du matin', 'Morning blue hour', 'الساعة الزرقاء صباحاً'),
            '${_hm(bms)} – ${_hm(gms)}',
          ),
          _row(
            Icons.nights_stay_rounded,
            _blue,
            _tr('Heure bleue du soir', 'Evening blue hour', 'الساعة الزرقاء مساءً'),
            '${_hm(gee)} – ${_hm(bee)}',
          ),
          _row(
            Icons.timelapse_rounded,
            _day,
            _tr('Durée du jour', 'Day length', 'طول النهار'),
            _dur(ss - sr),
          ),
        ],
      );
    }

    return _SheetShell(
      languageCode: widget.languageCode,
      themeColor: widget.themeColor,
      icon: Icons.wb_twilight_rounded,
      title: _tr('Heure dorée', 'Golden hour', 'الساعة الذهبية'),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          24,
          4,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        children: [
          Text(
            _tr(
              'La meilleure lumière pour photographier, calculée sur place pour chacun de vos favoris.',
              'The best light for photos, computed on the spot for each of your favorites.',
              'أفضل إضاءة للتصوير، محسوبة في المكان نفسه لكل مفضلة لديك.',
            ),
            style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              children: [for (final Map<String, dynamic> i in widget.favorites) _placeChip(i)],
            ),
          ),
          const SizedBox(height: 16),
          _WholeWordText(
            '${_itemTitle(item, widget.languageCode)} · ${_itemSubtitle(item, widget.languageCode)}',
            style: luxDisplay(18, rtl: isRtl, height: 1.2, letterSpacing: -0.2),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              LuxPress(
                onTap: () => setState(() => _dayOffset--),
                child: LuxGlass(
                  radius: 20,
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  child: const Icon(Icons.chevron_left_rounded, color: ModernTheme.textLight),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      _fmtDate(date),
                      style: const TextStyle(
                        color: ModernTheme.textLight,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (_dayOffset != 0)
                      GestureDetector(
                        onTap: () => setState(() => _dayOffset = 0),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            _tr('Revenir à aujourd’hui', 'Back to today', 'العودة إلى اليوم'),
                            style: TextStyle(
                              color: widget.themeColor,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          _tr('Aujourd’hui', 'Today', 'اليوم'),
                          style: const TextStyle(
                            color: ModernTheme.textMuted,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              LuxPress(
                onTap: () => setState(() => _dayOffset++),
                child: LuxGlass(
                  radius: 20,
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  child: const Icon(Icons.chevron_right_rounded, color: ModernTheme.textLight),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }
}

class _DayBarPainter extends CustomPainter {
  final List<_Seg> segs;
  final double? nowHour;

  const _DayBarPainter({required this.segs, required this.nowHour});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    const double top = 8.0;
    const double bottom = 34.0;

    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Rect.fromLTRB(0, top, w, bottom), const Radius.circular(13)),
    );
    for (final _Seg s in segs) {
      if (s.to <= s.from) continue;
      canvas.drawRect(
        Rect.fromLTRB(s.from / 24.0 * w, top, s.to / 24.0 * w, bottom),
        Paint()..color = s.color,
      );
    }
    canvas.restore();

    for (final int h in const <int>[0, 6, 12, 18, 24]) {
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: '${h}h',
          style: const TextStyle(
            color: ModernTheme.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final double x = (h / 24.0 * w - tp.width / 2).clamp(0.0, w - tp.width).toDouble();
      tp.paint(canvas, Offset(x, 42));
      tp.dispose();
    }

    final double? nh = nowHour;
    if (nh != null) {
      final double x = nh / 24.0 * w;
      canvas.drawLine(
        Offset(x, 3),
        Offset(x, bottom + 4),
        Paint()
          ..color = Colors.white
          ..strokeWidth = 2,
      );
      canvas.drawCircle(Offset(x, 3), 3.5, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _DayBarPainter old) =>
      old.nowHour != nowHour || old.segs != segs;
}