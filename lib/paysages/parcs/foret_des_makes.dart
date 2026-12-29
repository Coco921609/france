import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ForetDesMakesPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ForetDesMakesPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF2E6B4A),
  });

  @override
  State<ForetDesMakesPage> createState() => _ForetDesMakesPageState();
}

class _ForetDesMakesPageState extends State<ForetDesMakesPage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant ForetDesMakesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.themeColor != widget.themeColor) {
      setState(() {
        _currentColor = widget.themeColor;
      });
    }
  }

  void _toggleLanguage() {
    setState(() {
      if (_currentLanguageCode == 'fr') {
        _currentLanguageCode = 'en';
      } else if (_currentLanguageCode == 'en') {
        _currentLanguageCode = 'ar';
      } else {
        _currentLanguageCode = 'fr';
      }
    });
  }

  List<Map<String, dynamic>> _generateDynamicMonths(String lang) {
    final List<Map<String, Color>> baseSeasonData = [
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Janvier
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.orange},       // Février
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Mars
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Avril
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Mai
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Juin
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},       // Juillet
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Août
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Septembre
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Octobre
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.red},       // Novembre
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Décembre
    ];

    final List<String> monthNamesAr = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];

    final List<String> monthNamesEn = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    final List<String> monthNamesFr = [
      'Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin',
      'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre'
    ];

    List<String> currentNames = monthNamesFr;
    if (lang == 'ar') {
      currentNames = monthNamesAr;
    } else if (lang == 'en') {
      currentNames = monthNamesEn;
    }

    return List.generate(12, (index) {
      return {
        'nom': currentNames[index],
        'top': baseSeasonData[index]['top']!,
        'mid': baseSeasonData[index]['mid']!,
        'bot': baseSeasonData[index]['bot']!,
      };
    });
  }

  Map<String, dynamic> _getLocalizedData() {
    if (_currentLanguageCode == 'ar') {
      return {
        'title': 'غابة ماك 🌲',
        'pageTitle': 'غابة ماك : غابة مراقبة النجوم في ريونيون',
        'introTitle': '🇫🇷 الغابة التي تراقب النجوم',
        'introText': 'تقع على ارتفاع يتراوح بين 900 و1000 متر فوق قرية ليه ماك، وتضم هذه الغابة من أشجار التمارين والأرز الياباني المرصد الفلكي الوحيد في ريونيون وفي الأقاليم الفرنسية ما وراء البحار.',
        'translationsTitle': 'تشابه ومنطقة',
        'translations': [
          ['ليه ماك، بلدية سان لوي، ريونيون', 'يذكّر بغابات المرتفعات في الجزيرة'],
          ['ارتفاع يقارب 900-1000 متر', 'قرية إبداعية مصنّفة لسحرها المعماري'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['🌤️ الشتاء الجنوبي (مايو إلى نوفمبر)', 'سماء صافية وهواء جاف، مثالي للمشي ومراقبة النجوم'],
          ['🌧️ الصيف الجنوبي (ديسمبر إلى أبريل)', 'حر رطب وأمطار متكررة ورؤية مسائية محدودة'],
          ['🦉 أمسيات صافية', 'الليالي الخالية من القمر هي الأفضل للمرصد'],
          ['🌿 طوال السنة', 'مسارات مظللة ممتعة حتى في منتصف النهار'],
        ],
        'horairesTitle': '⏰ التصوير والمواعيد',
        'momentHeader': 'اللحظة',
        'horaires': [
          ['🌅 شروق الشمس', 'ضباب خفيف بين أشجار الأرز وضوء ناعم مُصفّى'],
          ['🌇 غروب الشمس', 'سماء صافية غالبًا تبشّر بليلة مراقبة جيدة'],
          ['📸 الكاميرا', 'يقدّم مسار التمارين مناظر جميلة لجذوع الأشجار الملتوية'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات أساسية',
        'infos': [
          [Icons.star_outline, "المرصد الفلكي الوحيد في ريونيون وفي الأقاليم الفرنسية ما وراء البحار"],
          [Icons.pets_outlined, "موطن طائر البابانغ، الجارح الوحيد المستوطن في الجزيرة"],
          [Icons.hiking, "مسار التمارين ومسارات غابات مرقّمة بصعوبة متوسطة"],
          [Icons.location_city_outlined, "قرية ليه ماك مصنّفة ضمن «القرى الإبداعية»"],
          [Icons.nightlight_outlined, "تلوث ضوئي منخفض جدًا، مثالي لمراقبة النجوم"],
        ],
        'bestMonthsTitle': 'تقويم الإقبال والمواسم',
        'periodStart': 'بداية الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'نهاية الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ تنبيه : تحقق من مستوى الإقبال الفعلي والطقس من أجل سلامتك.',
        'legendeVert': '🟢 أخضر : فترة مثالية (هادئة وطقس لطيف)',
        'legendeOrange': '🟠 إقبال متوسط (فترة انتقالية)',
        'legendeRouge': '🔴 إقبال كبير / ذروة الزوار (خاصة في الصيف)',
        'legendeGris': '⚪ موسم منخفض / طقس بارد / الشتاء',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه : تحقق من الطقس وشروط الوصول قبل زيارة الموقع.',
        'histoireLabel': 'التاريخ والسرد المفصل',
        'saviezVousLabel': 'هل تعلم ؟',
        'photoAstuceLabel': '📸 نصيحة تصوير',
        'similarPlacesTitle': '🌍 أماكن مشابهة في الخارج (خارج فرنسا)',
        'similarPlaces': [
          ['مرصد موانا كيا (هاواي، الولايات المتحدة) 🇺🇸', 'موقع مرتفع آخر يشتهر بصفاء سمائه الليلية.'],
          ['غابة مونتيفيردي السحابية (كوستاريكا) 🇨🇷', 'غابة مرتفعة استوائية بتنوع بيولوجي مماثل.'],
          ['متنزه غاراخوناي الوطني (جزر الكناري، إسبانيا) 🇪🇸', 'غابة غار محفوظة على جزيرة بركانية.'],
        ],
        'altInfo': {
          'titre': 'غابة ماك',
          'titreAffichage': 'غابة ماك - غابة مراقبة النجوم في ريونيون',
          'image': 'assets/images/foret_des_makes/2.webp',
          'typeAcces': 'غابة أميرية / المتنزه الوطني لريونيون',
          'histoire': 'زُرعت غابة ماك بشكل أساسي بأشجار التمارين الجبلية والأرز الياباني، وتمتد على سفوح جبل مايدو فوق قرية ليه ماك الإبداعية. جعل ارتفاعها وصفاء سمائها الاستثنائي منها، في سبعينيات القرن الماضي، الموقع المختار لإقامة المرصد الفلكي الوحيد في الجزيرة وفي الأقاليم الفرنسية ما وراء البحار، وهو اليوم مفتوح للزوار خلال أمسيات المراقبة.',
          'saviezVous': 'هل تعلم أن الغابة تؤوي طائر البابانغ، الجارح الوحيد المستوطن في ريونيون، والمهدد اليوم بالانقراض.',
          'photoAstuce': 'عد بعد حلول الظلام : تكشف أمسيات المراقبة في المرصد عن سماء مرصّعة بالنجوم بشكل استثنائي، نادر قرب الأماكن المأهولة.',
          'photosVerticales': [
            'assets/images/foret_des_makes/1.webp',
            'assets/images/foret_des_makes/2.webp',
            'assets/images/foret_des_makes/3.jpg',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Makes Forest 🌲',
        'pageTitle': 'Makes Forest : Réunion\'s stargazing forest',
        'introTitle': '🇫🇷 The forest that watches the stars',
        'introText': 'Perched around 900-1,000 metres above the village of Les Makes, this forest of tamarind and Japanese cedar trees is home to the only astronomical observatory in Réunion and in the French overseas territories.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Les Makes, Saint-Louis municipality, Réunion', 'A taste of the island\'s highland forests'],
          ['Altitude of roughly 900-1,000 m', 'A creole village noted for its architectural charm'],
        ],
        'saisonsTitle': '📅 Best seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Mood & Tips',
        'saisons': [
          ['🌤️ Austral winter (May to November)', 'Clear skies and dry air, ideal for hiking and stargazing'],
          ['🌧️ Austral summer (December to April)', 'Humid heat, frequent showers and reduced evening visibility'],
          ['🦉 Clear evenings', 'Moonless nights are best for the observatory'],
          ['🌿 Year-round', 'Shaded trails stay pleasant even at midday'],
        ],
        'horairesTitle': '⏰ Photography & timing',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Sunrise', 'Light mist among the cedars, soft filtered light'],
          ['🌇 Sunset', 'Often clear skies promising a good night for stargazing'],
          ['📸 Camera', 'The Tamarins trail offers striking views of gnarled trunks'],
        ],
        'galerieTitle': '📸 Gallery',
        'infosTitle': '📋 Good to know',
        'infos': [
          [Icons.star_outline, "The only astronomical observatory in Réunion and the French overseas territories"],
          [Icons.pets_outlined, "Home to the Réunion harrier, the island\'s only endemic bird of prey"],
          [Icons.hiking, "The Tamarins trail and marked forest paths of moderate difficulty"],
          [Icons.location_city_outlined, "Les Makes village is labelled a \'Village Créole\'"],
          [Icons.nightlight_outlined, "Very low light pollution, ideal for stargazing"],
        ],
        'bestMonthsTitle': 'Crowd & seasonality calendar',
        'periodStart': 'Start of month',
        'periodMid': 'Mid-month',
        'periodEnd': 'End of month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Note : Check real-time crowd levels and weather for your safety.',
        'legendeVert': '🟢 Green : Ideal period (quiet, pleasant weather)',
        'legendeOrange': '🟠 Moderate crowds (transition period)',
        'legendeRouge': '🔴 Heavy crowds / Peak visitors (especially summer)',
        'legendeGris': '⚪ Low season / Cool weather / Winter',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Note : Check the weather and access conditions before visiting the site.',
        'histoireLabel': 'History and detailed account',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo tip',
        'similarPlacesTitle': '🌍 Similar places abroad (Outside France)',
        'similarPlaces': [
          ['Mauna Kea Observatory (Hawaii, USA) 🇺🇸', 'Another high-altitude site famed for its exceptionally clear night sky.'],
          ['Monteverde Cloud Forest (Costa Rica) 🇨🇷', 'A tropical highland forest with comparable biodiversity.'],
          ['Garajonay National Park (Canary Islands, Spain) 🇪🇸', 'A preserved laurel forest on a volcanic island.'],
        ],
        'altInfo': {
          'titre': 'Forêt des Makes',
          'titreAffichage': 'Forêt des Makes - Réunion\'s stargazing forest',
          'image': 'assets/images/foret_des_makes/2.webp',
          'typeAcces': 'State forest / Réunion National Park',
          'histoire': 'Planted largely with highland tamarind trees and Japanese cedars, the Forêt des Makes spreads across the foothills of the Maïdo, above the creole village of Les Makes. Its altitude and remarkably clear sky made it, in the 1970s, the chosen site for the only astronomical observatory in the island and in France\'s overseas departments, now open to visitors for evening observation sessions.',
          'saviezVous': 'Did you know the forest shelters the Réunion harrier, the island\'s only endemic bird of prey, now an endangered species.',
          'photoAstuce': 'Come back after dark : the observatory\'s evening sessions reveal an exceptional starry sky, rare so close to inhabited land.',
          'photosVerticales': [
            'assets/images/foret_des_makes/1.webp',
            'assets/images/foret_des_makes/2.webp',
            'assets/images/foret_des_makes/3.jpg',
          ]
        }
      };
    } else {
      return {
        'title': 'Forêt des Makes 🌲',
        'pageTitle': 'Forêt des Makes : la forêt-observatoire de La Réunion',
        'introTitle': '🇫🇷 La forêt qui regarde les étoiles',
        'introText': 'Perchée vers 900-1 000 mètres d\'altitude au-dessus du village des Makes, cette forêt de tamarins et de cryptomérias abrite le seul observatoire astronomique de La Réunion et des Outre-mer français.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Les Makes, commune de Saint-Louis, La Réunion', 'Un air des forêts d\'altitude des hauts de l\'île'],
          ['Altitude d\'environ 900-1 000 m', 'Village créole classé pour son charme architectural'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['🌤️ Hiver austral (mai à novembre)', 'Ciel dégagé, air sec, idéal pour la randonnée et l\'observation du ciel'],
          ['🌧️ Été austral (décembre à avril)', 'Chaleur humide, averses fréquentes et visibilité réduite en soirée'],
          ['🦉 Soirées claires', 'Les nuits sans lune sont les meilleures pour l\'observatoire'],
          ['🌿 Toute l\'année', 'Sentiers ombragés agréables même en pleine journée'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Brume légère entre les cryptomérias, lumière douce et filtrée'],
          ['🌇 Coucher du soleil', 'Ciel souvent dégagé annonçant une belle nuit d\'observation'],
          ['📸 Appareil photo', 'Le sentier des Tamarins offre de belles perspectives sur les troncs tourmentés'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.star_outline, "Seul observatoire astronomique de La Réunion et des Outre-mer français"],
          [Icons.pets_outlined, "Habitat du papangue, unique rapace endémique de l\'île"],
          [Icons.hiking, "Sentier des Tamarins et parcours forestiers balisés de difficulté modérée"],
          [Icons.location_city_outlined, "Village des Makes labellisé « Village Créole »"],
          [Icons.nightlight_outlined, "Très faible pollution lumineuse, propice à l\'observation des étoiles"],
        ],
        'bestMonthsTitle': 'Calendrier d\'affluence et de saisonnalité',
        'periodStart': 'Début de mois',
        'periodMid': 'Milieu de mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Attention : Vérifiez l\'affluence réelle et la météo pour votre sécurité.',
        'legendeVert': '🟢 Vert : Période idéale (tranquille, météo agréable)',
        'legendeOrange': '🟠 Affluence modérée (période de transition)',
        'legendeRouge': '🔴 Forte affluence / Pic de visiteurs (notamment l\'été)',
        'legendeGris': '⚪ Basse saison / Météo fraîche / Hiver',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Vérifiez la météo ainsi que les conditions d\'accès avant de visiter le site.',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'similarPlacesTitle': '🌍 Endroits similaires à l\'étranger (Hors de France)',
        'similarPlaces': [
          ['Observatoire du Mauna Kea (Hawaï, États-Unis) 🇺🇸', 'Autre site d\'altitude réputé pour la pureté de son ciel nocturne.'],
          ['Forêts de nuages de Monteverde (Costa Rica) 🇨🇷', 'Forêt d\'altitude tropicale à la biodiversité comparable.'],
          ['Parc national de Garajonay (Canaries, Espagne) 🇪🇸', 'Forêt laurifère préservée sur une île volcanique.'],
        ],
        'altInfo': {
          'titre': 'Forêt des Makes',
          'titreAffichage': 'Forêt des Makes - La forêt-observatoire de La Réunion',
          'image': 'assets/images/foret_des_makes/2.webp',
          'typeAcces': 'Forêt domaniale / Parc national de La Réunion',
          'histoire': 'Plantée notamment de tamarins des hauts et de cryptomérias importés du Japon, la forêt des Makes s\'étend sur les contreforts du Maïdo, au-dessus du village créole des Makes. Son altitude et son ciel particulièrement pur en ont fait, dans les années 1970, le site choisi pour installer le seul observatoire astronomique de l\'île et des départements d\'Outre-mer français, aujourd\'hui ouvert aux visiteurs lors de soirées d\'observation.',
          'saviezVous': 'Saviez-vous que la forêt abrite le papangue, le seul rapace endémique de La Réunion, aujourd\'hui menacé.',
          'photoAstuce': 'Revenez à la nuit tombée : les soirées d\'observation à l\'observatoire offrent un ciel étoilé exceptionnel, rare en milieu habité.',
          'photosVerticales': [
            'assets/images/foret_des_makes/1.webp',
            'assets/images/foret_des_makes/2.webp',
            'assets/images/foret_des_makes/3.jpg',
          ]
        }
      };
    }
  }

  Future<void> _openMap(String query) async {
    final encodedQuery = Uri.encodeComponent(query);
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$encodedQuery');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildGalleryImage(String imagePath) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      width: double.infinity,
      height: 380,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFF1E2029),
            child: const Center(
              child: Icon(Icons.image_not_supported, color: Colors.white54, size: 40),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _currentLanguageCode == 'ar';
    final data = _getLocalizedData();
    final months = data['months'] as List;
    final altInfo = data['altInfo'] as Map<String, dynamic>;
    final translationsList = data['translations'] as List;
    final photosVerticales = altInfo['photosVerticales'] as List;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0C10),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // EN-TÊTE AVEC BOUTON INTERNATIONAL (SANS FAVORIS)[cite: 12]
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                isRtl ? Icons.arrow_forward_ios : Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                data['pageTitle'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: _toggleLanguage,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _currentColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _currentColor.withOpacity(0.4)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.language, color: _currentColor, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                _currentLanguageCode.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // IMAGE PRINCIPALE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      altInfo['image'],
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 220,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2029),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: const Center(
                          child: Icon(Icons.image_not_supported, color: Colors.white54, size: 40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // AVERTISSEMENT MÉTÉO / INFO
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orangeAccent.withOpacity(0.3)),
                    ),
                    child: Text(
                      data['avertissementMeteo'],
                      style: const TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 1. TITRE & ACCÈS
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _currentColor.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          altInfo['titreAffichage'],
                          style: GoogleFonts.cinzel(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _currentColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            altInfo['typeAcces'],
                            style: TextStyle(
                              color: _currentColor,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 1. BIS - TRADUCTIONS / ANALOGIES
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['translationsTitle'],
                          style: TextStyle(
                            color: _currentColor,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...translationsList.map((tr) => _buildTranslationLine(tr[0], tr[1], _currentColor)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 2. INTRODUCTION & RÉALITÉ DU SITE
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['introTitle'],
                          style: GoogleFonts.montserrat(
                            color: _currentColor.withOpacity(0.9),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data['introText'],
                          style: GoogleFonts.montserrat(
                            color: const Color(0xFFB0B4C3),
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. HISTOIRE DÉTAILLÉE
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['histoireLabel'],
                          style: TextStyle(
                            color: _currentColor,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          altInfo['histoire'],
                          style: const TextStyle(
                            color: Color(0xFFB0B4C3),
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // BOUTON MAPS
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _currentColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () => _openMap(altInfo['titre']),
                      icon: const Icon(Icons.map, size: 18),
                      label: Text(
                        data['mapsLabel'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4. SAVIEZ-VOUS ?
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.amber.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.lightbulb, color: Colors.amber, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                data['saviezVousLabel'],
                                style: const TextStyle(
                                  color: Colors.amber,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          altInfo['saviezVous'],
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 5. ASTUCE PHOTO
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.camera_alt, color: Colors.blueAccent, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                data['photoAstuceLabel'],
                                style: const TextStyle(
                                  color: Colors.blueAccent,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          altInfo['photoAstuce'],
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 5. BIS - ENDROITS SIMILAIRES (HORS DE FRANCE)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.place, color: Colors.tealAccent, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                data['similarPlacesTitle'],
                                style: const TextStyle(
                                  color: Colors.tealAccent,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...((data['similarPlaces'] as List).map((place) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                place[0],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                place[1],
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 6. SAISONS RECOMMANDÉES (TABLEAU)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['saisonsTitle'],
                          style: GoogleFonts.cinzel(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Table(
                          border: TableBorder.all(color: Colors.white10, width: 1),
                          columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(2)},
                          children: [
                            _buildTableRow([data['saisonHeader'], data['conseilsHeader']], isHeader: true, hColor: _currentColor),
                            ...((data['saisons'] as List).map((s) => _buildTableRow([s[0], s[1]]))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 7. HORAIRES CONSEILLÉS (TABLEAU)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['horairesTitle'],
                          style: GoogleFonts.cinzel(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Table(
                          border: TableBorder.all(color: Colors.white10, width: 1),
                          columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(2)},
                          children: [
                            _buildTableRow([data['momentHeader'], data['conseilsHeader']], isHeader: true, hColor: _currentColor),
                            ...((data['horaires'] as List).map((h) => _buildTableRow([h[0], h[1]]))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 8. CALENDRIER D'AFFLUENCE ET DE SAISONNALITÉ
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['bestMonthsTitle'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...months.map((m) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0B0C10),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 80,
                                  child: Text(
                                    m['nom'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              data['periodStart'],
                                              style: const TextStyle(color: Colors.white54, fontSize: 9.5, height: 1.2),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                            ),
                                            const SizedBox(height: 4),
                                            Container(width: 16, height: 16, decoration: BoxDecoration(color: m['top'], shape: BoxShape.circle)),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              data['periodMid'],
                                              style: const TextStyle(color: Colors.white54, fontSize: 9.5, height: 1.2),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                            ),
                                            const SizedBox(height: 4),
                                            Container(width: 16, height: 16, decoration: BoxDecoration(color: m['mid'], shape: BoxShape.circle)),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              data['periodEnd'],
                                              style: const TextStyle(color: Colors.white54, fontSize: 9.5, height: 1.2),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.visible,
                                            ),
                                            const SizedBox(height: 4),
                                            Container(width: 16, height: 16, decoration: BoxDecoration(color: m['bot'], shape: BoxShape.circle)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 10),
                        Text(data['legendeNote'], style: const TextStyle(color: Colors.amberAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(data['legendeVert'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(data['legendeOrange'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(data['legendeRouge'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(data['legendeGris'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 9. INFOS PRATIQUES
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161821),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['infosTitle'],
                          style: GoogleFonts.cinzel(
                            color: _currentColor,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...((data['infos'] as List).map((info) => _buildTechRow(info[0], info[1], _currentColor))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 10. GALERIE PHOTOS VERTICALES
                  Column(
                    children: photosVerticales.map((p) => _buildGalleryImage(p)).toList(),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- MÉTHODES D'AIDE ---

  Widget _buildTranslationLine(String leftVal, String rightVal, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            leftVal,
            style: GoogleFonts.montserrat(color: color, fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.subdirectory_arrow_right, color: Colors.white24, size: 16),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  rightVal,
                  style: GoogleFonts.montserrat(color: Colors.white70, fontSize: 15),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false, Color? hColor}) {
    return TableRow(
      children: cells.map((cell) => Padding(
        padding: const EdgeInsets.all(12),
        child: Text(cell, style: GoogleFonts.montserrat(
          color: isHeader ? hColor : Colors.white70,
          fontSize: 12,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        )),
      )).toList(),
    );
  }

  Widget _buildTechRow(IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: color.withOpacity(0.7), size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(label, style: GoogleFonts.montserrat(color: Colors.white, fontSize: 13))),
        ],
      ),
    );
  }
}