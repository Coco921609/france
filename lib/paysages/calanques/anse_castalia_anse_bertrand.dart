import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class AnseCastaliaAnseBertrandPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const AnseCastaliaAnseBertrandPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF3FA8A0),
  });

  @override
  State<AnseCastaliaAnseBertrandPage> createState() => _AnseCastaliaAnseBertrandPageState();
}

class _AnseCastaliaAnseBertrandPageState extends State<AnseCastaliaAnseBertrandPage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant AnseCastaliaAnseBertrandPage oldWidget) {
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
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.orange},       // Janvier
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},       // Février
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.green},       // Mars
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Avril
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.grey},       // Mai
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Juin
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},       // Juillet
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.grey},       // Août
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Septembre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.orange},       // Octobre
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.green},       // Novembre
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.red},       // Décembre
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
        'title': 'آنس كاستاليا 🏝️',
        'pageTitle': 'آنس كاستاليا : الخليج السري في آنس برتران',
        'introTitle': '🇫🇷 خليج بري في أقصى شمال غوادلوب',
        'introText': 'يختبئ خليج آنس كاستاليا تحت جروف كلسية قرب آنس برتران، ويضم كهفاً بحرياً ومياهاً فيروزية، لا يُمكن الوصول إليه إلا بعد مشي قصير عبر الأدغال.',
        'translationsTitle': 'التناظر والمنطقة',
        'translations': [
          ['آنس برتران، غراند تير', 'أجواء تشبه كالا لونا (سردينيا، إيطاليا)'],
          ['خليج سري', 'قريب من رأس لا غراند فيجي'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['🍂 موسم الأمطار (يونيو-نوفمبر)', 'زوار أقل، لكن يُنصح بمتابعة نشرات الأعاصير'],
          ['☀️ الموسم الجاف (ديسمبر-أبريل)', 'أفضل فترة للزيارة'],
          ['🌱 فترة انتقالية (مايو)', 'سماء لا تزال معتدلة قبل بدء الأمطار'],
          ['❄️ ذروة العطلات (فبراير، رأس السنة)', 'أكثر فترات العام ازدحاماً'],
        ],
        'horairesTitle': '⏰ التصوير والأوقات',
        'momentHeader': 'الوقت',
        'horaires': [
          ['🌅 شروق الشمس', 'ضوء هادئ على الجرف والخليج لا يزال خالياً'],
          ['🌇 غروب الشمس', 'انعكاسات ذهبية على المياه الفيروزية، يُنصح بمراقبة المد عند العودة'],
          ['📸 الكاميرا', 'يُنصح بعدسة واسعة الزاوية للكهف والجروف'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 الضروريات والمعلومات',
        'infos': [
          [Icons.directions_walk, "نحو 10 دقائق مشياً من الموقف، والمسار قد يكون زلقاً"],
          [Icons.terrain, "كهف بحري طبيعي مرئي في الموقع"],
          [Icons.warning_amber_outlined, "السباحة ممنوعة بقرار بلدي بسبب التيارات القوية"],
          [Icons.map_outlined, "قريب من رأس لا غراند فيجي، أعلى نقطة على ساحل غوادلوب"],
          [Icons.camera_alt_outlined, "خليج لا يزال قليل الزيارة، الأفضل خارج فترات العطل"],
        ],
        'bestMonthsTitle': 'مستويات الازدحام والفترات المثالية للزيارة',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ تنبيه: يرجى التحقق من حالة الطقس وشروط الوصول لجولة آمنة وممتعة.',
        'legendeVert': '🟢 أخضر : فترة مثالية ومريحة للزيارة',
        'legendeOrange': '🟠 برتقالي : ازدحام معتدل، يفضل الحذر أو التبكير',
        'legendeRouge': '🔴 أحمر : ذروة الزوار والازدحام (خاصة الصيف)',
        'legendeGris': '⚪ رمادي : موسم منخفض أو طقس بارد',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: يرجى التحقق من حالة الطقس وشروط الوصول لجولة آمنة وممتعة.',
        'histoireLabel': 'قصة الموقع وتاريخه',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'similarPlacesTitle': '🌍 أماكن مشابهة حول العالم (خارج فرنسا)',
        'similarPlaces': [
          ['كالا لونا (سردينيا، إيطاليا) 🇮🇹', 'خليج منعزل بمياه فيروزية، يُمكن الوصول إليه عبر مسار وسط الأدغال.'],
          ['بلايا ديل أمور، جزر ماريتاس (المكسيك) 🇲🇽', 'شاطئ مخفي داخل كهف بركاني، يُمكن الوصول إليه سباحةً أو بالكاياك.'],
          ['نافاجيو / شاطئ حطام السفينة (اليونان) 🇬🇷', 'خليج مذهل تحيط به جروف كلسية بيضاء شاهقة.'],
        ],
        'altInfo': {
          'titre': 'Anse Castalia',
          'titreAffichage': 'آنس كاستاليا - الخليج السري في آنس برتران',
          'image': 'assets/images/anse_castalia_anse_bertrand/4.jpg',
          'typeAcces': 'موقع طبيعي بري / بلدة آنس برتران',
          'histoire': 'يقع خليج آنس كاستاليا في بلدة آنس برتران، في أقصى شمال غراند تير، ويظل واحداً من أكثر الخلجان سرية في غوادلوب. لا تشير إليه لافتات كثيرة، ولا يكشف عن نفسه إلا بعد مشي عبر الأدغال، ليكافئ الزائر بمياه فيروزية وكهف منحوت في الجرف الكلسي.',
          'saviezVous': 'هل تعلم أن السباحة ممنوعة هنا بقرار رسمي بسبب التيارات القوية وصعوبة الوصول، ما يجعله موقعاً للتأمل أكثر منه شاطئاً للسباحة.',
          'photoAstuce': 'اقترب من حافة الجرف بحذر في أواخر الصباح، حين تُبرز الشمس المرتفعة كل درجات اللون الفيروزي في الماء.',
          'photosVerticales': [
            'assets/images/anse_castalia_anse_bertrand/1.jpg',
            'assets/images/anse_castalia_anse_bertrand/2.jpg',
            'assets/images/anse_castalia_anse_bertrand/3.jpg',
            'assets/images/anse_castalia_anse_bertrand/4.jpg',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Anse Castalia 🏝️',
        'pageTitle': 'Anse Castalia : The Secret Cove of Anse-Bertrand',
        'introTitle': '🇫🇷 A wild cove at Guadeloupe\'s northern tip',
        'introText': 'Tucked beneath limestone cliffs near Anse-Bertrand, Anse Castalia hides a sea cave and turquoise water, reachable only after a short walk through the scrubland.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Anse-Bertrand, Grande-Terre', 'An air of Cala Luna (Sardinia, Italy)'],
          ['A hidden cove', 'Close to the Pointe de la Grande Vigie'],
        ],
        'saisonsTitle': '📅 Best Seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Ambience & Advice',
        'saisons': [
          ['🍂 Rainy season (June-November)', 'Fewer visitors, but watch the hurricane forecasts'],
          ['☀️ Dry season (December-April)', 'The best time to visit'],
          ['🌱 Shoulder season (May)', 'Skies still mild before the rains set in'],
          ['❄️ Peak holidays (February, Christmas-New Year)', 'The busiest time of year'],
        ],
        'horairesTitle': '⏰ Photography & Hours',
        'momentHeader': 'Time',
        'horaires': [
          ['🌅 Sunrise', 'Soft light on the cliff, the cove still deserted'],
          ['🌇 Sunset', 'Golden reflections on the turquoise water, watch the tide for the walk back'],
          ['📸 Camera', 'A wide-angle lens is recommended for the cave and cliffs'],
        ],
        'galerieTitle': '📸 Place Overview',
        'infosTitle': '📋 Essentials & Info',
        'infos': [
          [Icons.directions_walk, "About a 10-minute walk from the car park, the trail can be slippery"],
          [Icons.terrain, "A natural sea cave visible on site"],
          [Icons.warning_amber_outlined, "Swimming banned by local decree, strong currents"],
          [Icons.map_outlined, "Close to the Pointe de la Grande Vigie, the highest point on Guadeloupe\'s coastline"],
          [Icons.camera_alt_outlined, "A still little-visited cove, best outside school holidays"],
        ],
        'bestMonthsTitle': 'Crowd Levels & Best Times to Visit',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Note: Please check weather conditions and access rules for a safe trip.',
        'legendeVert': '🟢 Green: Ideal and quiet period to visit',
        'legendeOrange': '🟠 Orange: Moderate crowds, caution or early arrival advised',
        'legendeRouge': '🔴 Red: Peak visitors and crowds (especially Summer)',
        'legendeGris': '⚪ Grey: Low season or cool weather',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Note: Please check weather conditions and access rules for a safe trip.',
        'histoireLabel': 'Detailed History & Background',
        'saviezVousLabel': 'Did you know?',
        'photoAstuceLabel': '📸 Photo Tip',
        'similarPlacesTitle': '🌍 Similar Places Around the World (Outside France)',
        'similarPlaces': [
          ['Cala Luna (Sardinia, Italy) 🇮🇹', 'A secluded turquoise cove reachable via a trail through the maquis.'],
          ['Playa del Amor, Marietas Islands (Mexico) 🇲🇽', 'A hidden beach tucked inside a volcanic cave, reachable by swimming or kayak.'],
          ['Navagio / Shipwreck Beach (Greece) 🇬🇷', 'A spectacular cove framed by tall white limestone cliffs.'],
        ],
        'altInfo': {
          'titre': 'Anse Castalia',
          'titreAffichage': 'Anse Castalia - The Secret Cove of Anse-Bertrand',
          'image': 'assets/images/anse_castalia_anse_bertrand/4.jpg',
          'typeAcces': 'Wild Natural Site / Anse-Bertrand',
          'histoire': 'Located in the town of Anse-Bertrand, at the northern tip of Grande-Terre, Anse Castalia remains one of Guadeloupe\'s most secretive coves. Barely signposted, it only reveals itself after a walk through the scrubland, rewarding visitors with turquoise water and a cave carved into the limestone cliff.',
          'saviezVous': 'Did you know swimming is banned here by decree due to strong currents and difficult access, making it a place to admire rather than a beach to swim at.',
          'photoAstuce': 'Approach the cliff edge carefully in late morning, when the high sun brings out every shade of turquoise in the water.',
          'photosVerticales': [
            'assets/images/anse_castalia_anse_bertrand/1.jpg',
            'assets/images/anse_castalia_anse_bertrand/2.jpg',
            'assets/images/anse_castalia_anse_bertrand/3.jpg',
            'assets/images/anse_castalia_anse_bertrand/4.jpg',
          ]
        }
      };
    } else {
      return {
        'title': 'Anse Castalia 🏝️',
        'pageTitle': 'Anse Castalia : la crique secrète d\'Anse-Bertrand',
        'introTitle': '🇫🇷 Une crique sauvage à l\'extrême nord de la Guadeloupe',
        'introText': 'Nichée au pied de falaises calcaires près d\'Anse-Bertrand, l\'Anse Castalia cache une grotte marine et une eau turquoise, accessible seulement après une courte marche à travers la végétation.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Anse-Bertrand, Grande-Terre', 'Un air de Cala Luna (Sardaigne, Italie)'],
          ['Crique confidentielle', 'Proche de la pointe de la Grande Vigie'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['🍂 Saison des pluies (juin-novembre)', 'Moins de monde, mais risque cyclonique à surveiller'],
          ['☀️ Carême (décembre-avril)', 'Saison sèche, meilleure période pour visiter'],
          ['🌱 Intersaison (mai)', 'Ciel encore clément avant l\'arrivée des pluies'],
          ['❄️ Pic des vacances (février, Noël-Nouvel An)', 'Affluence touristique la plus forte de l\'année'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Lumière douce sur la falaise et la crique encore déserte'],
          ['🌇 Coucher du soleil', 'Reflets dorés sur l\'eau turquoise, marée à surveiller pour le retour'],
          ['📸 Appareil photo', 'Objectif grand angle conseillé pour la grotte et les falaises'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.directions_walk, "Environ 10 minutes de marche depuis le parking, sentier parfois glissant"],
          [Icons.terrain, "Grotte marine naturelle visible sur le site"],
          [Icons.warning_amber_outlined, "Baignade interdite par arrêté municipal, forts courants"],
          [Icons.map_outlined, "Proche de la pointe de la Grande Vigie, point culminant du littoral guadeloupéen"],
          [Icons.camera_alt_outlined, "Crique encore peu fréquentée, idéale hors période de vacances"],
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
          ['Cala Luna (Sardaigne, Italie) 🇮🇹', 'Crique isolée aux eaux turquoise, accessible par un sentier à travers le maquis.'],
          ['Playa del Amor, Islas Marietas (Mexique) 🇲🇽', 'Plage secrète dissimulée dans une grotte volcanique, accessible à la nage ou en kayak.'],
          ['Navagio / Shipwreck Beach (Grèce) 🇬🇷', 'Crique spectaculaire encadrée de hautes falaises calcaires blanches.'],
        ],
        'altInfo': {
          'titre': 'Anse Castalia',
          'titreAffichage': 'Anse Castalia - La crique secrète d\'Anse-Bertrand',
          'image': 'assets/images/anse_castalia_anse_bertrand/4.jpg',
          'typeAcces': 'Site naturel sauvage / Commune d\'Anse-Bertrand',
          'histoire': 'Située sur la commune d\'Anse-Bertrand, à l\'extrême nord de la Grande-Terre, l\'Anse Castalia reste l\'une des criques les plus confidentielles de Guadeloupe. Peu signalée, elle ne se mérite qu\'après une marche à travers la végétation, récompensée par une eau turquoise et une grotte creusée dans la falaise calcaire.',
          'saviezVous': 'Saviez-vous que la baignade y est interdite par arrêté en raison de forts courants et d\'un accès difficile, ce qui en fait avant tout un site à admirer plutôt qu\'une plage à proprement parler.',
          'photoAstuce': 'Approchez-vous du rebord de la falaise avec prudence en fin de matinée, lorsque le soleil haut dans le ciel fait ressortir toutes les nuances de turquoise de l\'eau.',
          'photosVerticales': [
            'assets/images/anse_castalia_anse_bertrand/1.jpg',
            'assets/images/anse_castalia_anse_bertrand/2.jpg',
            'assets/images/anse_castalia_anse_bertrand/3.jpg',
            'assets/images/anse_castalia_anse_bertrand/4.jpg',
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
                                softWrap: true,
                                overflow: TextOverflow.visible,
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