import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class HotteeDuDiableCoincyPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const HotteeDuDiableCoincyPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF8C7A5A),
  });

  @override
  State<HotteeDuDiableCoincyPage> createState() => _HotteeDuDiableCoincyPageState();
}

class _HotteeDuDiableCoincyPageState extends State<HotteeDuDiableCoincyPage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant HotteeDuDiableCoincyPage oldWidget) {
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
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Janvier
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Février
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Mars
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Avril
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Mai
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},       // Juin
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Juillet
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.orange},       // Août
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Septembre
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Octobre
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},       // Novembre
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},       // Décembre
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
        'title': 'حُقّة الشيطان 🪨',
        'pageTitle': 'حُقّة الشيطان : فوضى الحجر الرملي في كوانسي',
        'introTitle': '🇫🇷 فونتينبلو صغيرة في ريف التاردونوا',
        'introText': 'تُلقَّب بـ«العملاق»، وهي تجمّع لافت من كتل الحجر الرملي التي نحتها التعرية، تمتد على 8.5 هكتارات في بلدية كوانسي، وقد ألهمت نحاتين وشعراء.',
        'translationsTitle': 'تشابه ومنطقة',
        'translations': [
          ['كوانسي، منطقة التاردونوا، إين', 'يذكّر بغابة فونتينبلو'],
          ['فوضى حجرية رملية محمية منذ 2006', 'مفضّلة لدى متسلقي الصخور منذ عقود'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['🍂 الخريف', 'حجر رملي جاف وتماسك مثالي، الموسم المفضل لدى متسلقي الصخور'],
          ['🌱 الربيع', 'ضوء جميل يتسلل عبر الغابة، وإقبال لا يزال معتدلًا'],
          ['☀️ الصيف', 'حرارة ونباتات كثيفة تجعل التسلق أقل راحة، لكن الموقع يستقطب زوارًا كثرًا'],
          ['❄️ الشتاء', 'قد تكون الصخور رطبة وزلقة، يُنصح بالحذر'],
        ],
        'horairesTitle': '⏰ التصوير والمواعيد',
        'momentHeader': 'اللحظة',
        'horaires': [
          ['🌅 شروق الشمس', 'ضوء منخفض يعبر الغابة وينحت كتل الحجر الرملي'],
          ['🌇 غروب الشمس', 'درجات ذهبية على الصخر وأجواء غامضة تليق بأساطيره'],
          ['📸 الكاميرا', 'ابحث عن الأشكال الموحية، مثل الصخرة الشهيرة بشكل الفيل'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات أساسية',
        'infos': [
          [Icons.terrain, "فوضى حجرية رملية من العصر البارتوني بمساحة 8.5 هكتارات، تُعرف أيضًا بـ«العملاق»"],
          [Icons.sports_handball_outlined, "موقع تسلق صخور شهير، بمسارات تتراوح صعوبتها بين 5c و8a"],
          [Icons.shield_outlined, "محمي بموجب مرسوم حماية الموائل منذ 2006 ومصنّف ضمن المناطق الطبيعية من النوع الأول"],
          [Icons.menu_book_outlined, "مصدر إلهام للنحاتة كاميّ كلوديل والشاعر بول كلوديل"],
          [Icons.pets_outlined, "صخور بأشكال خيالية نحتتها آلاف السنين من التعرية"],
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
          ['فوضى ياسموند (ألمانيا) 🇩🇪', 'تشكيلات صخرية لافتة تختبئ في عمق غابة.'],
          ['صخور هويا باتشو (رومانيا) 🇷🇴', 'غابة غامضة بتشكيلات طبيعية مثيرة للفضول.'],
          ['روكلاندز (جنوب أفريقيا) 🇿🇦', 'وجهة عالمية أخرى شهيرة لتسلق الصخور في الطبيعة.'],
        ],
        'altInfo': {
          'titre': 'حُقّة الشيطان',
          'titreAffichage': 'حُقّة الشيطان - فوضى الحجر الرملي في كوانسي',
          'image': 'assets/images/hottee_du_diable_coincy/4.jpg',
          'typeAcces': 'موقع مصنّف / مرسوم حماية الموائل (منطقة طبيعية من النوع الأول)',
          'histoire': 'تشكّلت هذه الفوضى الصخرية، التي تمتد على 8.5 هكتارات وتُعرف أيضًا بـ«العملاق»، بفعل التعرية التفاضلية لطبقات حجر رملي يعود تاريخها إلى العصر البارتوني، وهي جزء من موقع جيولوجي أوسع يتجاوز 20 هكتارًا يضم موقع السابلونيير المجاور. تقع في منطقة التاردونوا، على مقربة من فيلنوف سور فير حيث عاش الشاعر بول كلوديل، وقد ألهمت أعماله وأعمال شقيقته، النحاتة كاميّ كلوديل، اللذين افتتنا كلاهما بأشكال الصخر الغريبة. ومنذ 2006، يحظى الموقع بالحماية بموجب مرسوم حماية الموائل، وهو اليوم وجهة بارزة لتسلق الصخور على طريقة فونتينبلو.',
          'saviezVous': 'هل تعلم أن التعرية نحتت بعض الكتل الصخرية بأشكال حيوانية يمكن التعرف عليها، منها صخرة تُشبه هيئة فيل.',
          'photoAstuce': 'استكشف الموقع باكرًا في صباح أحد أيام الأسبوع للاستمتاع بضوء ناعم وفوضى صخرية لا تزال خالية من الزوار.',
          'photosVerticales': [
            'assets/images/hottee_du_diable_coincy/1.webp',
            'assets/images/hottee_du_diable_coincy/2.webp',
            'assets/images/hottee_du_diable_coincy/3.jpg',
            'assets/images/hottee_du_diable_coincy/4.jpg'
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'The Devil’s Load 🪨',
        'pageTitle': 'The Devil’s Load : Coincy\'s sandstone chaos',
        'introTitle': '🇫🇷 A little Fontainebleau in the Tardenois countryside',
        'introText': 'Nicknamed \'le Géant\' (the Giant), this striking jumble of sandstone boulders shaped by erosion covers 8.5 hectares in the municipality of Coincy, and has inspired sculptors and poets alike.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Coincy, Tardenois region, Aisne', 'A taste of the Fontainebleau forest'],
          ['Sandstone chaos protected since 2006', 'Popular with boulderers for decades'],
        ],
        'saisonsTitle': '📅 Best seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Mood & Tips',
        'saisons': [
          ['🍂 Autumn', 'Dry sandstone and optimal grip, the favourite season for boulderers'],
          ['🌱 Spring', 'Lovely light filtering through the forest, still moderate crowds'],
          ['☀️ Summer', 'Heat and dense vegetation make climbing less comfortable, but the site draws many visitors'],
          ['❄️ Winter', 'Rocks can be damp and slippery, caution advised'],
        ],
        'horairesTitle': '⏰ Photography & timing',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Sunrise', 'Low light through the forest sculpting the sandstone blocks'],
          ['🌇 Sunset', 'Golden tones on the rock, a mysterious mood fitting for its legends'],
          ['📸 Camera', 'Look out for evocative shapes, such as the famous elephant-shaped boulder'],
        ],
        'galerieTitle': '📸 Gallery',
        'infosTitle': '📋 Good to know',
        'infos': [
          [Icons.terrain, "An 8.5-hectare Bartonian sandstone chaos, also known as \'le Géant\'"],
          [Icons.sports_handball_outlined, "A renowned bouldering site, with routes graded 5c to 8a"],
          [Icons.shield_outlined, "Protected by a biotope order since 2006 and listed as a type 1 ZNIEFF"],
          [Icons.menu_book_outlined, "A source of inspiration for sculptor Camille Claudel and poet Paul Claudel"],
          [Icons.pets_outlined, "Boulders carved into fantastical shapes by millennia of erosion"],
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
          ['Jasmund Chaos (Germany) 🇩🇪', 'Striking rock formations tucked deep within a forest.'],
          ['Hoia-Baciu Rocks (Romania) 🇷🇴', 'A mysterious forest with intriguing natural formations.'],
          ['Rocklands (South Africa) 🇿🇦', 'Another world-famous outdoor bouldering destination.'],
        ],
        'altInfo': {
          'titre': 'Hottée du Diable',
          'titreAffichage': 'Hottée du Diable - Coincy\'s sandstone chaos',
          'image': 'assets/images/hottee_du_diable_coincy/4.jpg',
          'typeAcces': 'Listed site / Biotope protection order (type 1 ZNIEFF)',
          'histoire': 'Formed by the differential erosion of Bartonian-age sandstone beds, this 8.5-hectare rock chaos, also known as \'le Géant\', is part of a larger geosite of over 20 hectares that includes the neighbouring Sablonnière site. Tucked into the Tardenois region, not far from Villeneuve-sur-Fère where the poet Paul Claudel once lived, it inspired his work as well as that of his sister, the sculptor Camille Claudel, both fascinated by the rock\'s strange shapes. Protected since 2006 by a biotope protection order, the site is today a leading bouldering destination in the Fontainebleau style.',
          'saviezVous': 'Did you know erosion has carved some of the boulders into recognisable animal shapes, including one resembling an elephant.',
          'photoAstuce': 'Explore the site early on a weekday morning for soft light and a still-empty rock chaos.',
          'photosVerticales': [
            'assets/images/hottee_du_diable_coincy/1.webp',
            'assets/images/hottee_du_diable_coincy/2.webp',
            'assets/images/hottee_du_diable_coincy/3.jpg',
            'assets/images/hottee_du_diable_coincy/4.jpg'
          ]
        }
      };
    } else {
      return {
        'title': 'Hottée du Diable 🪨',
        'pageTitle': 'Hottée du Diable : le chaos gréseux de Coincy',
        'introTitle': '🇫🇷 Un petit Fontainebleau en pleine campagne du Tardenois',
        'introText': 'Surnommée « le Géant », cette spectaculaire concentration de blocs de grès façonnés par l\'érosion s\'étend sur 8,5 hectares dans la commune de Coincy, et a inspiré sculpteurs et poètes.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Coincy, région du Tardenois, Aisne', 'Un air de la forêt de Fontainebleau'],
          ['Chaos gréseux protégé depuis 2006', 'Prisé des grimpeurs de bloc depuis des décennies'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['🍂 Automne', 'Grès sec et adhérence optimale, saison préférée des grimpeurs de bloc'],
          ['🌱 Printemps', 'Belle lumière filtrée par la forêt, fréquentation encore modérée'],
          ['☀️ Été', 'Chaleur et végétation dense, grimpe moins confortable mais site très visité'],
          ['❄️ Hiver', 'Rochers parfois humides et glissants, prudence recommandée'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Lumière rasante traversant la forêt et sculptant les blocs de grès'],
          ['🌇 Coucher du soleil', 'Teintes dorées sur la roche, ambiance mystérieuse propice aux legendes'],
          ['📸 Appareil photo', 'Recherchez les formes évocatrices, comme le fameux rocher en forme d\'éléphant'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.terrain, "Chaos de grès bartonien de 8,5 hectares, aussi appelé « le Géant »"],
          [Icons.sports_handball_outlined, "Site d\'escalade de bloc réputé, voies cotées de 5c à 8a"],
          [Icons.shield_outlined, "Protégé par arrêté de biotope depuis 2006 et classé en ZNIEFF de type 1"],
          [Icons.menu_book_outlined, "Lieu d\'inspiration du sculpteur Camille Claudel et du poète Paul Claudel"],
          [Icons.pets_outlined, "Rochers aux formes fantastiques sculptées par des millénaires d\'érosion"],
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
          ['Chaos de Jasmund (Allemagne) 🇩🇪', 'Formations rocheuses spectaculaires nichées en pleine forêt.'],
          ['Rochers de Hoia-Baciu (Roumanie) 🇷🇴', 'Forêt mystérieuse aux formations naturelles intrigantes.'],
          ['Bloc de Rocklands (Afrique du Sud) 🇿🇦', 'Autre haut lieu mondial de l\'escalade de bloc en pleine nature.'],
        ],
        'altInfo': {
          'titre': 'Hottée du Diable',
          'titreAffichage': 'Hottée du Diable - Le chaos gréseux de Coincy',
          'image': 'assets/images/hottee_du_diable_coincy/4.jpg',
          'typeAcces': 'Site classé / Arrêté de protection de biotope (ZNIEFF type 1)',
          'histoire': 'Formé par l\'érosion différentielle de bancs de grès datant de l\'époque bartonienne, ce chaos rocheux de 8,5 hectares, aussi appelé « le Géant », fait partie d\'un geosite plus vaste de plus de 20 hectares incluant le site voisin de la Sablonnière. Niché dans la région du Tardenois, non loin de Villeneuve-sur-Fère où vécut le poète Paul Claudel, il a inspiré son œuvre ainsi que celle de sa sœur, la sculptrice Camille Claudel, fascinées toutes deux par les formes étranges de la roche. Protégé depuis 2006 par un arrêté de protection de biotope, le site est aujourd\'hui un haut lieu de l\'escalade de bloc dans le style de Fontainebleau.',
          'saviezVous': 'Saviez-vous que l\'érosion a sculpté certains blocs en formes animales reconnaissables, dont un rocher évoquant la silhouette d\'un éléphant.',
          'photoAstuce': 'Explorez le site tôt le matin en semaine pour profiter d\'une lumière douce et d\'un chaos rocheux encore désert.',
          'photosVerticales': [
            'assets/images/hottee_du_diable_coincy/1.webp',
            'assets/images/hottee_du_diable_coincy/2.webp',
            'assets/images/hottee_du_diable_coincy/3.jpg',
            'assets/images/hottee_du_diable_coincy/4.jpg'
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