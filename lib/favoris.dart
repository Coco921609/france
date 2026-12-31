import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'accueil.dart' show ModernTheme, LuxBackdrop, LuxGlass, LuxPress, LuxCategory, luxClean, luxDisplay, luxGradient, luxPlaces, LabStore;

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
import 'monuments/palais_ideal.dart' as palais_ideal;
import 'paysages/parcs/parc_monceau.dart' as parc_monceau;
import 'paysages/parcs/foret_fontainebleau.dart' as foret_fontainebleau;
import 'paysages/parcs/chemin_des_cimes.dart' as chemin_des_cimes;
import 'monuments/mont_saint_michel.dart' as mont_saint_michel;
import 'paysages/parcs/foret_de_broceliande.dart' as foret_de_broceliande;
import 'Curiosites/gouffre_de_padirac.dart' as gouffre_de_padirac;

import 'paysages/panoramas/puy_de_dome.dart' as puy_de_dome;
import 'paysages/eaux/pont_du_gard.dart' as pont_du_gard;
import 'paysages/panoramas/marais_d_aigues_mortes.dart' as marais_d_aigues_mortes;
import 'paysages/panoramas/etretat.dart' as etretat;

import 'paysages/calanques/calanque_de_sugiton.dart' as sugiton;
import 'paysages/calanques/calanques_de_cassis.dart' as cassis;
import 'paysages/calanques/calanques_de_piana.dart' as piana;
import 'monuments/havre.dart' as havre;
import 'monuments/dragons.dart' as dragons;
import 'chateaux/haut.dart' as haut;
import 'chateaux/chantilly.dart' as chabtilly;
import 'chateaux/chateau_de_pierrefonds.dart';
import 'chateaux/chateau_de_marcilly.dart';
import 'chateaux/chateau_de_menthon_saint_bernard.dart';
import 'chateaux/chateau_de_duingt.dart';
import 'chateaux/chateau_de_foix.dart';
import 'chateaux/chateau_de_vincennes.dart';
import 'paysages/montagnes/aiguilles_de_bavella.dart' as aiguilles_de_bavella;
import 'paysages/montagnes/cirque_de_navacelles.dart' as cirque_de_navacelles;
import 'paysages/calanques/cote_de_granit_rose.dart' as cote_de_granit_rose;
import 'paysages/montagnes/dentelles_de_montmirail.dart' as dentelles_de_montmirail;
import 'paysages/calanques/massif_de_l_esterel.dart' as massif_de_l_esterel;
import 'paysages/montagnes/mont_blanc.dart' as mont_blanc;
import 'paysages/montagnes/montagne_sainte_victoire.dart' as montagne_sainte_victoire;
import 'paysages/montagnes/pic_du_canigou.dart' as pic_du_canigou;
import 'paysages/montagnes/roche_verre_bouteille_dos_dane.dart' as roche_verre_bouteille_dos_dane;
import 'paysages/montagnes/terrils_jumeaux_haillicourt.dart' as terrils_jumeaux_haillicourt;
import 'paysages/calanques/anse_castalia_anse_bertrand.dart' as anse_castalia_anse_bertrand;
import 'paysages/calanques/anse_a_la_fontaine_capesterre.dart' as anse_a_la_fontaine_capesterre;
import 'package:france/paysages/eaux/cascades_du_herisson.dart' as cascades_du_herisson;
import 'package:france/paysages/eaux/gorges_de_nouailles.dart' as gorges_de_nouailles;
import 'package:france/paysages/eaux/gorges_du_tarn.dart' as gorges_du_tarn;
import 'package:france/paysages/eaux/lac_bleu.dart' as lac_bleu;
import 'package:france/paysages/eaux/lac_d_annecy.dart' as lac_d_annecy;
import 'package:france/paysages/eaux/lac_d_oo.dart' as lac_d_oo;
import 'package:france/paysages/eaux/lac_de_capitello.dart' as lac_de_capitello;
import 'package:france/paysages/eaux/marais_poitevin.dart' as marais_poitevin;
import 'Curiosites/pont_d_arc.dart' as pont_d_arc;
import 'package:france/paysages/eaux/sillans_la_cascade.dart' as sillans_la_cascade;
import 'paysages/parcs/foret_des_volcans_montagne_pelee.dart' as foret_des_volcans_montagne_pelee;
import 'paysages/parcs/foret_des_makes.dart' as foret_des_makes;
import 'paysages/parcs/parc_grandes_fougeres_farino.dart' as parc_grandes_fougeres_farino;
import 'Curiosites/camargue.dart' as camargue;
import 'Curiosites/reserve_de_scandola.dart' as reserve_de_scandola;
import 'Curiosites/puits_tournants_frechencourt.dart' as puits_tournants_frechencourt;
import 'Curiosites/hottee_du_diable_coincy.dart' as hottee_du_diable_coincy;
import 'Curiosites/trou_de_bone_mare.dart' as trou_de_bone_mare;
import 'package:france/paysages/eaux/les_4_lacs.dart' as les_4_lacs;
import'paysages/eaux/canyon_riviere_moustique_petit_bourg.dart' as canyon_riviere_moustique_petit_bourg;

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
  final LabStore _labStore = LabStore();

  // --- Nouvelles fonctionnalités ---
  Map<String, List<String>> _visited = {}; // clé du lieu -> historique des dates de visite (ISO)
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
      'title': {'fr': '⛰️ Les orgues d’Ille', 'en': '⛰️ Ille-sur-Têt Organ Pipes', 'ar': '⛰️ أعمدة إيل سور تيت الصخرية'},
      'subtitle': {'fr': 'Pyrénées-Orientales', 'en': 'Pyrénées-Orientales', 'ar': 'بايرنيس أوريينتالس'},
    },
    {
      'key': 'rougier_de_camares',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/45.jpg',
      'title': {'fr': '🤠 Rougier de Camarès', 'en': '🤠 Camarès Redlands', 'ar': '🤠 الأراضي الحمراء في كاماريس'},
      'subtitle': {'fr': 'Aveyron', 'en': 'Aveyron', 'ar': 'أافيرون'},
    },
    {
      'key': 'altschlossfelsen',
      'categoryKey': 'catCanyons',
      'image': 'assets/images/_MG_8016_bearb_Andere_080e7196a8b9e1f41bbd39c0768d7f94.jpg',
      'title': {'fr': '🧗 Altschlossfelsen', 'en': '🧗 Altschloss Rock Formations', 'ar': '🧗 التكوينات الصخرية ألتشلوس'},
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
      'title': {'fr': '🏰 Mont Saint-Michel', 'en': '🏰 Mont-Saint-Michel Abbey', 'ar': '🏰 دير مون سان ميشيل'},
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
      'title': {'fr': '🌋 Puy de Dôme', 'en': '🌋 Puy de Dôme Volcano', 'ar': '🌋 بركان بوي دو دوم'},
      'subtitle': {'fr': 'Massif Central', 'en': 'Massif Central', 'ar': 'ماسيف سنترال'},
    },
    {
      'key': 'pont_du_gard',
      'categoryKey': 'catPanoramas',
      'image': 'assets/images/pont.webp',
      'title': {'fr': '🏛️ Pont du Gard', 'en': '🏛️ Gard Roman Aqueduct', 'ar': '🏛️ جسر غار الروماني'},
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
    // --- 34 nouveaux lieux synchronisés avec l'accueil et l'Atelier Voyage ---
    {
      'key': 'chateau_du_haut_koenigsbourg',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/haut_koenigsbourg/2.webp',
      'title': {'fr': '🏰 Château du Haut-Koenigsbourg', 'en': '🏰 Haut-Koenigsbourg Castle', 'ar': '🏰 قلعة أوت كونيغسبورغ'},
      'subtitle': {'fr': 'Alsace', 'en': 'Alsace', 'ar': 'Alsace'},
    },
    {
      'key': 'chateau_de_chantilly',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/chantilly/5.jpg',
      'title': {'fr': '🏰 Château de Chantilly', 'en': '🏰 Chantilly Castle', 'ar': '🏰 قلعة شانتيي'},
      'subtitle': {'fr': 'Oise, Hauts-de-France', 'en': 'Oise, Hauts-de-France', 'ar': 'Oise, Hauts-de-France'},
    },
    {
      'key': 'chateau_de_pierrefonds',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/pierrefonds/3.jpg',
      'title': {'fr': '🏰 Château de Pierrefonds', 'en': '🏰 Pierrefonds Castle', 'ar': '🏰 قلعة بييرفون'},
      'subtitle': {'fr': 'Oise, Hauts-de-France', 'en': 'Oise, Hauts-de-France', 'ar': 'Oise, Hauts-de-France'},
    },
    {
      'key': 'chateau_de_marcilly',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/marcilly/1.jpg',
      'title': {'fr': '🏰 Château de Marcilly', 'en': '🏰 Marcilly Castle', 'ar': '🏰 قلعة مارسِيّي'},
      'subtitle': {'fr': 'Centre-Val de Loire', 'en': 'Centre-Loire Valley', 'ar': 'وادي اللوار'},
    },
    {
      'key': 'chateau_de_menthon_saint_bernard',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/menthon/3.webp',
      'title': {'fr': '🏰 Château de Menthon-Saint-Bernard', 'en': '🏰 Menthon-Saint-Bernard Castle', 'ar': '🏰 قلعة منتون سان برنار'},
      'subtitle': {'fr': 'Haute-Savoie', 'en': 'Haute-Savoie', 'ar': 'Haute-Savoie'},
    },
    {
      'key': 'chateau_de_duingt',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/duingt/2.jpg',
      'title': {'fr': '🏰 Château de Duingt', 'en': '🏰 Duingt Castle', 'ar': '🏰 قلعة دوان'},
      'subtitle': {'fr': 'Haute-Savoie', 'en': 'Haute-Savoie', 'ar': 'Haute-Savoie'},
    },
    {
      'key': 'chateau_de_foix',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/foix/1.webp',
      'title': {'fr': '🏰 Château de Foix', 'en': '🏰 Foix Castle', 'ar': '🏰 قلعة فوا'},
      'subtitle': {'fr': 'Ariège, Occitanie', 'en': 'Ariège, Occitanie', 'ar': 'Ariège, Occitanie'},
    },
    {
      'key': 'chateau_de_vincennes',
      'categoryKey': 'catChateauxHeritage',
      'image': 'assets/chateaux/vincennes/1.jpg',
      'title': {'fr': '🏰 Château de Vincennes', 'en': '🏰 Vincennes Castle', 'ar': '🏰 قلعة فانسين'},
      'subtitle': {'fr': 'Val-de-Marne', 'en': 'Val-de-Marne', 'ar': 'Val-de-Marne'},
    },
    {
      'key': 'pic_du_canigou',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/pic_du_canigou/1.jpg',
      'title': {'fr': '⛰️ Pic du Canigou', 'en': '⛰️ Canigou Peak', 'ar': '⛰️ قمة كانيغو'},
      'subtitle': {'fr': 'Pyrénées-Orientales', 'en': 'Pyrénées-Orientales', 'ar': 'Pyrénées-Orientales'},
    },
    {
      'key': 'gorges_du_tarn',
      'categoryKey': 'catGorges',
      'image': 'assets/images/gorges_du_tarn/5.webp',
      'title': {'fr': '🛶 Gorges du Tarn', 'en': '🛶 Tarn Gorges', 'ar': '🛶 مضيق تارن'},
      'subtitle': {'fr': 'Lozère, Occitanie', 'en': 'Lozère, Occitanie', 'ar': 'Lozère, Occitanie'},
    },
    {
      'key': 'camargue',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/camargue/5.jpg',
      'title': {'fr': '🦩 Camargue', 'en': '🦩 Camargue Wetlands', 'ar': '🦩 أراضي كامارغ الرطبة'},
      'subtitle': {'fr': 'Bouches-du-Rhône / Gard', 'en': 'Bouches-du-Rhône / Gard', 'ar': 'Bouches-du-Rhône / Gard'},
    },
    {
      'key': 'cote_de_granit_rose',
      'categoryKey': 'catCalanques',
      'image': 'assets/images/cote_de_granit_rose/2.webp',
      'title': {'fr': '🌸 Côte de Granit Rose', 'en': '🌸 Pink Granite Coast', 'ar': '🌸 ساحل الغرانيت الوردي'},
      'subtitle': {'fr': 'Côtes-d’Armor, Bretagne', 'en': 'Côtes-d’Armor, Bretagne', 'ar': 'Côtes-d’Armor, Bretagne'},
    },
    {
      'key': 'lac_de_capitello',
      'categoryKey': 'catGorges',
      'image': 'assets/images/lac_de_capitello/1.jpg',
      'title': {'fr': '💙 Lac de Capitello', 'en': '💙 Capitello Lake', 'ar': '💙 بحيرة كابيتيلو'},
      'subtitle': {'fr': 'Corse', 'en': 'Corse', 'ar': 'Corse'},
    },
    {
      'key': 'lac_d_annecy',
      'categoryKey': 'catGorges',
      'image': 'assets/images/lac_d_annecy/1.jpg',
      'title': {'fr': '💎 Lac d’Annecy', 'en': '💎 Lake Annecy', 'ar': '💎 بحيرة أنسي'},
      'subtitle': {'fr': 'Haute-Savoie', 'en': 'Haute-Savoie', 'ar': 'Haute-Savoie'},
    },
    {
      'key': 'region_des_4_lacs',
      'categoryKey': 'catGorges',
      'image': 'assets/images/region_des_4_lacs/1.jpg',
      'title': {'fr': '🏔️ Région des 4 Lacs', 'en': '🏔️ Region of the 4 Lakes', 'ar': '🏔️ منطقة البحيرات الأربع'},
      'subtitle': {'fr': 'Jura', 'en': 'Jura', 'ar': 'Jura'},
    },
    {
      'key': 'massif_de_l_esterel',
      'categoryKey': 'catCalanques',
      'image': 'assets/images/massif_de_l_esterel/1.webp',
      'title': {'fr': '🔥 Massif de l’Estérel', 'en': '🔥 Estérel Massif', 'ar': '🔥 كتلة إستيريل'},
      'subtitle': {'fr': 'Var, Provence', 'en': 'Var, Provence', 'ar': 'Var, Provence'},
    },
    {
      'key': 'montagne_sainte_victoire',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/montagne_sainte_victoire/1.png',
      'title': {'fr': '🎨 Montagne Sainte-Victoire', 'en': '🎨 Sainte-Victoire Mountain', 'ar': '🎨 جبل سانت فيكتوار'},
      'subtitle': {'fr': 'Bouches-du-Rhône', 'en': 'Bouches-du-Rhône', 'ar': 'Bouches-du-Rhône'},
    },
    {
      'key': 'pont_d_arc',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/pont_d_arc/1.webp',
      'title': {'fr': '🌉 Pont d’Arc', 'en': '🌉 Arc Natural Bridge', 'ar': '🌉 القوس الصخري الطبيعي'},
      'subtitle': {'fr': 'Ardèche', 'en': 'Ardèche', 'ar': 'Ardèche'},
    },
    {
      'key': 'sillans_la_cascade',
      'categoryKey': 'catGorges',
      'image': 'assets/images/sillans_la_cascade/2.jpg',
      'title': {'fr': '💧 Sillans-la-Cascade', 'en': '💧 Sillans Waterfall', 'ar': '💧 شلال سيان'},
      'subtitle': {'fr': 'Var, Provence', 'en': 'Var, Provence', 'ar': 'Var, Provence'},
    },
    {
      'key': 'reserve_de_scandola',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/reserve_de_scandola/1.jpg',
      'title': {'fr': '🪨 Réserve de Scandola', 'en': '🪨 Scandola Reserve', 'ar': '🪨 محمية سكاندولا'},
      'subtitle': {'fr': 'Corse', 'en': 'Corse', 'ar': 'Corse'},
    },
    {
      'key': 'aiguilles_de_bavella',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/aiguilles_de_bavella/1.webp',
      'title': {'fr': '🗻 Aiguilles de Bavella', 'en': '🗻 Bavella Needles', 'ar': '🗻 إبر بافيلا'},
      'subtitle': {'fr': 'Corse-du-Sud', 'en': 'Corse-du-Sud', 'ar': 'Corse-du-Sud'},
    },
    {
      'key': 'cascades_du_herisson',
      'categoryKey': 'catGorges',
      'image': 'assets/images/cascades_du_herisson/1.jpg',
      'title': {'fr': '💦 Cascades du Hérisson', 'en': '💦 Hérisson Waterfalls', 'ar': '💦 شلالات هيريسون'},
      'subtitle': {'fr': 'Jura', 'en': 'Jura', 'ar': 'Jura'},
    },
    {
      'key': 'eglise_saint_joseph_du_havre',
      'categoryKey': 'catMonuments',
      'image': 'assets/havre/5.jpg',
      'title': {'fr': '⛪ Église Saint-Joseph du Havre', 'en': '⛪ St. Joseph’s Church, Le Havre', 'ar': '⛪ كنيسة القديس يوسف في لوهافر'},
      'subtitle': {'fr': 'Le Havre, Normandie', 'en': 'Le Havre, Normandie', 'ar': 'Le Havre, Normandie'},
    },
    {
      'key': 'terrils_jumeaux_haillicourt',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/terrils_jumeaux_haillicourt/2.webp',
      'title': {'fr': '⛰️ Les Terrils jumeaux – Haillicourt', 'en': '⛰️ Twin Slag Heaps – Haillicourt', 'ar': '⛰️ التلال التوأم – هاييكور'},
      'subtitle': {'fr': 'Pas-de-Calais', 'en': 'Pas-de-Calais', 'ar': 'Pas-de-Calais'},
    },
    {
      'key': 'puits_tournants_frechencourt',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/puits_tournants_frechencourt/1.jpg',
      'title': {'fr': '🌀 Les Puits Tournants – Fréchencourt', 'en': '🌀 Spinning Wells – Fréchencourt', 'ar': '🌀 الآبار الدوارة – فريشنكور'},
      'subtitle': {'fr': 'Somme', 'en': 'Somme', 'ar': 'Somme'},
    },
    {
      'key': 'hottee_du_diable_coincy',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/hottee_du_diable_coincy/4.jpg',
      'title': {'fr': '🪨 La Hottée du Diable – Coincy', 'en': '🪨 The Devil’s Load – Coincy', 'ar': '🪨 حمولة الشيطان – كوانسي'},
      'subtitle': {'fr': 'Aisne', 'en': 'Aisne', 'ar': 'Aisne'},
    },
    {
      'key': 'anse_castalia_anse_bertrand',
      'categoryKey': 'catCalanques',
      'image': 'assets/images/anse_castalia_anse_bertrand/1.jpg',
      'title': {'fr': '🏝️ Anse Castalia – Anse-Bertrand', 'en': '🏝️ Castalia Cove – Anse-Bertrand', 'ar': '🏝️ خليج كاستاليا – آنس برتران'},
      'subtitle': {'fr': 'Guadeloupe', 'en': 'Guadeloupe', 'ar': 'Guadeloupe'},
    },
    {
      'key': 'canyon_riviere_moustique_petit_bourg',
      'categoryKey': 'catGorges',
      'image': 'assets/images/canyon_riviere_moustique_petit_bourg/5.webp',
      'title': {'fr': '🌿 Canyon de la rivière Moustique – Petit-Bourg', 'en': '🌿 Moustique River Canyon – Petit-Bourg', 'ar': '🌿 وادي نهر موستيك – بوتي بورغ'},
      'subtitle': {'fr': 'Guadeloupe', 'en': 'Guadeloupe', 'ar': 'Guadeloupe'},
    },
    {
      'key': 'anse_a_la_fontaine_capesterre',
      'categoryKey': 'catCalanques',
      'image': 'assets/images/anse_a_la_fontaine_capesterre/1.webp',
      'title': {'fr': '🌊 Anse à la Fontaine – Capesterre-Belle-Eau', 'en': '🌊 Fountain Cove – Capesterre-Belle-Eau', 'ar': '🌊 خليج النافورة – كابستير بيل أو'},
      'subtitle': {'fr': 'Guadeloupe', 'en': 'Guadeloupe', 'ar': 'Guadeloupe'},
    },
    {
      'key': 'foret_des_volcans_montagne_pelee',
      'categoryKey': 'catParks',
      'image': 'assets/images/foret_des_volcans_montagne_pelee/1.webp',
      'title': {'fr': '🌋 Forêt des Volcans – Montagne Pelée', 'en': '🌋 Forest of Volcanoes – Mount Pelée', 'ar': '🌋 غابة البراكين – جبل بيليه'},
      'subtitle': {'fr': 'Martinique', 'en': 'Martinique', 'ar': 'Martinique'},
    },
    {
      'key': 'roche_verre_bouteille_dos_dane',
      'categoryKey': 'catMontagnes',
      'image': 'assets/image/roche_verre_bouteille_dos_dane/1.webp',
      'title': {'fr': '🟢 roche_verre_bouteille_dos_dane', 'en': '🟢 Bottle-Glass Rock – Dos-d’Âne', 'ar': '🟢 صخرة زجاج الزجاجة – دو دان'},
      'subtitle': {'fr': 'La Réunion', 'en': 'La Réunion', 'ar': 'La Réunion'},
    },
    {
      'key': 'foret_des_makes',
      'categoryKey': 'catParks',
      'image': 'assets/images/foret_des_makes/2.webp',
      'title': {'fr': '🌳 Forêt des Makes', 'en': '🌳 Makes Forest', 'ar': '🌳 غابة ماك'},
      'subtitle': {'fr': 'La Réunion', 'en': 'La Réunion', 'ar': 'La Réunion'},
    },
    {
      'key': 'trou_de_bone_mare',
      'categoryKey': 'catCuriosites',
      'image': 'assets/images/trou_de_bone_mare/2.jpg',
      'title': {'fr': '🕳️ Trou de Bone – Maré', 'en': '🕳️ Bone Sinkhole – Maré', 'ar': '🕳️ حفرة بون – ماري'},
      'subtitle': {'fr': 'Nouvelle-Calédonie', 'en': 'Nouvelle-Calédonie', 'ar': 'Nouvelle-Calédonie'},
    },
    {
      'key': 'parc_grandes_fougeres_farino',
      'categoryKey': 'catParks',
      'image': 'assets/images/parc_grandes_fougeres_farino/1.webp',
      'title': {'fr': '🌿 Parc des Grandes Fougères – Farino', 'en': '🌿 Grandes Fougères Park – Farino', 'ar': '🌿 حديقة غراند فوجير – فارينو'},
      'subtitle': {'fr': 'Nouvelle-Calédonie', 'en': 'Nouvelle-Calédonie', 'ar': 'Nouvelle-Calédonie'},
    },
    {
      'key': 'dragon_des_marees',
      'categoryKey': 'catMonuments',
      'image': 'assets/dragon/1.webp',
      'title': {'fr': '🐉 Le Dragon des Marées', 'en': '🐉 The Tide Dragon', 'ar': '🐉 تنين المد والجزر'},
      'subtitle': {
        'fr': 'Saint-Brevin-les-Pins, Loire-Atlantique (Pays de la Loire)',
        'en': 'Saint-Brevin-les-Pins, Loire-Atlantique (Pays de la Loire)',
        'ar': 'سان بريفان لي بان، لوار أتلانتيك (بايي دو لا لوار)',
      },
    },
    {
      'key': 'gorges_de_nouailles',
      'categoryKey': 'catGorges',
      'image': 'assets/images/gorges_de_nouailles/1.jpg',
      'title': {'fr': '🛶 Gorges de Nouailles', 'en': '🛶 Nouailles Gorges', 'ar': '🛶 مضيق نواي'},
      'subtitle': {'fr': 'Doubs', 'en': 'Doubs', 'ar': 'دو'},
    },
    {
      'key': 'lac_bleu',
      'categoryKey': 'catGorges',
      'image': 'assets/images/lac_bleu/1.webp',
      'title': {'fr': '💧 Lac Bleu', 'en': '💧 Blue Lake (Lac Bleu)', 'ar': '💧 البحيرة الزرقاء'},
      'subtitle': {'fr': 'Hautes-Pyrénées', 'en': 'Hautes-Pyrénées', 'ar': 'البرانس العليا'},
    },
    {
      'key': 'lac_d_oo',
      'categoryKey': 'catGorges',
      'image': 'assets/images/lac_d_oo/3.jpg',
      'title': {'fr': '🏞️ Lac d’Oô', 'en': '🏞️ Lake Oô', 'ar': '🏞️ بحيرة أوو'},
      'subtitle': {'fr': 'Haute-Garonne', 'en': 'Haute-Garonne', 'ar': 'غارون العليا'},
    },
    {
      'key': 'marais_poitevin',
      'categoryKey': 'catGorges',
      'image': 'assets/images/marais_poitevin/1.jpg',
      'title': {'fr': '🚣 Marais poitevin', 'en': '🚣 Poitevin Marsh', 'ar': '🚣 مستنقع بواتو'},
      'subtitle': {'fr': 'Nouvelle-Aquitaine', 'en': 'Nouvelle-Aquitaine', 'ar': 'أكيتين الجديدة'},
    },
    {
      'key': 'cirque_de_navacelles',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/cirque_de_navacelles/1.jpg',
      'title': {'fr': '🏞️ Cirque de Navacelles', 'en': '🏞️ Cirque de Navacelles', 'ar': '🏞️ حلبة نافاسيل'},
      'subtitle': {'fr': 'Hérault et Gard', 'en': 'Hérault and Gard', 'ar': 'إيرو وغار'},
    },
    {
      'key': 'dentelles_de_montmirail',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/dentelles_de_montmirail/1.webp',
      'title': {'fr': '⛰️ Dentelles de Montmirail', 'en': '⛰️ Dentelles de Montmirail', 'ar': '⛰️ قمم دنتيل دو مونميراي'},
      'subtitle': {'fr': 'Vaucluse', 'en': 'Vaucluse', 'ar': 'فوكلوز'},
    },
    {
      'key': 'mont_blanc',
      'categoryKey': 'catMontagnes',
      'image': 'assets/images/mont_blanc/1.jpeg',
      'title': {'fr': '🏔️ Mont Blanc', 'en': '🏔️ Mont Blanc', 'ar': '🏔️ مون بلان'},
      'subtitle': {'fr': 'Haute-Savoie', 'en': 'Haute-Savoie', 'ar': 'سافوا العليا'},
    },
  ];

  final Map<String, Map<String, String>> _categoryNames = {
    'catChateauxHeritage': {'fr': '🏰 Châteaux & Patrimoine', 'en': '🏰 Castles & Heritage', 'ar': '🏰 القلاع والتراث'},
    'catCanyons': {'fr': '🏜️ Canyons & Déserts', 'en': '🏜️ Canyons & Deserts', 'ar': '🏜️ الأخدود والصحاري'},
    'catGorges': {'fr': '🛶 Eaux', 'en': '🛶 Waters', 'ar': '🛶 المياه'},
    'catMontagnes': {'fr': '⛰️ Montagnes', 'en': '⛰️ Mountains', 'ar': '⛰️ الجبال'},
    'catParks': {'fr': '🏛️ Parcs & Monuments Insolites', 'en': '🏛️ Unusual Parks', 'ar': '🏛️ الحدائق والآثار'},
    'catPanoramas': {'fr': '🌋 Panoramas Uniques', 'en': '🌋 Unique Panoramas', 'ar': '🌋 المناظر الطبيعية الفريدة'},
    'catCalanques': {'fr': '🌊 Les Calanques', 'en': '🌊 The Coves', 'ar': '🌊 خلجان فرنسا'},
    'catCuriosites': {'fr': '✨ Curiosités naturelles & nouveaux lieux', 'en': '✨ Natural wonders & new places', 'ar': '✨ عجائب طبيعية وأماكن جديدة'},
    'catMonuments': {'fr': '⛪ Monuments & lieux historiques', 'en': '⛪ Monuments & historic sites', 'ar': '⛪ المعالم والمواقع التاريخية'},
  };

  // ==========================================================================
  //  DONNÉES DES NOUVELLES FONCTIONNALITÉS
  //  (coordonnées approximatives, meilleurs mois et humeurs : à ajuster)
  // ==========================================================================
  static const double _roadFactor = 1.3; // vol d'oiseau -> route (estimation)
  static const double _avgSpeed = 75.0; // km/h moyen
  static const Set<String> _islands = {'aiguilles_de_bavella', 'anse_a_la_fontaine_capesterre', 'anse_castalia_anse_bertrand', 'calanques_de_piana', 'canyon_riviere_moustique_petit_bourg', 'foret_des_makes', 'foret_des_volcans_montagne_pelee', 'lac_de_capitello', 'parc_grandes_fougeres_farino', 'reserve_de_scandola', 'roche_verre_bouteille_dos_dane', 'trou_de_bone_mare'};
  static const Set<String> _overseasKeys = {
    'anse_castalia_anse_bertrand',
    'canyon_riviere_moustique_petit_bourg',
    'anse_a_la_fontaine_capesterre',
    'foret_des_volcans_montagne_pelee',
    'roche_verre_bouteille_dos_dane',
    'foret_des_makes',
    'trou_de_bone_mare',
    'parc_grandes_fougeres_farino',
  };
  static const List<String> _moodOrder = ['adventure', 'relax', 'romance', 'photo', 'family'];

  final Map<String, double> _kmCache = {};

  static const Map<String, List<double>> _coords = {
    'gorges_de_nouailles': [47.0400, 6.2900],
    'lac_bleu': [42.9700, 0.0800],
    'lac_d_oo': [42.6830, 0.4940],
    'marais_poitevin': [46.3240, -0.5860],
    'cirque_de_navacelles': [43.8940, 3.5130],
    'dentelles_de_montmirail': [44.1700, 5.0300],
    'mont_blanc': [45.8326, 6.8652],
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
    // --- 34 nouveaux lieux de l'accueil ---
    'chateau_du_haut_koenigsbourg': [48.2495, 7.3444],
    'chateau_de_chantilly': [49.1934, 2.4874],
    'chateau_de_pierrefonds': [49.3465, 2.9765],
    'chateau_de_marcilly': [45.77, 3.97],
    'chateau_de_menthon_saint_bernard': [45.8601, 6.2126],
    'chateau_de_duingt': [45.8217, 6.2168],
    'chateau_de_foix': [42.9656, 1.605],
    'chateau_de_vincennes': [48.8431, 2.4335],
    'pic_du_canigou': [42.519, 2.456],
    'gorges_du_tarn': [44.3167, 3.2],
    'camargue': [43.4522, 4.4283],
    'cote_de_granit_rose': [48.8333, -3.4667],
    'lac_de_capitello': [42.1167, 9.1333],
    'lac_d_annecy': [45.8492, 6.155],
    'region_des_4_lacs': [46.6333, 5.8167],
    'massif_de_l_esterel': [43.45, 6.8333],
    'montagne_sainte_victoire': [43.5333, 5.6167],
    'pont_d_arc': [44.3998, 4.3978],
    'sillans_la_cascade': [43.5853, 6.1119],
    'reserve_de_scandola': [42.366, 8.546],
    'aiguilles_de_bavella': [41.7833, 9.2167],
    'cascades_du_herisson': [46.6333, 5.8333],
    'eglise_saint_joseph_du_havre': [49.4905, 0.1065],
    'terrils_jumeaux_haillicourt': [50.4667, 2.5833],
    'puits_tournants_frechencourt': [49.9833, 2.3667],
    'hottee_du_diable_coincy': [49.2333, 3.3167],
    'anse_castalia_anse_bertrand': [16.4833, -61.5],
    'canyon_riviere_moustique_petit_bourg': [16.1942, -61.5967],
    'anse_a_la_fontaine_capesterre': [16.0447, -61.5664],
    'foret_des_volcans_montagne_pelee': [14.8086, -61.1652],
    'roche_verre_bouteille_dos_dane': [-21.0333, 55.3833],
    'foret_des_makes': [-21.1833, 55.3833],
    'trou_de_bone_mare': [-21.5167, 168.0167],
    'parc_grandes_fougeres_farino': [-21.7167, 165.8],
    'dragon_des_marees': [47.2678, -2.1708],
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
    'gorges_de_nouailles': [4, 5, 6, 7, 8, 9, 10],
    'lac_bleu': [7, 8, 9],
    'lac_d_oo': [6, 7, 8, 9],
    'marais_poitevin': [4, 5, 6, 7, 8, 9, 10],
    'cirque_de_navacelles': [4, 5, 6, 9, 10],
    'dentelles_de_montmirail': [3, 4, 5, 6, 9, 10],
    'mont_blanc': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'calanque_de_sugiton': [4, 5, 6, 9, 10],
    'calanques_de_cassis': [5, 6, 9, 10],
    'calanques_de_piana': [5, 6, 9, 10],
    // Saisons indicatives des 34 nouveaux lieux.
    'chateau_du_haut_koenigsbourg': [4, 5, 6, 7, 8, 9, 10],
    'chateau_de_chantilly': [4, 5, 6, 7, 8, 9, 10],
    'chateau_de_pierrefonds': [4, 5, 6, 7, 8, 9, 10],
    'chateau_de_marcilly': [4, 5, 6, 7, 8, 9],
    'chateau_de_menthon_saint_bernard': [5, 6, 7, 8, 9],
    'chateau_de_duingt': [5, 6, 7, 8, 9],
    'chateau_de_foix': [4, 5, 6, 7, 8, 9, 10],
    'chateau_de_vincennes': [4, 5, 6, 7, 8, 9, 10],
    'pic_du_canigou': [6, 7, 8, 9],
    'gorges_du_tarn': [5, 6, 7, 8, 9],
    'camargue': [3, 4, 5, 9, 10],
    'cote_de_granit_rose': [5, 6, 7, 8, 9],
    'lac_de_capitello': [7, 8, 9],
    'lac_d_annecy': [5, 6, 7, 8, 9],
    'region_des_4_lacs': [5, 6, 7, 8, 9],
    'massif_de_l_esterel': [3, 4, 5, 9, 10],
    'montagne_sainte_victoire': [3, 4, 5, 9, 10],
    'pont_d_arc': [5, 6, 7, 8, 9],
    'sillans_la_cascade': [5, 6, 7, 8, 9],
    'reserve_de_scandola': [5, 6, 7, 8, 9],
    'aiguilles_de_bavella': [5, 6, 7, 8, 9],
    'cascades_du_herisson': [5, 6, 7, 8, 9],
    'eglise_saint_joseph_du_havre': [4, 5, 6, 7, 8, 9, 10],
    'terrils_jumeaux_haillicourt': [4, 5, 6, 7, 8, 9],
    'puits_tournants_frechencourt': [4, 5, 6, 7, 8, 9],
    'hottee_du_diable_coincy': [4, 5, 6, 9, 10],
    'anse_castalia_anse_bertrand': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'canyon_riviere_moustique_petit_bourg': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'anse_a_la_fontaine_capesterre': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'foret_des_volcans_montagne_pelee': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'roche_verre_bouteille_dos_dane': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'foret_des_makes': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'trou_de_bone_mare': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'parc_grandes_fougeres_farino': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    'dragon_des_marees': [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
  };

  // Humeurs classées de la plus forte à la plus faible affinité.
  static const Map<String, List<String>> _moodTags = {
    'gorges_de_nouailles': ['adventure', 'relax', 'photo'],
    'lac_bleu': ['adventure', 'photo', 'relax'],
    'lac_d_oo': ['adventure', 'photo', 'family'],
    'marais_poitevin': ['relax', 'family', 'photo'],
    'cirque_de_navacelles': ['photo', 'adventure', 'relax'],
    'dentelles_de_montmirail': ['adventure', 'photo', 'relax'],
    'mont_blanc': ['photo', 'adventure', 'romance'],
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
    // Affinités indicatives des 34 nouveaux lieux.
    'chateau_du_haut_koenigsbourg': ['photo', 'family', 'romance'],
    'chateau_de_chantilly': ['photo', 'family', 'romance'],
    'chateau_de_pierrefonds': ['photo', 'family', 'romance'],
    'chateau_de_marcilly': ['photo', 'family', 'romance'],
    'chateau_de_menthon_saint_bernard': ['photo', 'family', 'romance'],
    'chateau_de_duingt': ['photo', 'family', 'romance'],
    'chateau_de_foix': ['photo', 'family', 'romance'],
    'chateau_de_vincennes': ['photo', 'family', 'romance'],
    'pic_du_canigou': ['photo', 'adventure', 'relax'],
    'gorges_du_tarn': ['adventure', 'relax', 'photo'],
    'camargue': ['photo', 'adventure', 'relax'],
    'cote_de_granit_rose': ['photo', 'adventure', 'relax'],
    'lac_de_capitello': ['adventure', 'photo', 'relax'],
    'lac_d_annecy': ['adventure', 'relax', 'photo'],
    'region_des_4_lacs': ['adventure', 'relax', 'photo'],
    'massif_de_l_esterel': ['photo', 'adventure', 'relax'],
    'montagne_sainte_victoire': ['photo', 'adventure', 'relax'],
    'pont_d_arc': ['photo', 'adventure', 'relax'],
    'sillans_la_cascade': ['adventure', 'relax', 'photo'],
    'reserve_de_scandola': ['adventure', 'photo', 'relax'],
    'aiguilles_de_bavella': ['adventure', 'photo', 'relax'],
    'cascades_du_herisson': ['adventure', 'relax', 'photo'],
    'eglise_saint_joseph_du_havre': ['culture', 'photo', 'family'],
    'terrils_jumeaux_haillicourt': ['photo', 'adventure', 'relax'],
    'puits_tournants_frechencourt': ['photo', 'adventure', 'relax'],
    'hottee_du_diable_coincy': ['photo', 'adventure', 'relax'],
    'anse_castalia_anse_bertrand': ['relax', 'photo', 'romance'],
    'canyon_riviere_moustique_petit_bourg': ['adventure', 'photo', 'relax'],
    'anse_a_la_fontaine_capesterre': ['relax', 'photo', 'romance'],
    'foret_des_volcans_montagne_pelee': ['adventure', 'photo', 'relax'],
    'roche_verre_bouteille_dos_dane': ['adventure', 'photo', 'relax'],
    'foret_des_makes': ['adventure', 'photo', 'relax'],
    'trou_de_bone_mare': ['adventure', 'photo', 'relax'],
    'parc_grandes_fougeres_farino': ['adventure', 'photo', 'relax'],
    'dragon_des_marees': ['photo', 'family', 'adventure'],
  };

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _labStore.load();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, List<String>> visited = {};
    final String? rawVisited = prefs.getString('user_visited');
    if (rawVisited != null) {
      try {
        final dynamic decoded = jsonDecode(rawVisited);
        if (decoded is Map) {
          decoded.forEach((k, v) {
            if (v is List) {
              final dates = v.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
              if (dates.isNotEmpty) visited[k.toString()] = dates;
            } else if (v != null) {
              // Compatibilité avec l'ancien format qui ne gardait qu'une date.
              visited[k.toString()] = [v.toString()];
            }
          });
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
      case 'eglise_saint_joseph_du_havre':
        page = havre.HavrePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'dragon_des_marees':
        page = dragons.DragonsPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_du_haut_koenigsbourg':
        page = haut.ChateauDuHautKoenigsbourgPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_chantilly':
        page = chabtilly.ChateauDeChantillyPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_pierrefonds':
        page = ChateauDePierrefondsPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_marcilly':
        page = ChateauDeMarcillyPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_duingt':
        page = ChateauDeDuingtPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_menthon_saint_bernard':
        page = ChateauDeMenthonSaintBernardPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_foix':
        page = ChateauDeFoixPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'chateau_de_vincennes':
        page = ChateauDeVincennesPage(
          languageCode: widget.languageCode,
          themeColor: widget.themeColor,
        );
        break;
      case 'aiguilles_de_bavella':
        page = aiguilles_de_bavella.AiguillesDeBavellaPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'cirque_de_navacelles':
        page = cirque_de_navacelles.CirqueDeNavacellesPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'cote_de_granit_rose':
        page = cote_de_granit_rose.CoteDeGranitRosePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'dentelles_de_montmirail':
        page = dentelles_de_montmirail.DentellesDeMontmirailPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'massif_de_l_esterel':
        page = massif_de_l_esterel.MassifDeLEsterelPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'mont_blanc':
        page = mont_blanc.MontBlancPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'montagne_sainte_victoire':
        page = montagne_sainte_victoire.MontagneSainteVictoirePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'pic_du_canigou':
        page = pic_du_canigou.PicDuCanigouPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'roche_verre_bouteille_dos_dane':
        page = roche_verre_bouteille_dos_dane.RocheVerreBouteilleDosDAnePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'terrils_jumeaux_haillicourt':
        page = terrils_jumeaux_haillicourt.TerrilsJumeauxHaillicourtPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'anse_castalia_anse_bertrand':
        page = anse_castalia_anse_bertrand.AnseCastaliaAnseBertrandPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'anse_a_la_fontaine_capesterre':
        page = anse_a_la_fontaine_capesterre.AnseALaFontaineCapesterrePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'cascades_du_herisson':
        page = cascades_du_herisson.CascadesDuHerissonPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'gorges_de_nouailles':
        page = gorges_de_nouailles.GorgesDeNouaillesPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'gorges_du_tarn':
        page = gorges_du_tarn.GorgesDuTarnPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_bleu':
        page = lac_bleu.LacBleuPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_d_annecy':
        page = lac_d_annecy.LacDAnnecyPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_d_oo':
        page = lac_d_oo.LacDOoPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'lac_de_capitello':
        page = lac_de_capitello.LacDeCapitelloPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'marais_poitevin':
        page = marais_poitevin.MaraisPoitevinPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'pont_d_arc':
        page = pont_d_arc.PontDArcPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'sillans_la_cascade':
        page = sillans_la_cascade.SillansLaCascadePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'foret_des_volcans_montagne_pelee':
        page = foret_des_volcans_montagne_pelee.ForetDesVolcansMontagnePeleePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'foret_des_makes':
        page = foret_des_makes.ForetDesMakesPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'parc_grandes_fougeres_farino':
        page = parc_grandes_fougeres_farino.ParcGrandesFougeresFarinoPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'camargue':
        page = camargue.CamarguePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'reserve_de_scandola':
        page = reserve_de_scandola.ReserveDeScandolaPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'puits_tournants_frechencourt':
        page = puits_tournants_frechencourt.PuitsTournantsFrechencourtPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'hottee_du_diable_coincy':
        page = hottee_du_diable_coincy.HotteeDuDiableCoincyPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'trou_de_bone_mare':
        page = trou_de_bone_mare.TrouDeBoneMarePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'region_des_4_lacs':
        page = les_4_lacs.Les4LacsPage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      case 'canyon_riviere_moustique_petit_bourg':
        page = canyon_riviere_moustique_petit_bourg.CanyonRiviereMoustiquePage(languageCode: widget.languageCode, themeColor: widget.themeColor);
        break;
      default:
        await _showNewPlaceInfo(key);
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

  Future<void> _showNewPlaceInfo(String key) async {
    final Map<String, dynamic> item = _masterCatalog.firstWhere((e) => e['key'] == key);
    final List<double> c = _coords[key] ?? const <double>[46.6, 2.4];
    final String coordinates = '${c[0].toStringAsFixed(5)}, ${c[1].toStringAsFixed(5)}';
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: ModernTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(
                  color: Colors.white24, borderRadius: BorderRadius.circular(4),
                ))),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: _image(item['image'] as String, 220),
                ),
                const SizedBox(height: 16),
                Text(_titleOf(item), style: luxDisplay(25, rtl: widget.languageCode == 'ar')),
                const SizedBox(height: 6),
                Text(_subtitleOf(item), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 14)),
                const SizedBox(height: 16),
                LuxGlass(
                  radius: 16,
                  padding: const EdgeInsets.all(14),
                  child: Row(children: [
                    const Icon(Icons.location_on_rounded, color: ModernTheme.gold),
                    const SizedBox(width: 10),
                    Expanded(child: Text(coordinates, style: const TextStyle(color: ModernTheme.textLight, fontWeight: FontWeight.w700))),
                    IconButton(
                      tooltip: _tr('Copier les coordonnées', 'Copy coordinates', 'نسخ الإحداثيات'),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: coordinates));
                        if (ctx.mounted) Navigator.pop(ctx);
                        _toast(_tr('Coordonnées copiées', 'Coordinates copied', 'تم نسخ الإحداثيات'));
                      },
                      icon: const Icon(Icons.copy_rounded, color: ModernTheme.gold),
                    ),
                  ]),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: LuxPress(
                    onTap: () async {
                      await _labStore.toggleTrip(key);
                      if (ctx.mounted) Navigator.pop(ctx);
                      _toast(_tr('Lieu ajouté au parcours', 'Place added to your trip', 'تمت إضافة المكان إلى رحلتك'));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: luxGradient(widget.themeColor),
                      ),
                      child: Center(child: Text(
                        _tr('Ajouter à mon parcours', 'Add to my trip', 'أضف إلى رحلتي'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                      )),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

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
    _labStore.dispose();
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
    // Chaque appui ajoute une nouvelle visite au lieu d'écraser la précédente.
    HapticFeedback.heavyImpact();
    final prefs = await SharedPreferences.getInstance();
    final String visitDate = DateTime.now().toIso8601String();
    setState(() {
      _visited.putIfAbsent(key, () => <String>[]).add(visitDate);
      _stampedNow = key;
    });
    await prefs.setString('user_visited', jsonEncode(_visited));
    if (mounted) {
      _toast(_tr('Date de visite ajoutée.', 'Visit date added.', 'تمت إضافة تاريخ الزيارة.'));
    }
  }

  String _visitDatesLabel(String key) {
    final dates = _visited[key] ?? const <String>[];
    return dates.map((iso) {
      final d = DateTime.tryParse(iso);
      if (d == null) return iso;
      return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    }).join(' · ');
  }

  Future<void> _removeVisitDate(String key, int index) async {
    final dates = _visited[key];
    if (dates == null || index < 0 || index >= dates.length) return;
    final updated = List<String>.from(dates)..removeAt(index);
    setState(() {
      if (updated.isEmpty) {
        _visited.remove(key);
        if (_stampedNow == key) _stampedNow = null;
      } else {
        _visited[key] = updated;
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_visited', jsonEncode(_visited));
    if (mounted) {
      _toast(_tr('Date de visite retirée.', 'Visit date removed.', 'تم حذف تاريخ الزيارة.'));
    }
  }

  Future<void> _confirmClearVisitDates(String key, String placeTitle) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF292943), Color(0xFF171827)],
            ),
            border: Border.all(color: const Color(0xFFE88B91).withOpacity(0.42)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 28, offset: const Offset(0, 14)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE88B91).withOpacity(0.14),
                  border: Border.all(color: const Color(0xFFE88B91).withOpacity(0.45)),
                ),
                child: const Icon(Icons.auto_delete_rounded, color: Color(0xFFFFA0A5), size: 30),
              ),
              const SizedBox(height: 16),
              Text(
                _tr('Effacer toutes les visites ?', 'Delete all visits\u00A0?', 'حذف جميع الزيارات\u00A0؟'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              Text(
                _tr('L’historique de « $placeTitle » sera vidé. Le lieu redeviendra non visité.',
                    'The visit history for “$placeTitle” will be cleared. The place will become unvisited again.',
                    'سيتم مسح سجل زيارات « $placeTitle » وسيعود المكان إلى حالة غير مُزار.'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.45),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white70,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.white.withOpacity(0.14))),
                      ),
                      child: Text(_tr('Annuler', 'Cancel', 'إلغاء'), style: const TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      icon: const Icon(Icons.delete_forever_rounded, size: 18),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE16F78),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      label: Text(_tr('Tout effacer', 'Clear all', 'حذف الكل'), style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed == true) {
      final int count = (_visited[key] ?? const <String>[]).length;
      if (count == 0) return;
      await _removeAllVisitDates(key);
    }
  }

  Future<void> _removeAllVisitDates(String key) async {
    setState(() {
      _visited.remove(key);
      if (_stampedNow == key) _stampedNow = null;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_visited', jsonEncode(_visited));
    if (mounted) {
      _toast(_tr('Historique effacé : ce lieu est maintenant non visité.',
          'Visit history cleared\u00A0: this place is now unvisited.',
          'تم مسح سجل الزيارات وأصبح المكان غير مُزار.'));
    }
  }

  Future<void> _showVisitHistoryDialog(String key, String placeTitle) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, refreshDialog) {
          final dates = List<String>.from(_visited[key] ?? const <String>[]);
          String formatDate(String iso) {
            final d = DateTime.tryParse(iso);
            if (d == null) return iso;
            return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
          }

          return AlertDialog(
            backgroundColor: const Color(0xFF202238),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tr('Historique des visites', 'Visit history', 'سجل الزيارات'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  placeTitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            content: SizedBox(
              width: 360,
              child: dates.isEmpty
                  ? Text(_tr('Aucune visite enregistrée.', 'No visits recorded.', 'لا توجد زيارات مسجلة.'),
                  style: const TextStyle(color: Colors.white70))
                  : ListView.separated(
                shrinkWrap: true,
                itemCount: dates.length,
                separatorBuilder: (_, __) => Divider(color: Colors.white.withOpacity(0.10)),
                itemBuilder: (context, index) => Row(
                  children: [
                    const Icon(Icons.event_available_rounded, color: Color(0xFFE88B91), size: 19),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        formatDate(dates[index]),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                    IconButton(
                      tooltip: _tr('Retirer cette date', 'Remove this date', 'حذف هذا التاريخ'),
                      visualDensity: VisualDensity.compact,
                      onPressed: () async {
                        await _removeVisitDate(key, index);
                        refreshDialog(() {});
                      },
                      icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFFF8B91)),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              if (dates.isNotEmpty)
                TextButton.icon(
                  onPressed: () async {
                    await _confirmClearVisitDates(key, placeTitle);
                    refreshDialog(() {});
                  },
                  icon: const Icon(Icons.delete_sweep_rounded, size: 18),
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFFFF9AA0)),
                  label: Text(_tr('Tout supprimer', 'Clear all', 'حذف الكل'), style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(_tr('Fermer', 'Close', 'إغلاق'), style: const TextStyle(color: Color(0xFFE7B96A))),
              ),
            ],
          );
        },
      ),
    );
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
          _tr('Quelle envie aujourd’hui ?', 'What are you in the mood for\u00A0?', 'ما هو مزاجك اليوم\u00A0؟'),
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
              'Corsica is excluded from the route\u00A0: ferry or flight needed.',
              'تم استبعاد كورسيكا من المسار\u00A0: يلزم عبّارة أو طائرة.',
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
  //  LE LABO : 4 FONCTIONNALITÉS
  //  1. Capsule temporelle   2. Duel des favoris
  //  3. ADN de voyageur      4. Heure dorée
  // ==========================================================================
  /// Chaque outil du Labo s'ouvre comme une page web : tout défile.
  void _openLab(Widget Function(BuildContext) builder) {
    HapticFeedback.mediumImpact();
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(builder: builder),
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

  void _openDna(List<Map<String, dynamic>> allFav) {
    _openLab(
          (ctx) => _DnaSheet(
        favorites: allFav,
        catalog: _masterCatalog,
        visited: _visited.map((key, dates) => MapEntry(key, dates.isEmpty ? '' : dates.last)),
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
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white.withOpacity(0.035),
          border: Border.all(color: color.withOpacity(0.28), width: 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                color: color.withOpacity(0.15),
              ),
              child: Icon(icon, color: color, size: 19),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _WholeWordText(
                    title,
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: color.withOpacity(0.8), size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildMistButton(List<Map<String, dynamic>> allFav) {
    const Color gold = Color(0xFFF4DC8E);
    // Un nuage flou, posé sur le fond du bouton.
    Widget puff(double start, double top, double size, double opacity) => PositionedDirectional(
      start: start,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [Colors.white.withOpacity(opacity), Colors.white.withOpacity(0)],
          ),
        ),
      ),
    );

    return LuxPress(
      onTap: () => _openMist(allFav),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: const LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [Color(0xFF2B3A67), Color(0xFF4B3F72), Color(0xFF1F6F78)],
          ),
          border: Border.all(color: gold.withOpacity(0.65), width: 1.2),
          boxShadow: [
            BoxShadow(color: const Color(0xFF6C7BD9).withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 8)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Stack(
            children: [
              puff(-30, -20, 120, 0.22),
              puff(90, 18, 130, 0.14),
              puff(210, -45, 150, 0.18),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFFFF0BC), Color(0xFFD9B458)],
                        ),
                        boxShadow: [BoxShadow(color: gold.withOpacity(0.55), blurRadius: 18)],
                      ),
                      child: const Icon(Icons.cloud_rounded, size: 28, color: Color(0xFF2B3A67)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _WholeWordText(
                            _tr('Brume mystère', 'Mystery mist', 'الضباب الغامض'),
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 3),
                          _WholeWordText(
                            _tr('Frotte et découvre ta destination', 'Rub and discover your destination',
                                'امسح واكتشف وجهتك'),
                            style: TextStyle(color: Colors.white.withOpacity(0.82), fontSize: 12.5, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.auto_awesome_rounded, color: gold, size: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Tire un favori au hasard et le cache sous la brume.
  void _openMist(List<Map<String, dynamic>> allFav) {
    if (allFav.isEmpty) return;
    HapticFeedback.mediumImpact();
    final item = allFav[Random().nextInt(allFav.length)];
    showDialog<void>(
      context: context,
      builder: (dialogContext) => _MistDialog(
        name: luxClean((item['title'] as Map)[widget.languageCode].toString()),
        image: item['image'] as String,
        hint: _tr(
          'Frotte la brume pour découvrir ta destination',
          'Rub the mist away to discover your destination',
          'امسح الضباب لتكتشف وجهتك',
        ),
        onOpen: () {
          Navigator.of(dialogContext).pop();
          _navigateToPage(item['key'] as String);
        },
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
          'Write to your future self\u00A0: it opens when the place’s season arrives.',
          'اكتب لنفسك في المستقبل\u00A0: تُفتح عند حلول موسم المكان.',
        ),
        onTap: () => _openCapsules(allFav),
      ),
      _labTile(
        icon: Icons.sports_kabaddi_rounded,
        color: const Color(0xFFFF5C93),
        title: _tr('Duel des favoris', 'Favorites duel', 'مواجهة المفضلة'),
        desc: _tr(
          'Choisissez entre deux lieux : votre classement Elo se construit tout seul.',
          'Pick between two places\u00A0: your personal Elo ranking builds itself.',
          'اختر بين مكانين\u00A0: يُبنى ترتيبك الشخصي تلقائياً.',
        ),
        onTap: () => _openDuel(allFav),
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
            '4 outils pour mieux préparer vos escapades.',
            '4 tools to prepare your getaways.',
            '4 أدوات للتحضير لرحلاتك.',
          ),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.4),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, c) {
            final double w = (c.maxWidth - 8) / 2;
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (int i = 0; i < tiles.length; i++)
                  SizedBox(
                    width: w,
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
        errorBuilder: (context, error, stackTrace) {
          debugPrint('IMAGE INTROUVABLE : $path');
          return fallback;
        },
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
                        child: _buildStamp(_visited[key]!.last, animate: key == _stampedNow),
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
                    if (visited) ...[
                      const SizedBox(height: 5),
                      Text(
                        _tr(
                          'Visites (${_visited[key]!.length}) : ${_visitDatesLabel(key)}',
                          'Visits (${_visited[key]!.length})\u00A0: ${_visitDatesLabel(key)}',
                          'الزيارات (${_visited[key]!.length}) : ${_visitDatesLabel(key)}',
                        ),
                        softWrap: true,
                        style: const TextStyle(
                          color: Color(0xFFE88B91),
                          fontSize: 10.5,
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Align(
                        alignment: isRtl ? Alignment.centerRight : Alignment.centerLeft,
                        child: TextButton.icon(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                            minimumSize: const Size(0, 28),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: const Color(0xFFFF9AA0),
                          ),
                          onPressed: () => _showVisitHistoryDialog(key, title),
                          icon: const Icon(Icons.edit_calendar_rounded, size: 14),
                          label: Text(
                            _tr('Gérer / retirer une date', 'Manage / remove a date', 'إدارة / حذف تاريخ'),
                            style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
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
                        ? _tr('Ajouter une nouvelle date de visite', 'Add another visit date', 'إضافة تاريخ زيارة جديد')
                        : _tr('Enregistrer ma visite', 'Record my visit', 'تسجيل زيارتي'),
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
                if (allFav.isEmpty) ...[
                  _buildEmpty(isRtl, emptyText),
                  const SizedBox(height: 24),
                  _buildLab(allFav),
                  const SizedBox(height: 24),
                ]
                else ...[
                  _buildMistButton(allFav),
                  const SizedBox(height: 16),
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
                    ? _tr('Ta prochaine escapade !', 'Your next getaway\u00A0!', 'وجهتك القادمة\u00A0!')
                    : _tr('Le destin choisit', 'Destiny is choosing', 'القدر يختار'),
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
  final String fr = m['fr'] ?? '';
  const Map<String, String> enRegions = {
    'Île-de-France': 'Paris Region',
    'Centre-Val de Loire': 'Centre-Val de Loire',
    'Roussillon, Provence': 'Roussillon, Provence',
    'Pyrénées-Orientales': 'Eastern Pyrenees',
    'Aveyron': 'Aveyron',
    'Moselle': 'Moselle',
    'Crozon, Bretagne': 'Crozon, Brittany',
    'Haute-Savoie': 'Upper Savoy',
    'Jura': 'Jura',
    'Auvergne': 'Auvergne',
    'Hautes-Alpes': 'High Alps',
    'Mercantour': 'Mercantour',
    "Bassin d'Arcachon": 'Arcachon Bay',
    "Provence-Alpes-Côte d'Azur": 'Provence-Alpes-Côte d’Azur',
    'Haute-Saône': 'Haute-Saône',
    'Paris': 'Paris',
    'Drôme': 'Drôme',
    'Seine-et-Marne': 'Seine-et-Marne',
    'Alsace': 'Alsace',
    'Normandie': 'Normandy',
    'Bretagne': 'Brittany',
    'Lot': 'Lot',
    'Massif Central': 'Massif Central',
    'Gard, Occitanie': 'Gard, Occitania',
    'Camargue': 'Camargue',
    'Marseille': 'Marseille',
    'Cassis': 'Cassis',
    'Corse': 'Corsica',
    'Oise, Hauts-de-France': 'Oise, Northern France',
    'Auvergne-Rhône-Alpes': 'Auvergne-Rhône-Alpes',
    'Ariège, Occitanie': 'Ariège, Occitania',
    'Val-de-Marne': 'Val-de-Marne',
    'Lozère, Occitanie': 'Lozère, Occitania',
    'Bouches-du-Rhône / Gard': 'Bouches-du-Rhône / Gard',
    'Côtes-d’Armor, Bretagne': 'Côtes-d’Armor, Brittany',
    'Var, Provence': 'Var, Provence',
    'Bouches-du-Rhône': 'Bouches-du-Rhône',
    'Ardèche': 'Ardèche',
    'Corse-du-Sud': 'Southern Corsica',
    'Le Havre, Normandie': 'Le Havre, Normandy',
    'Pas-de-Calais': 'Pas-de-Calais',
    'Somme': 'Somme',
    'Aisne': 'Aisne',
    'Guadeloupe': 'Guadeloupe',
    'Martinique': 'Martinique',
    'La Réunion': 'Réunion Island',
    'Nouvelle-Calédonie': 'New Caledonia',
  };
  const Map<String, String> arRegions = {
    'Île-de-France': 'إيل دو فرانس',
    'Centre-Val de Loire': 'سانتر فال دو لوار',
    'Roussillon, Provence': 'روسيون، بروفانس',
    'Pyrénées-Orientales': 'البرانس الشرقية',
    'Aveyron': 'أفيرون',
    'Moselle': 'موزيل',
    'Crozon, Bretagne': 'كروزون، بريتاني',
    'Haute-Savoie': 'سافوا العليا',
    'Jura': 'جورا',
    'Auvergne': 'أوفيرني',
    'Hautes-Alpes': 'الألب العليا',
    'Mercantour': 'ميركانتور',
    "Bassin d'Arcachon": 'خليج أركاشون',
    "Provence-Alpes-Côte d'Azur": 'بروفانس ألب كوت دازور',
    'Haute-Saône': 'هوت سون',
    'Paris': 'باريس',
    'Drôme': 'دروم',
    'Seine-et-Marne': 'سين ومارن',
    'Alsace': 'الألزاس',
    'Normandie': 'نورماندي',
    'Bretagne': 'بريتاني',
    'Lot': 'لو',
    'Massif Central': 'الكتلة الوسطى',
    'Gard, Occitanie': 'غار، أوكسيتانيا',
    'Camargue': 'كامارغ',
    'Marseille': 'مارسيليا',
    'Cassis': 'كاسيس',
    'Corse': 'كورسيكا',
    'Oise, Hauts-de-France': 'واز، شمال فرنسا',
    'Auvergne-Rhône-Alpes': 'أوفيرني رون ألب',
    'Ariège, Occitanie': 'أرييج، أوكسيتانيا',
    'Val-de-Marne': 'فال دو مارن',
    'Lozère, Occitanie': 'لوزير، أوكسيتانيا',
    'Bouches-du-Rhône / Gard': 'بوش دو رون / غار',
    'Côtes-d’Armor, Bretagne': 'كوت دارمور، بريتاني',
    'Var, Provence': 'فار، بروفانس',
    'Bouches-du-Rhône': 'بوش دو رون',
    'Ardèche': 'أرديش',
    'Corse-du-Sud': 'كورسيكا الجنوبية',
    'Le Havre, Normandie': 'لوهافر، نورماندي',
    'Pas-de-Calais': 'با دو كاليه',
    'Somme': 'سوم',
    'Aisne': 'إين',
    'Guadeloupe': 'غوادلوب',
    'Martinique': 'مارتينيك',
    'La Réunion': 'ريونيون',
    'Nouvelle-Calédonie': 'كاليدونيا الجديدة',
  };
  if (lang == 'en') return enRegions[fr] ?? m['en'] ?? fr;
  if (lang == 'ar') return arRegions[fr] ?? m['ar'] ?? fr;
  return fr;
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
          // U+2060 : interdit de couper la ligne après un trait d'union.
          text.replaceAll('-', '-\u2060'),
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
  final String intro;
  final List<Widget> children;

  const _SheetShell({
    required this.languageCode,
    required this.themeColor,
    required this.icon,
    required this.title,
    required this.intro,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final bool isRtl = languageCode == 'ar';
    final MediaQueryData media = MediaQuery.of(context);
    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: ModernTheme.background,
        body: LuxBackdrop(
          color: themeColor,
          // Un seul défilement : retour, en-tête et contenu montent ensemble.
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              20,
              media.padding.top + 12,
              20,
              media.padding.bottom + 40,
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: LuxPress(
                        onTap: () => Navigator.pop(context),
                        child: LuxGlass(
                          radius: 22,
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          child: Icon(
                            isRtl
                                ? Icons.arrow_forward_ios_rounded
                                : Icons.arrow_back_ios_new_rounded,
                            textDirection: TextDirection.ltr,
                            color: ModernTheme.textLight,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _header(isRtl),
                    const SizedBox(height: 24),
                    ...children,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(bool isRtl) {
    return LuxGlass(
      radius: 32,
      padding: const EdgeInsets.all(24),
      borderOpacity: 0.14,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [themeColor.withOpacity(0.26), themeColor.withOpacity(0.04)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: luxGradient(themeColor),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 18),
          _WholeWordText(
            title,
            style: luxDisplay(32, rtl: isRtl, height: 1.1, letterSpacing: -0.8),
          ),
          const SizedBox(height: 8),
          Text(
            intro,
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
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
              'Destroy this sealed capsule\u00A0? Its message will be lost.',
              'هل تريد إتلاف هذه الكبسولة المختومة\u00A0؟ ستفقد رسالتها.',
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
      status = _tr('Elle est prête à s’ouvrir !', 'It is ready to open\u00A0!', 'إنها جاهزة للفتح\u00A0!');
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
      intro: _tr(
        'Écrivez à votre futur vous. Le message reste scellé jusqu’à l’ouverture de la meilleure saison du lieu, puis il s’ouvre.',
        'Write to your future self. The message stays sealed until the best season of the place begins, then it opens.',
        'اكتب لنفسك في المستقبل. تبقى الرسالة مختومة حتى يبدأ أفضل موسم للمكان، ثم تُفتح.',
      ),
      children: _loading
          ? [Center(child: CircularProgressIndicator(color: widget.themeColor))]
          : [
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
                  'What do you want to tell your future self\u00A0?',
                  'ماذا تريد أن تقول لنفسك في المستقبل\u00A0؟',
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
                    'Quand tu liras ceci, j’espère que',
                    'When you read this, I hope that',
                    'عندما تقرأ هذا، آمل أن',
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
                _tr('S’ouvrira…', 'Opens…', 'ستُفتح'),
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
  Map<String, int> _wins = {};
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
    final Map<String, int> wins = {};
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
          final dynamic w = d['wins'];
          if (w is Map) {
            w.forEach((k, v) {
              final int? count = int.tryParse(v.toString());
              if (count != null) wins[k.toString()] = count;
            });
          }
          duels = int.tryParse(d['duels'].toString()) ?? 0;
        }
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _elo = elo;
      _wins = wins;
      _duels = duels;
      _loading = false;
    });
    _nextPair();
  }

  Future<void> _save() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_elo', jsonEncode(<String, dynamic>{'elo': _elo, 'wins': _wins, 'duels': _duels}));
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
      _wins[winner] = (_wins[winner] ?? 0) + 1;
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
      _wins = {};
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
        scale: chosen ? 1.035 : (lost ? 0.96 : 1.0),
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutBack,
        child: AnimatedOpacity(
          opacity: lost ? 0.48 : 1.0,
          duration: const Duration(milliseconds: 220),
          child: LuxPress(
            onTap: _picked == null ? () => _vote(key, otherKey) : null,
            child: LayoutBuilder(
              builder: (context, c) {
                final double imageWidth = c.maxWidth;
                return Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: chosen
                          ? [widget.themeColor.withOpacity(0.30), const Color(0xFF202238)]
                          : [Colors.white.withOpacity(0.12), const Color(0xFF171827)],
                    ),
                    border: Border.all(
                      color: chosen ? widget.themeColor : Colors.white.withOpacity(0.16),
                      width: chosen ? 2.2 : 1.0,
                    ),
                    boxShadow: chosen
                        ? [BoxShadow(color: widget.themeColor.withOpacity(0.32), blurRadius: 22, offset: const Offset(0, 8))]
                        : [BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 12, offset: const Offset(0, 6))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 142,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            widget.imageBuilder(item['image'].toString(), imageWidth),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.black.withOpacity(0.02), Colors.black.withOpacity(0.62)],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.38),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.white.withOpacity(0.22)),
                                ),
                                child: Text(
                                  chosen ? _tr('Votre choix', 'Your pick', 'اختيارك') : _tr('Choisir', 'Choose', 'اختر'),
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900),
                                ),
                              ),
                            ),
                            if (chosen)
                              const Positioned(
                                top: 9, right: 9,
                                child: CircleAvatar(radius: 13, backgroundColor: Color(0xFF35B88A), child: Icon(Icons.check_rounded, color: Colors.white, size: 17)),
                              ),
                            Positioned(
                              left: 10, right: 10, bottom: 10,
                              child: _WholeWordText(
                                _itemTitle(item, widget.languageCode),
                                textAlign: TextAlign.start,
                                style: luxDisplay(15, rtl: isRtl, height: 1.12, letterSpacing: -0.15),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(11, 10, 11, 12),
                        child: Column(
                          children: [
                            _WholeWordText(
                              _itemSubtitle(item, widget.languageCode),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5, fontWeight: FontWeight.w600, height: 1.25),
                            ),
                            const SizedBox(height: 9),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 9),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: chosen ? widget.themeColor.withOpacity(0.25) : Colors.white.withOpacity(0.07),
                                border: Border.all(color: chosen ? widget.themeColor.withOpacity(0.7) : Colors.white.withOpacity(0.10)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(chosen ? Icons.check_circle_rounded : Icons.touch_app_rounded, size: 15, color: chosen ? widget.themeColor : Colors.white70),
                                  const SizedBox(width: 5),
                                  Flexible(child: Text(chosen ? _tr('Sélectionné', 'Selected', 'تم الاختيار') : _tr('Je préfère ce lieu', 'I prefer this place', 'أفضل هذا المكان'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800))),
                                ],
                              ),
                            ),
                          ],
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
          _tr('Quel lieu préférez-vous ?', 'Which place do you prefer\u00A0?', 'أي مكان تفضّل\u00A0؟'),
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
        const SizedBox(height: 6),
        Text(
          _tr('Score de départ : chaque lieu commence à égalité. Vos choix déterminent ensuite le classement.', 'Starting score\u00A0: every place begins equally. Your choices shape the ranking.', 'نقطة البداية\u00A0: تبدأ جميع الأماكن بالتساوي، واختياراتك تحدد الترتيب.'),
          style: const TextStyle(
            color: ModernTheme.textMuted,
            fontSize: 12,
            height: 1.4,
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _tr('Rang ${i + 1}', 'Rank ${i + 1}', 'المرتبة ${i + 1}'),
                        style: const TextStyle(
                          color: ModernTheme.textLight,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _tr('${_wins[keys[i]] ?? 0} victoire(s)', '${_wins[keys[i]] ?? 0} win(s)', '${_wins[keys[i]] ?? 0} فوز'),
                        style: const TextStyle(
                          color: ModernTheme.textMuted,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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
      intro: _tr(
        'Choisissez entre deux lieux : votre classement se construit tout seul.',
        'Pick between two places\u00A0: your ranking builds itself.',
        'اختر بين مكانين\u00A0: يُبنى ترتيبك تلقائياً.',
      ),
      children: _loading
          ? [Center(child: CircularProgressIndicator(color: widget.themeColor))]
          : [
        Column(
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
      ],
    );
  }
}

// ============================================================================
//  NOUVEAUTÉ 3 : ADN DE VOYAGEUR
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
      intro: _tr(
        'Votre profil, calculé depuis vos favoris, et les lieux faits pour vous.',
        'Your profile from your favorites, plus places made for you.',
        'ملفك من مفضلتك، وأماكن صُنعت لك.',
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
//  NOUVEAUTÉ 4 : HEURE DORÉE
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
              width: 32,
              height: 32,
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
            'It is golden hour right now at this place. Grab your camera\u00A0!',
            'إنها الساعة الذهبية الآن في هذا المكان. أخرج الكاميرا\u00A0!',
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
      intro: _tr(
        'La meilleure lumière pour photographier, calculée sur place pour chacun de vos favoris.',
        'The best light for photos, computed on the spot for each of your favorites.',
        'أفضل إضاءة للتصوير، محسوبة في المكان نفسه لكل مفضلة لديك.',
      ),
      children: [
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

// ----------------------------------------------------------------------------
//  Brume mystère : on frotte du doigt pour découvrir la photo.
// ----------------------------------------------------------------------------
class _MistDialog extends StatefulWidget {
  final String name;
  final String image;
  final String hint;
  final VoidCallback onOpen;

  const _MistDialog({required this.name, required this.image, required this.hint, required this.onOpen});

  @override
  State<_MistDialog> createState() => _MistDialogState();
}

class _MistDialogState extends State<_MistDialog> {
  static const double _radius = 30;
  final List<List<Offset>> _strokes = [];
  final Set<int> _cleared = {}; // cases dégagées d'une grille 10 × 10
  bool _done = false;

  void _rub(Offset p, Size size, {required bool start}) {
    if (_done) return;
    final Offset from = start || _strokes.isEmpty ? p : _strokes.last.last;
    setState(() {
      if (start || _strokes.isEmpty) _strokes.add([]);
      _strokes.last.add(p);
      final int steps = 1 + (p - from).distance ~/ (_radius / 2);
      for (int s = 0; s <= steps; s++) {
        final Offset q = Offset.lerp(from, p, s / steps)!;
        for (int c = 0; c < 100; c++) {
          final Offset center = Offset((c % 10 + 0.5) * size.width / 10, (c ~/ 10 + 0.5) * size.height / 10);
          if ((center - q).distance <= _radius) _cleared.add(c);
        }
      }
      // Plus de la moitié dégagée : la brume disparaît.
      if (_cleared.length >= 55) {
        _done = true;
        HapticFeedback.heavyImpact();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ModernTheme.surfaceCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _WholeWordText(
              _done ? widget.name : widget.hint,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFFF4E3A8), fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: AspectRatio(
                aspectRatio: 0.82,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final Size size = box.biggest;
                      return Listener(
                        onPointerDown: (e) => _rub(e.localPosition, size, start: true),
                        onPointerMove: (e) => _rub(e.localPosition, size, start: false),
                        child: GestureDetector(
                          onTap: _done ? widget.onOpen : null,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                widget.image,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) => const Icon(
                                    Icons.image_not_supported_rounded, color: ModernTheme.textMuted),
                              ),
                              IgnorePointer(
                                child: AnimatedOpacity(
                                  opacity: _done ? 0 : 1,
                                  duration: const Duration(milliseconds: 600),
                                  child: CustomPaint(painter: _MistPainter(_strokes, _radius)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MistPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final double radius;

  const _MistPainter(this.strokes, this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFC0CED2));
    final Paint eraser = Paint()
      ..blendMode = BlendMode.dstOut
      ..color = const Color(0xFF000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    for (final List<Offset> stroke in strokes) {
      canvas.drawCircle(stroke.first, radius, eraser);
      final Path path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final Offset p in stroke.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..blendMode = BlendMode.dstOut
          ..color = const Color(0xFF000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10)
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 2
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MistPainter old) => true;
}