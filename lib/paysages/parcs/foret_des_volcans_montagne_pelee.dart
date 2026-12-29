import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ForetDesVolcansMontagnePeleePage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ForetDesVolcansMontagnePeleePage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF8B4A3D),
  });

  @override
  State<ForetDesVolcansMontagnePeleePage> createState() => _ForetDesVolcansMontagnePeleePageState();
}

class _ForetDesVolcansMontagnePeleePageState extends State<ForetDesVolcansMontagnePeleePage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant ForetDesVolcansMontagnePeleePage oldWidget) {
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
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Janvier
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Février
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Mars
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Avril
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Mai
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},       // Juin
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Juillet
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Août
      {'top': Colors.red, 'mid': Colors.orange, 'bot': Colors.orange},       // Septembre
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Octobre
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Novembre
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Décembre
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
        'title': 'جبل بيليه 🌋',
        'pageTitle': 'جبل بيليه : غابة البراكين في مارتينيك',
        'introTitle': '🇫🇷 البركان الذي شكّل شمال مارتينيك',
        'introText': 'يرتفع جبل بيليه إلى 1397 مترًا، وهو أعلى نقطة في مارتينيك وأحد أشهر البراكين النشطة في الكاريبي، وتحيط به غابة استوائية كثيفة.',
        'translationsTitle': 'تشابه ومنطقة',
        'translations': [
          ['شمال مارتينيك، الكاريبي', 'يذكّر ببيتون دو لا فورنيز (ريونيون)'],
          ['بركان نشط، ارتفاع 1397 مترًا', 'مدرج في التراث العالمي لليونسكو منذ 2023'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['☀️ الموسم الجاف (كاريم)', 'مسارات سالكة ورؤية واضحة، أفضل فترة للتسلق'],
          ['🌧️ موسم الأمطار (هيفيرناج)', 'أمطار متكررة وخطر أعاصير وقمة غالبًا ما تغطيها الغيوم'],
          ['🌤️ الموسم الانتقالي', 'بديل جيد وأكثر هدوءًا'],
          ['🌫️ طوال السنة', 'تتغطى القمة بالغيوم غالبًا منذ الصباح، يُنصح بالانطلاق مبكرًا'],
        ],
        'horairesTitle': '⏰ التصوير والمواعيد',
        'momentHeader': 'اللحظة',
        'horaires': [
          ['🌅 شروق الشمس', 'أفضل فرصة لقمة صافية قبل تكوّن الغيوم'],
          ['🌇 غروب الشمس', 'ضوء منخفض فوق الفوهة وإطلالة على خليج سان بيار'],
          ['📸 الكاميرا', 'انطلق مبكرًا جدًا، فالقمة عادة ما تتغطى بالغيوم بعد الساعة التاسعة صباحًا'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات أساسية',
        'infos': [
          [Icons.terrain, "أعلى نقطة في مارتينيك بارتفاع 1397 مترًا"],
          [Icons.warning_amber_outlined, "بركان نشط يراقبه مرصد مارتينيك البركاني والزلزالي"],
          [Icons.hiking, "مسار تسلق كلاسيكي بطول 7 كم ذهابًا وإيابًا، نحو 4 ساعات"],
          [Icons.account_balance_outlined, "مدرج في التراث العالمي لليونسكو منذ 2023"],
          [Icons.history_edu_outlined, "ثوران عام 1902 الذي دمّر العاصمة القديمة سان بيار"],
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
          ['بيتون دو لا فورنيز (ريونيون) 🇷🇪', 'بركان فرنسي نشط في المحيط الهندي بسمات متشابهة.'],
          ['جبل بيناتوبو (الفلبين) 🇵🇭', 'بركان استوائي اشتهر بثورانه المدمر.'],
          ['بركان أرينال (كوستاريكا) 🇨🇷', 'مخروط بركاني تحيط به غابة استوائية كثيفة.'],
        ],
        'altInfo': {
          'titre': 'جبل بيليه',
          'titreAffichage': 'جبل بيليه - غابة البراكين في مارتينيك',
          'image': 'assets/images/foret_des_volcans_montagne_pelee/5.webp',
          'typeAcces': 'محمية طبيعية / المتنزه الطبيعي الجهوي لمارتينيك',
          'histoire': 'تشكّل جبل بيليه قبل نحو 500 ألف سنة، وهو بركان مخروطي نشط يطل على شمال مارتينيك. لا يزال ثورانه في 8 مايو 1902 الأكثر فتكًا في القرن العشرين، إذ محا مدينة سان بيار، التي كانت تُلقّب بـ«باريس الصغيرة للأنتيل»، في دقائق معدودة. يراقبه اليوم باستمرار مرصد مارتينيك البركاني والزلزالي، وأُدرج منذ 2023 مع قمم شمال الجزيرة في قائمة التراث العالمي لليونسكو.',
          'saviezVous': 'هل تعلم أن ثوران عام 1902 لم يُبقِ في المدينة سوى ناجٍ واحد، وهو سجين حمته جدران زنزانته السميكة.',
          'photoAstuce': 'انطلق قبل الفجر على أمل بلوغ القمة قبل تكوّن الغيوم، وهو أمر يحدث يوميًا تقريبًا في أواخر الصباح.',
          'photosVerticales': [
            'assets/images/foret_des_volcans_montagne_pelee/1.webp',
            'assets/images/foret_des_volcans_montagne_pelee/2.webp',
            'assets/images/foret_des_volcans_montagne_pelee/3.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/4.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/5.webp',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Mount Pelée 🌋',
        'pageTitle': 'Mount Pelée : Martinique\'s forest of volcanoes',
        'introTitle': '🇫🇷 The volcano that shaped northern Martinique',
        'introText': 'Rising to 1,397 metres, Mount Pelée is Martinique\'s highest point and one of the most famous active volcanoes in the Caribbean, wrapped in dense tropical forest.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Northern Martinique, Caribbean', 'A touch of Piton de la Fournaise (Réunion)'],
          ['Active volcano, 1,397 m high', 'UNESCO World Heritage listed since 2023'],
        ],
        'saisonsTitle': '📅 Best seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Mood & Tips',
        'saisons': [
          ['☀️ Dry season (Carême)', 'Clear trails and open views, the best window for the climb'],
          ['🌧️ Wet season (Hivernage)', 'Frequent rain, cyclone risk and a summit often lost in cloud'],
          ['🌤️ Shoulder season', 'A good, quieter alternative with fewer hikers'],
          ['🌫️ Year-round', 'The summit is often capped in cloud by mid-morning, so an early start helps'],
        ],
        'horairesTitle': '⏰ Photography & timing',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Sunrise', 'Best chance of a clear summit before the clouds build up'],
          ['🌇 Sunset', 'Low light over the caldera and a view across Saint-Pierre bay'],
          ['📸 Camera', 'Start very early, the peak usually clouds over after 9am'],
        ],
        'galerieTitle': '📸 Gallery',
        'infosTitle': '📋 Good to know',
        'infos': [
          [Icons.terrain, "Martinique\'s highest point at 1,397 metres"],
          [Icons.warning_amber_outlined, "Active volcano monitored by Martinique\'s Volcanological and Seismological Observatory"],
          [Icons.hiking, "Classic round trip of about 7 km, roughly 4 hours"],
          [Icons.account_balance_outlined, "UNESCO World Heritage listed since 2023"],
          [Icons.history_edu_outlined, "The 1902 eruption destroyed the former capital Saint-Pierre"],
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
          ['Piton de la Fournaise (Réunion) 🇷🇪', 'A French active volcano in the Indian Ocean with a similar silhouette.'],
          ['Mount Pinatubo (Philippines) 🇵🇭', 'A tropical volcano notorious for its devastating eruption.'],
          ['Arenal Volcano (Costa Rica) 🇨🇷', 'A volcanic cone surrounded by dense rainforest.'],
        ],
        'altInfo': {
          'titre': 'Mount Pelée',
          'titreAffichage': 'Mount Pelée - Martinique\'s forest of volcanoes',
          'image': 'assets/images/foret_des_volcans_montagne_pelee/5.webp',
          'typeAcces': 'Nature reserve / Martinique Regional Nature Park',
          'histoire': 'Formed around 500,000 years ago, Mount Pelée is an active stratovolcano overlooking northern Martinique. Its eruption on 8 May 1902 remains the deadliest of the 20th century, wiping out the town of Saint-Pierre, once nicknamed the \'Little Paris of the Antilles\', within minutes. Continuously monitored by Martinique\'s Volcanological and Seismological Observatory, it was listed, together with the island\'s northern peaks, as a UNESCO World Heritage site in 2023.',
          'saviezVous': 'Did you know the 1902 eruption left only one survivor in town, a prisoner shielded by the thick walls of his cell.',
          'photoAstuce': 'Leave before dawn to reach the summit before the clouds roll in, which happens almost every day by late morning.',
          'photosVerticales': [
            'assets/images/foret_des_volcans_montagne_pelee/1.webp',
            'assets/images/foret_des_volcans_montagne_pelee/2.webp',
            'assets/images/foret_des_volcans_montagne_pelee/3.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/4.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/5.webp',
          ]
        }
      };
    } else {
      return {
        'title': 'Montagne Pelée 🌋',
        'pageTitle': 'Montagne Pelée : la forêt des volcans de Martinique',
        'introTitle': '🇫🇷 Le volcan qui a façonné le nord de la Martinique',
        'introText': 'Culminant à 1 397 mètres, la Montagne Pelée est le point culminant de la Martinique et l\'un des volcans actifs les plus célèbres des Caraïbes, enveloppé d\'une forêt tropicale dense.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Nord de la Martinique, Caraïbes', 'Un air du Piton de la Fournaise (La Réunion)'],
          ['Volcan actif, 1 397 m d\'altitude', 'Classé au patrimoine mondial de l\'UNESCO depuis 2023'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['☀️ Carême (saison sèche)', 'Sentiers praticables et vues dégagées, période la plus favorable pour l\'ascension'],
          ['🌧️ Hivernage (saison des pluies)', 'Pluies fréquentes, risques cycloniques et sommet souvent noyé dans les nuages'],
          ['🌤️ Intersaison', 'Bonne alternative avec une fréquentation plus calme'],
          ['🌫️ Toute l\'année', 'Sommet fréquemment capé par les nuages dès la matinée, départ tôt recommandé'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Meilleure chance de ciel dégagé avant la formation des nuages'],
          ['🌇 Coucher du soleil', 'Lumière rasante sur la caldeira et vue sur la baie de Saint-Pierre'],
          ['📸 Appareil photo', 'Privilégiez un départ très matinal, le sommet se couvre souvent après 9h'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.terrain, "Point culminant de la Martinique à 1 397 mètres d\'altitude"],
          [Icons.warning_amber_outlined, "Volcan actif surveillé par l\'Observatoire volcanologique et sismologique de Martinique"],
          [Icons.hiking, "Ascension classique d\'environ 7 km aller-retour, comptez environ 4 heures"],
          [Icons.account_balance_outlined, "Site inscrit au patrimoine mondial de l\'UNESCO depuis 2023"],
          [Icons.history_edu_outlined, "Éruption de 1902 ayant détruit l\'ancienne capitale Saint-Pierre"],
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
          ['Piton de la Fournaise (La Réunion) 🇷🇪', 'Volcan actif français de l\'océan Indien, à la silhouette comparable.'],
          ['Mont Pinatubo (Philippines) 🇵🇭', 'Volcan tropical tristement célèbre pour son éruption dévastatrice.'],
          ['Volcan Arenal (Costa Rica) 🇨🇷', 'Cône volcanique entouré de forêt tropicale dense.'],
        ],
        'altInfo': {
          'titre': 'Montagne Pelée',
          'titreAffichage': 'Montagne Pelée - La forêt des volcans de Martinique',
          'image': 'assets/images/foret_des_volcans_montagne_pelee/5.webp',
          'typeAcces': 'Réserve naturelle / Parc naturel régional de la Martinique',
          'histoire': 'Formée il y a environ 500 000 ans, la Montagne Pelée est un stratovolcan actif qui domine le nord de la Martinique. Son éruption du 8 mai 1902 reste la plus meurtrière du XXe siècle, anéantissant en quelques minutes la ville de Saint-Pierre, alors surnommée le « Petit Paris des Antilles ». Aujourd\'hui surveillée en permanence par l\'Observatoire volcanologique et sismologique de Martinique, elle est, depuis 2023, inscrite avec les pitons du nord de l\'île au patrimoine mondial de l\'UNESCO.',
          'saviezVous': 'Saviez-vous que l\'éruption de 1902 n\'a laissé qu\'un seul survivant dans la ville, un prisonnier protégé par les murs épais de sa cellule.',
          'photoAstuce': 'Partez avant l\'aube pour espérer atteindre le sommet avant que les nuages ne s\'installent, ce qui arrive presque chaque jour en fin de matinée.',
          'photosVerticales': [
            'assets/images/foret_des_volcans_montagne_pelee/1.webp',
            'assets/images/foret_des_volcans_montagne_pelee/2.webp',
            'assets/images/foret_des_volcans_montagne_pelee/3.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/4.jpg',
            'assets/images/foret_des_volcans_montagne_pelee/5.webp',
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