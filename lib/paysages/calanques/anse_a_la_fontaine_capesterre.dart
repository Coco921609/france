import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class AnseALaFontaineCapesterrePage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const AnseALaFontaineCapesterrePage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF2F8F8F),
  });

  @override
  State<AnseALaFontaineCapesterrePage> createState() => _AnseALaFontaineCapesterrePageState();
}

class _AnseALaFontaineCapesterrePageState extends State<AnseALaFontaineCapesterrePage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant AnseALaFontaineCapesterrePage oldWidget) {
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
        'title': 'آنس آ لا فونتين 🌊',
        'pageTitle': 'آنس آ لا فونتين : خليج النبع',
        'introTitle': '🇫🇷 حيث تلتقي المياه العذبة ببحر الكاريبي',
        'introText': 'على الساحل الأطلسي لباس تير، في بلدة كابستير بيل أو، يستمد هذا الخليج المحمي اسمه من نبع مياه عذبة يصب مباشرة في البحر.',
        'translationsTitle': 'التناظر والمنطقة',
        'translations': [
          ['كابستير بيل أو، باس تير', 'أجواء تشبه البرك الطبيعية في الأزور (البرتغال)'],
          ['خليج النبع', 'في أرض شلالات كاربيه'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['🍂 موسم الأمطار (يونيو-نوفمبر)', 'بحر أكثر اضطراباً على الجهة الأطلسية، يُنصح بمتابعة الأعاصير'],
          ['☀️ الموسم الجاف (ديسمبر-أبريل)', 'أهدأ الفترات وأكثرها إشراقاً للزيارة'],
          ['🌱 فترة انتقالية (مايو)', 'لا تزال ممتعة قبل بدء الأمطار'],
          ['❄️ ذروة العطلات (فبراير، رأس السنة)', 'زوار أكثر وعائلات محلية'],
        ],
        'horairesTitle': '⏰ التصوير والأوقات',
        'momentHeader': 'الوقت',
        'horaires': [
          ['🌅 شروق الشمس', 'ضوء هادئ فوق الخليج المحمي، هدوء تام'],
          ['🌇 غروب الشمس', 'سماء برتقالية فوق الساحل الأطلسي لباس تير'],
          ['📸 الكاميرا', 'ينبوع المياه العذبة يتميز بوضوح عند الجزر'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 الضروريات والمعلومات',
        'infos': [
          [Icons.water_drop_outlined, "نبع مياه عذبة يصب مباشرة في البحر هنا"],
          [Icons.map_outlined, "يقع على الساحل الأطلسي لكابستير بيل أو"],
          [Icons.directions_car, "قد يكون البحر مضطرباً، يُنصح بالتحقق من الأحوال قبل السباحة"],
          [Icons.beach_access_outlined, "خليج محمي مناسب للعائلات في الأجواء الهادئة"],
          [Icons.restaurant_outlined, "بضعة مطاعم ومطاعم محلية (لولو) قريبة"],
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
          ['شاطئ الشامبانيا (دومينيكا) 🇩🇲', 'شاطئ بركاني تجعل فيه ينابيع حارة مياه البحر تتصاعد كالفقاعات.'],
          ['أوخو دي أغوا، جزيرة أوميتيبي (نيكاراغوا) 🇳🇮', 'نبع مياه عذبة طبيعي يتدفق قرب ساحل جزيرة بركانية.'],
          ['برك بيسكويتوس الطبيعية، الأزور (البرتغال) 🇵🇹', 'برك بركانية تختلط فيها المياه العذبة بمياه البحر على الساحل الأطلسي.'],
        ],
        'altInfo': {
          'titre': 'Anse à la Fontaine',
          'titreAffichage': 'آنس آ لا فونتين - خليج النبع',
          'image': 'assets/images/anse_a_la_fontaine_capesterre/1.webp',
          'typeAcces': 'شاطئ طبيعي / بلدة كابستير بيل أو',
          'histoire': 'على الساحل الأطلسي لباس تير، يستمد خليج آنس آ لا فونتين اسمه من نبع مياه عذبة يصب مباشرة في البحر قرب الشاطئ. يقع في بلدة كابستير بيل أو، المعروفة بمزارع الموز وقربها من شلالات كاربيه.',
          'saviezVous': 'هل تعلم أن اسمها، «آنس آ لا فونتين» (خليج النبع)، مستمد حرفياً من نبع المياه العذبة هذا الذي يغذي الخليج، وهي ظاهرة نادرة نسبياً على ساحل غوادلوب.',
          'photoAstuce': 'ابحث عن النقطة التي تلتقي فيها المياه العذبة بالبحر عند الجزر: فالتباين بين التيارات والألوان هناك يُعد مشهداً بالغ الجمال للتصوير.',
          'photosVerticales': [
            'assets/images/anse_a_la_fontaine_capesterre/1.webp',
            'assets/images/anse_a_la_fontaine_capesterre/2.jpg',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Anse à la Fontaine 🌊',
        'pageTitle': 'Anse à la Fontaine : The Spring Bay',
        'introTitle': '🇫🇷 Where fresh water meets the Caribbean Sea',
        'introText': 'On the Atlantic coast of Basse-Terre, in Capesterre-Belle-Eau, this sheltered cove takes its name from a freshwater spring that flows straight into the sea.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Capesterre-Belle-Eau, Basse-Terre', 'An air of the Azores\' natural pools (Portugal)'],
          ['The spring bay', 'In Carbet Falls country'],
        ],
        'saisonsTitle': '📅 Best Seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Ambience & Advice',
        'saisons': [
          ['🍂 Rainy season (June-November)', 'Rougher Atlantic-facing seas, watch for hurricanes'],
          ['☀️ Dry season (December-April)', 'The calmest and sunniest time to visit'],
          ['🌱 Shoulder season (May)', 'Still pleasant before the rains set in'],
          ['❄️ Peak holidays (February, Christmas-New Year)', 'More visitors and local families'],
        ],
        'horairesTitle': '⏰ Photography & Hours',
        'momentHeader': 'Time',
        'horaires': [
          ['🌅 Sunrise', 'Soft light over the sheltered bay, total calm'],
          ['🌇 Sunset', 'Orange skies over Basse-Terre\'s Atlantic coast'],
          ['📸 Camera', 'The freshwater spring stands out clearly at low tide'],
        ],
        'galerieTitle': '📸 Place Overview',
        'infosTitle': '📋 Essentials & Info',
        'infos': [
          [Icons.water_drop_outlined, "A freshwater spring flows straight into the sea here"],
          [Icons.map_outlined, "On the Atlantic coast of Capesterre-Belle-Eau"],
          [Icons.directions_car, "Seas can be rough, check conditions before swimming"],
          [Icons.beach_access_outlined, "A sheltered cove, family-friendly in calm weather"],
          [Icons.restaurant_outlined, "A few restaurants and local \'lolos\' nearby"],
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
          ['Champagne Beach (Dominica) 🇩🇲', 'A volcanic beach where hot springs make the seawater fizz.'],
          ['Ojo de Agua, Ometepe Island (Nicaragua) 🇳🇮', 'A natural freshwater spring bubbling up near the shore of a volcanic island.'],
          ['Biscoitos Natural Pools, Azores (Portugal) 🇵🇹', 'Volcanic rock pools where fresh and sea water mingle on the Atlantic coast.'],
        ],
        'altInfo': {
          'titre': 'Anse à la Fontaine',
          'titreAffichage': 'Anse à la Fontaine - The Spring Bay',
          'image': 'assets/images/anse_a_la_fontaine_capesterre/1.webp',
          'typeAcces': 'Natural Beach / Capesterre-Belle-Eau',
          'histoire': 'On the Atlantic coast of Basse-Terre, Anse à la Fontaine takes its name from a freshwater spring that empties directly into the sea near the shore. It lies in Capesterre-Belle-Eau, a town known for its banana plantations and its proximity to the Carbet Falls.',
          'saviezVous': 'Did you know its name, \'Anse à la Fontaine\' (Spring Cove), comes literally from this freshwater spring that feeds the bay, a fairly rare feature along the Guadeloupe coastline.',
          'photoAstuce': 'Look for the spot where the fresh water meets the sea at low tide: the contrast of currents and colours there is especially photogenic.',
          'photosVerticales': [
            'assets/images/anse_a_la_fontaine_capesterre/1.webp',
            'assets/images/anse_a_la_fontaine_capesterre/2.jpg',
          ]
        }
      };
    } else {
      return {
        'title': 'Anse à la Fontaine 🌊',
        'pageTitle': 'Anse à la Fontaine : la baie de la source',
        'introTitle': '🇫🇷 Où l\'eau douce rencontre la mer des Caraïbes',
        'introText': 'Sur la côte atlantique de Basse-Terre, à Capesterre-Belle-Eau, cette anse abritée tient son nom d\'une source d\'eau douce qui se jette directement dans la mer.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Capesterre-Belle-Eau, Basse-Terre', 'Un air des piscines naturelles des Açores (Portugal)'],
          ['Baie de la source', 'Au pays des chutes du Carbet'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['🍂 Saison des pluies (juin-novembre)', 'Mer plus agitée côté Atlantique, vigilance cyclonique'],
          ['☀️ Carême (décembre-avril)', 'Saison sèche, mer généralement plus calme'],
          ['🌱 Intersaison (mai)', 'Encore praticable avant l\'arrivée des pluies'],
          ['❄️ Pic des vacances (février, Noël-Nouvel An)', 'Davantage de visiteurs et de familles locales'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Lumière douce sur la baie abritée, calme absolu'],
          ['🌇 Coucher du soleil', 'Ciel orangé sur la côte atlantique de Basse-Terre'],
          ['📸 Appareil photo', 'La source d\'eau douce se distingue bien à marée basse'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.water_drop_outlined, "Source d\'eau douce se jetant directement dans la mer"],
          [Icons.map_outlined, "Située sur la côte atlantique de Capesterre-Belle-Eau"],
          [Icons.directions_car, "Mer parfois agitée, baignade à surveiller selon les conditions"],
          [Icons.beach_access_outlined, "Anse abritée adaptée aux familles par temps calme"],
          [Icons.restaurant_outlined, "Quelques restaurants et lolos à proximité"],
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
          ['Champagne Beach (Dominique) 🇩🇲', 'Plage volcanique où des sources chaudes font pétiller l\'eau de mer.'],
          ['Ojo de Agua, île d\'Ometepe (Nicaragua) 🇳🇮', 'Source d\'eau douce naturelle jaillissant près du littoral d\'une île volcanique.'],
          ['Piscines naturelles de Biscoitos, Açores (Portugal) 🇵🇹', 'Bassins volcaniques où eau douce et eau de mer se mêlent sur la côte atlantique.'],
        ],
        'altInfo': {
          'titre': 'Anse à la Fontaine',
          'titreAffichage': 'Anse à la Fontaine - La baie de la source',
          'image': 'assets/images/anse_a_la_fontaine_capesterre/1.webp',
          'typeAcces': 'Plage naturelle / Commune de Capesterre-Belle-Eau',
          'histoire': 'Située sur la côte atlantique de la Basse-Terre, l\'Anse à la Fontaine doit son nom à une source d\'eau douce qui se déverse directement dans la mer près du rivage. Elle se trouve dans la commune de Capesterre-Belle-Eau, connue pour ses bananeraies et la proximité des chutes du Carbet.',
          'saviezVous': 'Saviez-vous que son nom, « Anse à la Fontaine », vient littéralement de cette source d\'eau douce qui alimente la baie, un phénomène assez rare sur le littoral guadeloupéen.',
          'photoAstuce': 'Repérez l\'endroit où l\'eau douce rejoint la mer à marée basse : le contraste de courants et de couleurs y est particulièrement photogénique.',
          'photosVerticales': [
            'assets/images/anse_a_la_fontaine_capesterre/1.webp',
            'assets/images/anse_a_la_fontaine_capesterre/2.jpg',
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