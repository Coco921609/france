import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ParcGrandesFougeresFarinoPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ParcGrandesFougeresFarinoPage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF4F8F52),
  });

  @override
  State<ParcGrandesFougeresFarinoPage> createState() => _ParcGrandesFougeresFarinoPageState();
}

class _ParcGrandesFougeresFarinoPageState extends State<ParcGrandesFougeresFarinoPage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant ParcGrandesFougeresFarinoPage oldWidget) {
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
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},       // Février
      {'top': Colors.red, 'mid': Colors.orange, 'bot': Colors.orange},       // Mars
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},       // Avril
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Mai
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},       // Juin
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},       // Juillet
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
        'title': 'متنزه السرخسيات الكبرى 🌿',
        'pageTitle': 'متنزه السرخسيات الكبرى : الغابة الاستوائية في فارينو',
        'introTitle': '🇫🇷 القلب الأخضر للجزيرة الكبرى الكاليدونية',
        'introText': 'يمتد متنزه السرخسيات الكبرى على مساحة 4535 هكتارًا من الغابة الاستوائية الرطبة، عبر بلديات فارينو ومواندو وساراميا، عند ملتقى جبال وسط كاليدونيا الجديدة.',
        'translationsTitle': 'تشابه ومنطقة',
        'translations': [
          ['فارينو، كاليدونيا الجديدة', 'يذكّر بالغابات الاستوائية الرطبة في المحيط الهادئ'],
          ['4535 هكتارًا محمية', 'يُصل إليه عبر مسلك ترابي بطول 6 كم من قرية فارينو'],
        ],
        'saisonsTitle': '📅 أفضل المواسم',
        'saisonHeader': 'الموسم',
        'conseilsHeader': 'الأجواء والنصائح',
        'saisons': [
          ['☀️ الموسم الجاف (أبريل إلى نوفمبر)', 'حرارة معتدلة ومسارات أسهل، مثالي للمشي'],
          ['🌧️ الموسم الحار والمعرّض للأعاصير (ديسمبر إلى مارس)', 'أمطار غزيرة ورطوبة عالية وخطر أعاصير'],
          ['🦜 طوال السنة', 'زقزقة الطيور المستوطنة نشطة بشكل خاص في الصباح الباكر'],
          ['🚵 الموسم الانتقالي', 'بديل هادئ جيد للمشي وركوب الدراجات الجبلية'],
        ],
        'horairesTitle': '⏰ التصوير والمواعيد',
        'momentHeader': 'اللحظة',
        'horaires': [
          ['🌅 شروق الشمس', 'ضباب صباحي يتسلل بين أشجار السرخس العملاقة'],
          ['🌇 غروب الشمس', 'ضوء ذهبي يتسلل عبر المظلة الكثيفة'],
          ['📸 الكاميرا', 'يشكّل قلب فارينو، الحوض المنحوت في الصخر، مشهدًا لافتًا'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات أساسية',
        'infos': [
          [Icons.terrain, "4535 هكتارًا من الغابة الاستوائية في وسط الجزيرة الكبرى"],
          [Icons.pets_outlined, "موطن طائر الكاغو وحمامة النوتو وطيور مستوطنة أخرى"],
          [Icons.hiking, "مسارات مرقّمة للمشي وركوب الدراجات، يُصل إليها عبر مسلك من فارينو"],
          [Icons.park_outlined, "ممر مميز من أشجار السرخس العملاقة"],
          [Icons.water_outlined, "قلب فارينو، حوض طبيعي نحتته مياه النهر"],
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
          ['غابة داينتري المطيرة (أستراليا) 🇦🇺', 'واحدة من أقدم الغابات المطيرة في العالم، غنية بالأنواع المستوطنة.'],
          ['متنزه مونتيفيردي الوطني (كوستاريكا) 🇨🇷', 'غابة سحابية مرتفعة تشتهر بتنوعها البيولوجي الاستثنائي.'],
          ['غابات غينيا الجديدة (بابوا غينيا الجديدة) 🇵🇬', 'كتلة غابية استوائية أخرى في جنوب المحيط الهادئ غنية بالتوطن.'],
        ],
        'altInfo': {
          'titre': 'متنزه السرخسيات الكبرى',
          'titreAffichage': 'متنزه السرخسيات الكبرى - الغابة الاستوائية في فارينو',
          'image': 'assets/images/parc_grandes_fougeres_farino/1.webp',
          'typeAcces': 'متنزه إقليمي / منطقة محمية تابعة للمقاطعة الجنوبية',
          'histoire': 'أُنشئ متنزه السرخسيات الكبرى لحماية إحدى آخر الكتل الكبرى من الغابة الاستوائية الرطبة في الجزيرة الكبرى، ويمتد على 4535 هكتارًا عند ملتقى بلديات فارينو ومواندو وساراميا. يُصل إليه عبر مسلك ترابي بطول ستة كيلومترات من قرية فارينو، وقد جُهّز للمشي وركوب الدراجات الجبلية، ويؤوي حياة برية مستوطنة لافتة، منها طائر الكاغو، رمز كاليدونيا الجديدة المجنح، وحمامة النوتو، أكبر حمامة شجرية في العالم.',
          'saviezVous': 'هل تعلم أن المتنزه يستمد اسمه من ممر مذهل من أشجار السرخس العملاقة التي يبلغ ارتفاع بعضها عدة أمتار.',
          'photoAstuce': 'يُعد قلب فارينو، الحوض ذو الشكل الفريد الذي نحتته مياه النهر في الصخر، من أكثر مشاهد المتنزه جاذبية للتصوير.',
          'photosVerticales': [
            'assets/images/parc_grandes_fougeres_farino/1.webp',
            'assets/images/parc_grandes_fougeres_farino/2.jpg',
            'assets/images/parc_grandes_fougeres_farino/3.webp',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': 'Grandes Fougères Park 🌿',
        'pageTitle': 'Grandes Fougères Park : Farino\'s tropical rainforest',
        'introTitle': '🇫🇷 The green heart of New Caledonia\'s main island',
        'introText': 'Covering 4,535 hectares of tropical rainforest, the Parc des Grandes Fougères spreads across the municipalities of Farino, Moindou and Sarraméa, at the crossroads of New Caledonia\'s central mountains.',
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Farino, New Caledonia', 'A taste of the Pacific\'s tropical rainforests'],
          ['4,535 protected hectares', 'Reached via a 6 km track from Farino village'],
        ],
        'saisonsTitle': '📅 Best seasons',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Mood & Tips',
        'saisons': [
          ['☀️ Dry season (April to November)', 'Moderate heat and easier trails, ideal for hiking'],
          ['🌧️ Hot, cyclone-prone season (December to March)', 'Heavy rain, high humidity and cyclone risk'],
          ['🦜 Year-round', 'Endemic birdsong is especially lively early in the morning'],
          ['🚵 Shoulder season', 'A good quieter alternative for hiking and mountain biking'],
        ],
        'horairesTitle': '⏰ Photography & timing',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Sunrise', 'Morning mist drifting among the tree ferns'],
          ['🌇 Sunset', 'Golden light filtering through the dense canopy'],
          ['📸 Camera', 'The Cœur de Farino, a basin carved into the rock, makes a striking subject'],
        ],
        'galerieTitle': '📸 Gallery',
        'infosTitle': '📋 Good to know',
        'infos': [
          [Icons.terrain, "4,535 hectares of rainforest at the centre of New Caledonia\'s main island"],
          [Icons.pets_outlined, "Home to the kagu, the imperial pigeon and other endemic birds"],
          [Icons.hiking, "Marked trails for hikers and mountain bikers, reached via a track from Farino"],
          [Icons.park_outlined, "A signature avenue of giant tree ferns"],
          [Icons.water_outlined, "The Cœur de Farino, a natural basin carved out by the river"],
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
          ['Daintree Rainforest (Australia) 🇦🇺', 'One of the world\'s oldest rainforests, rich in endemic species.'],
          ['Monteverde National Park (Costa Rica) 🇨🇷', 'A highland cloud forest famous for exceptional biodiversity.'],
          ['Forests of New Guinea (Papua New Guinea) 🇵🇬', 'Another tropical forest massif of the South Pacific, rich in endemism.'],
        ],
        'altInfo': {
          'titre': 'Parc des Grandes Fougères',
          'titreAffichage': 'Parc des Grandes Fougères - Farino\'s tropical rainforest',
          'image': 'assets/images/parc_grandes_fougeres_farino/1.webp',
          'typeAcces': 'Provincial park / Protected area of the Southern Province',
          'histoire': 'Created to protect one of the last large tracts of tropical rainforest on New Caledonia\'s main island, the Parc des Grandes Fougères covers 4,535 hectares at the junction of the Farino, Moindou and Sarraméa municipalities. Reached by a six-kilometre track from Farino village, it has been laid out for hiking and mountain biking, and shelters remarkable endemic wildlife, including the kagu, New Caledonia\'s winged emblem, and the imperial pigeon, the world\'s largest arboreal pigeon.',
          'saviezVous': 'Did you know the park takes its name from a striking avenue of giant tree ferns, some standing several metres tall.',
          'photoAstuce': 'The Cœur de Farino, an oddly shaped basin carved into the rock by the river, is one of the park\'s most photogenic subjects.',
          'photosVerticales': [
            'assets/images/parc_grandes_fougeres_farino/1.webp',
            'assets/images/parc_grandes_fougeres_farino/2.jpg',
            'assets/images/parc_grandes_fougeres_farino/3.webp',
          ]
        }
      };
    } else {
      return {
        'title': 'Parc des Grandes Fougères 🌿',
        'pageTitle': 'Parc des Grandes Fougères : la forêt tropicale de Farino',
        'introTitle': '🇫🇷 Le cœur vert de la Grande Terre calédonienne',
        'introText': 'Avec ses 4 535 hectares de forêt tropicale humide, le Parc des Grandes Fougères s\'étend sur les communes de Farino, Moindou et Sarraméa, au carrefour des montagnes du centre de la Nouvelle-Calédonie.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Farino, Nouvelle-Calédonie', 'Un air des forêts tropicales humides du Pacifique'],
          ['4 535 hectares protégés', 'Accès par une piste de 6 km depuis le village de Farino'],
        ],
        'saisonsTitle': '📅 Meilleures saisons',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & Conseils',
        'saisons': [
          ['☀️ Saison sèche (avril à novembre)', 'Chaleur modérée et sentiers plus praticables, idéale pour la randonnée'],
          ['🌧️ Saison chaude et cyclonique (décembre à mars)', 'Fortes pluies, humidité élevée et risque cyclonique'],
          ['🦜 Toute l\'année', 'Chants des oiseaux endémiques particulièrement actifs tôt le matin'],
          ['🚵 Intersaison', 'Bonne alternative pour la randonnée et le VTT, avec moins de monde'],
        ],
        'horairesTitle': '⏰ Photographie & horaires',
        'momentHeader': 'Moment',
        'horaires': [
          ['🌅 Lever du soleil', 'Brume matinale flottant entre les fougères arborescentes'],
          ['🌇 Coucher du soleil', 'Lumière dorée filtrant à travers la canopée dense'],
          ['📸 Appareil photo', 'Le Cœur de Farino, vasque sculptée dans la roche, offre un sujet spectaculaire'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Indispensables & infos',
        'infos': [
          [Icons.terrain, "4 535 hectares de forêt tropicale au centre de la Grande Terre"],
          [Icons.pets_outlined, "Habitat du cagou, du notou et d\'autres oiseaux endémiques"],
          [Icons.hiking, "Sentiers balisés pour randonneurs et vététistes, accès par piste depuis Farino"],
          [Icons.park_outlined, "Allée emblématique de fougères arborescentes géantes"],
          [Icons.water_outlined, "Le Cœur de Farino, vasque naturelle creusée par la rivière"],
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
          ['Forêt tropicale de Daintree (Australie) 🇦🇺', 'Une des plus anciennes forêts tropicales du monde, riche en espèces endémiques.'],
          ['Parc national de Monteverde (Costa Rica) 🇨🇷', 'Forêt humide d\'altitude célèbre pour sa biodiversité exceptionnelle.'],
          ['Forêts de Nouvelle-Guinée (Papouasie-Nouvelle-Guinée) 🇵🇬', 'Autre massif forestier tropical du Pacifique sud riche en endémisme.'],
        ],
        'altInfo': {
          'titre': 'Parc des Grandes Fougères',
          'titreAffichage': 'Parc des Grandes Fougères - La forêt tropicale de Farino',
          'image': 'assets/images/parc_grandes_fougeres_farino/1.webp',
          'typeAcces': 'Parc provincial / Aire protégée de la Province Sud',
          'histoire': 'Créé pour protéger l\'un des derniers grands massifs de forêt tropicale humide de la Grande Terre, le Parc des Grandes Fougères s\'étend sur 4 535 hectares à la jonction des communes de Farino, Moindou et Sarraméa. Accessible par une piste de six kilomètres depuis le village de Farino, il a été aménagé pour la randonnée et le VTT, et abrite une faune endémique remarquable, dont le cagou, emblème ailé de la Nouvelle-Calédonie, et le notou, le plus grand pigeon arboricole du monde.',
          'saviezVous': 'Saviez-vous que le parc doit son nom à une allée spectaculaire de fougères arborescentes géantes, certaines hautes de plusieurs mètres.',
          'photoAstuce': 'Le Cœur de Farino, une vasque à la forme singulière creusée dans la roche par la rivière, est l\'un des sujets les plus photogéniques du parc.',
          'photosVerticales': [
            'assets/images/parc_grandes_fougeres_farino/1.webp',
            'assets/images/parc_grandes_fougeres_farino/2.jpg',
            'assets/images/parc_grandes_fougeres_farino/3.webp',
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