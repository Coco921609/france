import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ReserveDeScandolaPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ReserveDeScandolaPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFFB5572E),
  });

  @override
  State<ReserveDeScandolaPage> createState() => _ReserveDeScandolaPageState();
}

class _ReserveDeScandolaPageState extends State<ReserveDeScandolaPage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant ReserveDeScandolaPage oldWidget) {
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
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Janvier
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Février
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},       // Mars
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Avril
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Mai
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},       // Juin
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},       // Juillet
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Août
      {'top': Colors.red, 'mid': Colors.orange, 'bot': Colors.green},       // Septembre
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Octobre
      {'top': Colors.orange, 'mid': Colors.grey, 'bot': Colors.grey},       // Novembre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Décembre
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
        'title': 'محمية سكاندولا 🏞️',
        'pageTitle': 'محمية سكاندولا : الملاذ البحري في كورسيكا',
        'introTitle': '🇫🇷 ملاذ لا يُصل إليه إلا عبر البحر',
        'introText': 'شبه جزيرة من صخر البورفير الأحمر تنحدر مباشرة في بحر فيروزي، تُعد محمية سكاندولا واحدة من المحميات النادرة التي تجمع بين الطابع البحري والبري، وهي مدرجة في التراث العالمي لليونسكو.',
        'translationsTitle': 'تشابه ومنطقة',
        'translations': [
          ['خليج بورتو، كورسيكا العليا', 'يذكّر بمضايق بيانا القريبة'],
          ['يُصل إليه عبر القارب فقط', 'مدرج في التراث العالمي لليونسكو منذ 1983'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['☀️ الصيف', 'بحر هادئ ورحلات متكررة، لكن إقبال كبير حول المحمية'],
          ['🌸 الربيع', 'البحر لا يزال باردًا لكن الضوء رائع والقوارب أقل ازدحامًا'],
          ['🍂 بداية الخريف', 'موسم متأخر جميل مع بحر لا يزال معتدلًا'],
          ['❄️ الشتاء', 'تعليق رحلات القوارب، إذ يكون البحر غالبًا هائجًا جدًا للوصول'],
        ],
        'horairesTitle': '⏰ التصوير والمواعيد',
        'momentHeader': 'اللحظة',
        'horaires': [
          ['🌅 شروق الشمس', 'ضوء منخفض يُبرز جمال منحدرات البورفير الأحمر'],
          ['🌇 غروب الشمس', 'تقدّم أولى رحلات المساء ضوءًا ذهبيًا استثنائيًا'],
          ['📸 الكاميرا', 'من على متن القارب، تشكّل الخلجان والكهوف البحرية أروع المشاهد'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات أساسية',
        'infos': [
          [Icons.directions_boat_outlined, "لا يُصل إليه إلا عبر البحر، ولا يوجد مسار أو طريق يؤدي إليه"],
          [Icons.account_balance_outlined, "مدرج في التراث العالمي لليونسكو منذ 1983"],
          [Icons.pets_outlined, "ملاذ لطائر العقاب الصياد وطيور بحرية عديدة"],
          [Icons.block_outlined, "يُمنع منعًا باتًا الصيد والقنص والتخييم والرسو الليلي"],
          [Icons.terrain, "شبه جزيرة بركانية من صخر البورفير الأحمر والأسود، تديرها المتنزه الطبيعي الإقليمي لكورسيكا"],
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
          ['جزر ميدس (إسبانيا) 🇪🇸', 'محمية بحرية صغيرة محمية بمياه صافية على ساحل كوستا برافا.'],
          ['متنزه جزر كورناتي الوطني (كرواتيا) 🇭🇷', 'أرخبيل بري يُصل إليه أساسًا عبر القارب.'],
          ['ميلفورد ساوند (نيوزيلندا) 🇳🇿', 'مشهد ساحلي مذهل يجمع بين منحدرات شاهقة وبحر محمي.'],
        ],
        'altInfo': {
          'titre': 'محمية سكاندولا',
          'titreAffichage': 'محمية سكاندولا - الملاذ البحري في كورسيكا',
          'image': 'assets/images/reserve_de_scandola/1.jpg',
          'typeAcces': 'محمية طبيعية متكاملة / المتنزه الطبيعي الإقليمي لكورسيكا',
          'histoire': 'تحتل هذه المحمية شبه جزيرة سكاندولا البركانية في قلب خليج بورتو، وأُنشئت لحماية كتلة من صخر البورفير الأحمر والأسود تنحدر مباشرة في مياه صافية بشكل استثنائي. تديرها المتنزه الطبيعي الإقليمي لكورسيكا، وتشكّل مع مضايق بيانا وخليج جيرولاتا المجموعة المدرجة في التراث العالمي لليونسكو عام 1983. لا يؤدي إليها أي مسار أو طريق : البحر وحده يتيح الوصول إليها، ما ساهم في الحفاظ على سلامتها.',
          'saviezVous': 'هل تعلم أن المحمية تُعد ملاذًا رئيسيًا لطائر العقاب الصياد، وهو جارح بحري كان مهددًا بالانقراض في البحر الأبيض المتوسط.',
          'photoAstuce': 'اختر رحلة في أواخر بعد الظهر : يُبرز الضوء المنخفض جميع درجات الأحمر والأصفر الترابي في صخر البورفير البركاني.',
          'photosVerticales': [
            'assets/images/reserve_de_scandola/1.jpg',
            'assets/images/reserve_de_scandola/2.jpg',
            'assets/images/reserve_de_scandola/3.jpg',
            'assets/images/reserve_de_scandola/4.jpg',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Scandola Nature Reserve 🏞️',
        'pageTitle': 'Scandola Nature Reserve : Corsica\'s marine sanctuary',
        'introTitle': '🇫🇷 A sanctuary reachable only by sea',
        'introText': 'A red porphyry peninsula plunging straight into a turquoise sea, the Scandola Nature Reserve is one of the few reserves that is both marine and terrestrial, and a UNESCO World Heritage site.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Gulf of Porto, Haute-Corse', 'A taste of the nearby Calanques de Piana'],
          ['Reachable only by boat', 'UNESCO World Heritage listed since 1983'],
        ],
        'saisonsTitle': '📅 Best seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Mood & Tips',
        'saisons': [
          ['☀️ Summer', 'Calm seas and frequent excursions, but heavy crowds around the reserve'],
          ['🌸 Spring', 'The sea is still cool but the light is superb and boats less crowded'],
          ['🍂 Early autumn', 'A lovely late season with still-mild seas'],
          ['❄️ Winter', 'Boat excursions suspended, the sea usually too rough for access'],
        ],
        'horairesTitle': '⏰ Photography & timing',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Sunrise', 'Low light enhancing the red porphyry cliffs'],
          ['🌇 Sunset', 'The first evening excursions offer exceptional golden light'],
          ['📸 Camera', 'From the boat, the coves and sea caves make the most striking subjects'],
        ],
        'galerieTitle': '📸 Gallery',
        'infosTitle': '📋 Good to know',
        'infos': [
          [Icons.directions_boat_outlined, "Accessible only by sea, with no trail or road leading there"],
          [Icons.account_balance_outlined, "UNESCO World Heritage listed since 1983"],
          [Icons.pets_outlined, "A refuge for the osprey and many seabirds"],
          [Icons.block_outlined, "Fishing, hunting, camping and overnight anchoring are strictly forbidden"],
          [Icons.terrain, "A volcanic peninsula of red and black porphyry, managed by Corsica\'s Regional Nature Park"],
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
          ['Medes Islands (Spain) 🇪🇸', 'A small protected marine reserve with crystal-clear waters on the Costa Brava.'],
          ['Kornati Islands National Park (Croatia) 🇭🇷', 'A wild archipelago reachable mainly by boat.'],
          ['Milford Sound (New Zealand) 🇳🇿', 'A spectacular coastal landscape of sheer cliffs and sheltered sea.'],
        ],
        'altInfo': {
          'titre': 'Scandola Nature Reserve',
          'titreAffichage': 'Scandola Nature Reserve - Corsica\'s marine sanctuary',
          'image': 'assets/images/reserve_de_scandola/1.jpg',
          'typeAcces': 'Strict nature reserve / Corsica Regional Nature Park',
          'histoire': 'Occupying the volcanic Scandola peninsula at the heart of the Gulf of Porto, this reserve was created to protect a massif of red and black porphyry plunging straight into exceptionally clear water. Managed by Corsica\'s Regional Nature Park, it forms, together with the Calanques de Piana and the Gulf of Girolata, the ensemble listed as a UNESCO World Heritage site in 1983. No trail or road leads there : only the sea gives access, which has helped preserve its integrity.',
          'saviezVous': 'Did you know the reserve is a key refuge for the osprey, a seabird of prey once nearly wiped out in the Mediterranean.',
          'photoAstuce': 'Book a late-afternoon excursion : the low light brings out every shade of red and ochre in the volcanic porphyry.',
          'photosVerticales': [
            'assets/images/reserve_de_scandola/1.jpg',
            'assets/images/reserve_de_scandola/2.jpg',
            'assets/images/reserve_de_scandola/3.jpg',
            'assets/images/reserve_de_scandola/4.jpg',
          ]
        }
      };
    } else {
      return {
        'title': 'Réserve de Scandola 🏞️',
        'pageTitle': 'Réserve de Scandola : le sanctuaire marin de Corse',
        'introTitle': '🇫🇷 Un sanctuaire accessible uniquement par la mer',
        'introText': 'Péninsule de porphyre rouge plongeant directement dans une mer turquoise, la Réserve de Scandola est l\'une des rares réserves naturelles à la fois marine et terrestre, inscrite au patrimoine mondial de l\'UNESCO.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Golfe de Porto, Haute-Corse', 'Un air des Calanques de Piana, juste à côté'],
          ['Accessible uniquement en bateau', 'Classée au patrimoine mondial de l\'UNESCO depuis 1983'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['☀️ Été', 'Mer calme et excursions nombreuses, mais forte affluence autour de la réserve'],
          ['🌸 Printemps', 'Mer encore fraîche mais lumière superbe et bateaux moins chargés'],
          ['🍂 Début d\'automne', 'Belle arrière-saison avec une mer encore clémente'],
          ['❄️ Hiver', 'Excursions en mer suspendues, mer souvent trop agitée pour l\'accès'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Lumière rasante sublimant les falaises de porphyre rouge'],
          ['🌇 Coucher du soleil', 'Les premières excursions du soir offrent une lumière dorée exceptionnelle'],
          ['📸 Appareil photo', 'Depuis le bateau, les criques et grottes marines sont les sujets les plus spectaculaires'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.directions_boat_outlined, "Accès exclusivement par la mer, aucun sentier ni route n\'y mène"],
          [Icons.account_balance_outlined, "Classée au patrimoine mondial de l\'UNESCO depuis 1983"],
          [Icons.pets_outlined, "Refuge du balbuzard pêcheur et de nombreux oiseaux marins"],
          [Icons.block_outlined, "Pêche, chasse, camping et mouillage de nuit strictement interdits"],
          [Icons.terrain, "Péninsule volcanique de porphyre rouge et noir, gérée par le Parc naturel régional de Corse"],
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
          ['Îles Medes (Espagne) 🇪🇸', 'Petite réserve marine protégée aux eaux cristallines de la Costa Brava.'],
          ['Parc national des Îles Kornati (Croatie) 🇭🇷', 'Archipel sauvage accessible principalement par bateau.'],
          ['Fjords de Milford Sound (Nouvelle-Zélande) 🇳🇿', 'Paysage côtier spectaculaire mêlant falaises abruptes et mer protégée.'],
        ],
        'altInfo': {
          'titre': 'Réserve de Scandola',
          'titreAffichage': 'Réserve de Scandola - Le sanctuaire marin de Corse',
          'image': 'assets/images/reserve_de_scandola/1.jpg',
          'typeAcces': 'Réserve naturelle intégrale / Parc naturel régional de Corse',
          'histoire': 'Occupant la péninsule volcanique de Scandola, au cœur du golfe de Porto, cette réserve a été créée pour protéger un massif de porphyre rouge et noir plongeant directement dans une mer d\'une exceptionnelle limpidité. Gérée par le Parc naturel régional de Corse, elle constitue, avec les calanches de Piana et le golfe de Girolata, l\'ensemble inscrit au patrimoine mondial de l\'UNESCO en 1983. Ni sentier ni route n\'y mènent : seule la mer permet d\'y accéder, ce qui en a préservé l\'intégrité.',
          'saviezVous': 'Saviez-vous que la réserve est un refuge majeur pour le balbuzard pêcheur, rapace marin autrefois menacé de disparition en Méditerranée.',
          'photoAstuce': 'Privilégiez une excursion en fin d\'après-midi : la lumière rasante révèle toutes les nuances rouges et ocres du porphyre volcanique.',
          'photosVerticales': [
            'assets/images/reserve_de_scandola/1.jpg',
            'assets/images/reserve_de_scandola/2.jpg',
            'assets/images/reserve_de_scandola/3.jpg',
            'assets/images/reserve_de_scandola/4.jpg',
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