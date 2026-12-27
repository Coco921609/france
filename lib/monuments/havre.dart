import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class HavrePage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const HavrePage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFFD4A373),
  });

  @override
  State<HavrePage> createState() => _HavrePageState();
}

class _HavrePageState extends State<HavrePage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant HavrePage oldWidget) {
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
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},  // Mars
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Avril
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Mai
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Juin
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Juillet
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Août
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},     // Septembre
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},  // Octobre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Novembre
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
        'title': 'كنيسة القديس يوسف في لوهافر',
        'pageTitle': 'كنيسة القديس يوسف : منارة من الخرسانة والضوء',
        'introTitle': '🇫🇷 تحفة معمارية من إعادة إعمار ما بعد الحرب',
        'introText': 'تُعد كنيسة القديس يوسف في لوهافر من أبرز معالم نورماندي. صممها أوغست بيريه، وهي مبنية من الخرسانة المسلحة وترمز إلى إعادة إعمار المدينة بعد الحرب. ويضم برجها المضيء، الذي يبلغ ارتفاعه 107 أمتار، أكثر من 12 ألف قطعة من الزجاج الملون التي تغمر الداخل بضوء متغير.',
        'translationsTitle': 'التناظر والمنطقة',
        'translations': [
          ['نورماندي', 'أجواء تشبه برازيليا (البرازيل)'],
          ['عمارة حديثة', 'ضمن التراث العالمي لليونسكو'],
        ],
        'saisonsTitle': '📅 أفضل المواسم للزيارة',
        'saisonHeader': 'الفصل',
        'conseilsHeader': 'الأجواء والإضاءة',
        'saisons': [
          ['🌸 الربيع', 'فترة موصى بها للاستمتاع بالضوء الطبيعي داخل الكنيسة'],
          ['☀️ الصيف', 'أيام أطول وفرصة أفضل لملاحظة ألوان الزجاج الملون'],
          ['🍂 الخريف', 'يمكن أن تكون الإضاءة جميلة حسب حالة السماء'],
          ['❄️ الشتاء', 'الضوء الطبيعي أقصر وقد تكون السماء غائمة'],
        ],
        'horairesTitle': '⏰ أوقات الزيارة',
        'momentHeader': 'التوقيت',
        'horaires': [
          ['🕘 ساعات الإتاحة المذكورة', 'من 09:00 إلى 19:00؛ يجب التحقق قبل الزيارة لأن المواعيد قد تتغير خلال السنة'],
          ['🙏 أوقات القداديس', 'يُفضّل تجنب الزيارة السياحية أثناء القداديس والاحتفالات الدينية'],
          ['🌇 آخر النهار', 'وقت مقترح لملاحظة انعكاسات الألوان على الخرسانة، بحسب الطقس'],
        ],
        'galerieTitle': '📸 لمحة عن المكان',
        'infosTitle': '📋 معلومات عملية',
        'infos': [
          [Icons.location_on_outlined, 'الموقع: لوهافر، نورماندي، فرنسا'],
          [Icons.access_time, 'المواعيد المذكورة: 09:00–19:00، ويجب التأكد منها مسبقاً'],
          [Icons.euro_symbol, 'الدخول: مجاني ومفتوح وفق المعلومات المقدمة؛ تحقق من شروط الدخول الحالية'],
          [Icons.wb_sunny_outlined, 'تحقق من حالة الطقس قبل الانطلاق'],
          [Icons.account_balance_outlined, 'احترم أوقات القداديس والهدوء داخل مكان العبادة'],
        ],
        'bestMonthsTitle': 'الضوء والظروف الموسمية – مؤشرات عامة',
        'periodStart': 'بداية الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'نهاية الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ هذه مؤشرات عامة وليست توقعاً للطقس أو ضماناً لظروف الإضاءة. تحقق من الطقس والمواعيد قبل الزيارة.',
        'legendeVert': '🟢 ظروف قد تكون مناسبة للضوء الطبيعي (بحسب حالة السماء)',
        'legendeOrange': '🟠 ظروف متغيرة؛ يُنصح بالتحقق من الطقس',
        'legendeRouge': '🔴 قد تكون السماء غائمة أو الظروف غير ملائمة للتصوير',
        'legendeGris': '⚪ لا توجد بيانات آنية؛ تحقق من الظروف قبل السفر',
        'mapsLabel': 'افتح الموقع في الخرائط',
        'avertissementMeteo': '⚠️ قبل الانطلاق، تحقق من حالة الطقس ومن ساعات الزيارة الحالية. قد تتغير المواعيد وشروط الدخول خلال السنة، كما يُرجى تجنب أوقات القداديس.',
        'histoireLabel': 'قصة المكان وتاريخه',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة للتصوير',
        'similarPlacesTitle': '🌍 أماكن مشابهة حول العالم (خارج فرنسا)',
        'similarPlaces': [
          ['كنيسة جامعة طوكيو المسيحية للنساء – اليابان 🇯🇵', 'مثال على العمارة الدينية الحديثة التي تستكشف الأشكال الهندسية والضوء.'],
          ['كاتدرائية كوفنتري – المملكة المتحدة 🇬🇧', 'كاتدرائية أعيد بناؤها بعد الحرب وتشتهر بالزجاج الملون واسع النطاق.'],
          ['كاتدرائية برازيليا – البرازيل 🇧🇷', 'عمل أوسكار نيماير الذي يجعل الخرسانة والضوء عنصرين أساسيين في التصميم.'],
        ],
        'altInfo': {
          'titre': 'Église Saint-Joseph du Havre',
          'titreAffichage': 'كنيسة القديس يوسف في لوهافر – منارة الخرسانة والضوء',
          'image': 'assets/havre/eglise_saint_joseph.jpg',
          'typeAcces': 'كنيسة ومعلم معماري – لوهافر، نورماندي',
          'histoire': 'صمم أوغست بيريه كنيسة القديس يوسف في إطار إعادة إعمار لوهافر بعد الحرب العالمية الثانية. ويجعل استعمال الخرسانة المسلحة والبرج المركزي المرتفع منها معلماً بارزاً في المدينة. يرتفع برج الفانوس إلى 107 أمتار، وتضم نوافذه أكثر من 12 ألف قطعة من الزجاج الملون، فتتغير ألوان الضوء داخل الكنيسة بحسب ضوء النهار والطقس.',
          'saviezVous': 'يبلغ ارتفاع برج الكنيسة 107 أمتار، وتضم نوافذه أكثر من 12 ألف قطعة من الزجاج الملون التي تمنح الداخل ألواناً متغيرة مع حركة الضوء.',
          'photoAstuce': 'استخدم عدسة واسعة الزاوية داخل الكنيسة لإظهار الارتفاع الكامل للبرج. ويمكن تجربة التصوير في نهاية فترة بعد الظهر لالتقاط انعكاسات الزجاج الملون على الخرسانة، إذا سمحت الإضاءة والطقس.',
          'photosVerticales': [
            'assets/havre/eglise_saint_joseph_1.jpg',
            'assets/havre/eglise_saint_joseph_2.jpg',
            'assets/havre/eglise_saint_joseph_3.jpg',
          ]
        }
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': "Saint Joseph's Church, Le Havre",
        'pageTitle': "Saint Joseph's Church: A Lighthouse of Concrete and Light",
        'introTitle': '🇫🇷 An architectural landmark of post-war reconstruction',
        'introText': "Designed by Auguste Perret, Saint Joseph's Church is one of Normandy's most recognisable landmarks and a major symbol of Le Havre's post-war reconstruction. Built in reinforced concrete, its spectacular 107-metre lantern tower contains more than 12,000 pieces of coloured glass, bathing the interior in changing light.",
        'translationsTitle': 'Analogy & Region',
        'translations': [
          ['Normandy', 'An air of Brasília (Brazil)'],
          ['Modern genius', 'UNESCO World Heritage'],
        ],
        'saisonsTitle': '📅 Best seasons to visit',
        'saisonHeader': 'Season',
        'conseilsHeader': 'Atmosphere & light',
        'saisons': [
          ['🌸 Spring', 'Recommended for enjoying natural light inside the church'],
          ['☀️ Summer', 'Longer days offer more opportunity to see the stained-glass colours'],
          ['🍂 Autumn', 'Light can be beautiful depending on cloud conditions'],
          ['❄️ Winter', 'Daylight is shorter and skies may be overcast'],
        ],
        'horairesTitle': '⏰ Visiting times',
        'momentHeader': 'Time',
        'horaires': [
          ['🕘 Published time indication', '09:00–19:00; check before visiting because opening times may change during the year'],
          ['🙏 Church services', 'Avoid sightseeing visits during Mass and religious services'],
          ['🌇 Late afternoon', 'A suggested time to observe coloured reflections on the concrete, weather permitting'],
        ],
        'galerieTitle': '📸 A closer look',
        'infosTitle': '📋 Practical information',
        'infos': [
          [Icons.location_on_outlined, 'Location: Le Havre, Normandy, France'],
          [Icons.access_time, 'Indicated hours: 09:00–19:00; confirm them before your visit'],
          [Icons.euro_symbol, 'Admission: described as free; check current access conditions'],
          [Icons.wb_sunny_outlined, 'Check the weather before setting off'],
          [Icons.account_balance_outlined, 'Respect Mass times and the quiet atmosphere of the place of worship'],
        ],
        'bestMonthsTitle': 'Light and seasonal conditions – general guide',
        'periodStart': 'Early month',
        'periodMid': 'Mid-month',
        'periodEnd': 'Late month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ These are general indications, not a weather forecast or a guarantee of lighting conditions. Check the weather and opening times before travelling.',
        'legendeVert': '🟢 Conditions may be suitable for natural light, depending on the sky',
        'legendeOrange': '🟠 Changeable conditions; checking the forecast is recommended',
        'legendeRouge': '🔴 Cloudy skies or less suitable photography conditions are possible',
        'legendeGris': '⚪ No live data available; check conditions before travelling',
        'mapsLabel': 'Open location in Maps',
        'avertissementMeteo': '⚠️ Before setting off, check the weather and current visiting hours. Opening times and access conditions may change during the year. Please avoid visiting during Mass and religious services.',
        'histoireLabel': 'History and story of the site',
        'saviezVousLabel': 'Did you know?',
        'photoAstuceLabel': '📸 Photography tip',
        'similarPlacesTitle': '🌍 Similar Places Around the World (Outside France)',
        'similarPlaces': [
          ["Chapel of Tokyo Woman's Christian University – Japan 🇯🇵", 'An example of modern religious architecture exploring geometry and light.'],
          ['Coventry Cathedral – United Kingdom 🇬🇧', 'A cathedral rebuilt after the war and renowned for its large-scale stained glass.'],
          ['Cathedral of Brasília – Brazil 🇧🇷', "Oscar Niemeyer's design makes concrete and light central to the architecture."],
        ],
        'altInfo': {
          'titre': "Saint Joseph's Church, Le Havre",
          'titreAffichage': "Saint Joseph's Church, Le Havre – Lighthouse of Concrete and Light",
          'image': 'assets/havre/eglise_saint_joseph.jpg',
          'typeAcces': 'Church and architectural landmark – Le Havre, Normandy',
          'histoire': "Designed by Auguste Perret as part of Le Havre's reconstruction after the Second World War, Saint Joseph's Church is a major symbol of the rebuilt city. Its reinforced-concrete structure and soaring central tower make it a distinctive landmark. The lantern tower rises 107 metres and contains more than 12,000 pieces of coloured glass, creating changing colours inside as daylight and weather shift.",
          'saviezVous': 'The church tower rises 107 metres, and its windows contain more than 12,000 pieces of coloured glass that transform the interior as the daylight changes.',
          'photoAstuce': 'Use a wide-angle lens inside to capture the full height of the tower. Try photographing in the late afternoon to catch coloured reflections on the raw concrete, when the light and weather allow.',
          'photosVerticales': [
            'assets/havre/eglise_saint_joseph_1.jpg',
            'assets/havre/eglise_saint_joseph_2.jpg',
            'assets/havre/eglise_saint_joseph_3.jpg',
          ]
        }
      };
    } else {
      return {
        'title': 'Église Saint-Joseph du Havre',
        'pageTitle': 'Église Saint-Joseph : le phare de béton et de lumière',
        'introTitle': '🇫🇷 Un emblème de la reconstruction d’après-guerre',
        'introText': 'Monument emblématique de la Normandie conçu par Auguste Perret, l’église Saint-Joseph est un symbole majeur de la reconstruction du Havre après la Seconde Guerre mondiale. Construite en béton armé, sa spectaculaire tour-lanterne de 107 mètres abrite plus de 12 000 pièces de vitraux colorés qui baignent l’intérieur d’une lumière changeante.',
        'translationsTitle': 'Analogie & Région',
        'translations': [
          ['Normandie', 'Un air de Brasília (Brésil)'],
          ['Génie moderne', 'Patrimoine mondial de l’UNESCO'],
        ],
        'saisonsTitle': '📅 Meilleures saisons pour visiter',
        'saisonHeader': 'Saison',
        'conseilsHeader': 'Ambiance & lumière',
        'saisons': [
          ['🌸 Printemps', 'Recommandé pour profiter de la lumière naturelle à l’intérieur'],
          ['☀️ Été', 'Journées plus longues pour observer les couleurs des vitraux'],
          ['🍂 Automne', 'La lumière peut être belle selon la couverture nuageuse'],
          ['❄️ Hiver', 'Lumière du jour plus courte et ciel parfois couvert'],
        ],
        'horairesTitle': '⏰ Horaires et meilleurs moments',
        'momentHeader': 'Moment',
        'horaires': [
          ['🕘 Horaires indiqués', '09h00–19h00 ; à confirmer avant la visite car les horaires peuvent changer au cours de l’année'],
          ['🙏 Offices religieux', 'Évitez les visites touristiques pendant les messes et célébrations'],
          ['🌇 Fin d’après-midi', 'Moment conseillé pour observer les reflets colorés sur le béton, selon la météo'],
        ],
        'galerieTitle': '📸 Aperçu du lieu',
        'infosTitle': '📋 Informations pratiques',
        'infos': [
          [Icons.location_on_outlined, 'Lieu : Le Havre, Normandie, France'],
          [Icons.access_time, 'Horaires indiqués : 09h00–19h00, à vérifier avant de partir'],
          [Icons.euro_symbol, 'Tarif : accès indiqué comme libre et gratuit ; vérifier les conditions actuelles'],
          [Icons.wb_sunny_outlined, 'Vérifiez la météo avant de prendre la route'],
          [Icons.account_balance_outlined, 'Respectez les horaires des offices et le calme du lieu de culte'],
        ],
        'bestMonthsTitle': 'Lumière et conditions saisonnières – repères généraux',
        'periodStart': 'Début de mois',
        'periodMid': 'Milieu de mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Ces repères sont généraux : ils ne constituent ni une météo prévisionnelle ni une garantie de luminosité. Vérifiez la météo et les horaires avant votre déplacement.',
        'legendeVert': '🟢 Conditions potentiellement favorables à la lumière naturelle, selon le ciel',
        'legendeOrange': '🟠 Conditions variables ; vérification de la météo conseillée',
        'legendeRouge': '🔴 Ciel couvert ou conditions moins favorables à la photographie possibles',
        'legendeGris': '⚪ Aucune donnée en temps réel ; vérifiez les conditions avant de partir',
        'mapsLabel': 'Ouvrir le lieu dans Maps',
        'avertissementMeteo': '⚠️ Avant de partir, vérifiez la météo ainsi que les horaires de visite en vigueur. Les horaires et les conditions d’accès peuvent évoluer au cours de l’année. Évitez les messes et les offices religieux.',
        'histoireLabel': 'Histoire et récit du lieu',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'similarPlacesTitle': '🌍 Endroits similaires à l’étranger (Hors de France)',
        'similarPlaces': [
          ['Chapelle de l’Université chrétienne des femmes – Tokyo, Japon 🇯🇵', 'Un exemple d’architecture religieuse moderne qui explore les formes géométriques et la lumière.'],
          ['Cathédrale de Coventry – Royaume-Uni 🇬🇧', 'Une cathédrale reconstruite après la guerre et connue pour ses vitraux de grande dimension.'],
          ['Cathédrale de Brasília – Brésil 🇧🇷', 'L’œuvre d’Oscar Niemeyer fait du béton et de la lumière des éléments majeurs de son architecture.'],
        ],
        'altInfo': {
          'titre': 'Église Saint-Joseph du Havre',
          'titreAffichage': 'Église Saint-Joseph du Havre – Le phare de béton et de lumière',
          'image': 'assets/havre/eglise_saint_joseph.jpg',
          'typeAcces': 'Église et monument architectural – Le Havre, Normandie',
          'histoire': 'Conçue par Auguste Perret dans le cadre de la reconstruction du Havre après la Seconde Guerre mondiale, l’église Saint-Joseph est devenue l’un des grands symboles de la ville reconstruite. Sa structure en béton armé et sa tour centrale élancée en font un repère architectural remarquable. La tour-lanterne atteint 107 mètres et accueille plus de 12 000 pièces de vitraux colorés, qui transforment la lumière intérieure selon l’heure et les conditions du ciel.',
          'saviezVous': 'La tour de l’église culmine à 107 mètres et ses vitraux sont composés de plus de 12 000 pièces de verre coloré, qui font évoluer les couleurs de l’intérieur au fil de la lumière du jour.',
          'photoAstuce': 'Utilisez un objectif grand angle à l’intérieur pour capturer toute la verticalité de la tour. Essayez la fin d’après-midi pour profiter des reflets colorés sur le béton brut, lorsque la lumière et la météo le permettent.',
          'photosVerticales': [
            'assets/havre/eglise_saint_joseph_1.jpg',
            'assets/havre/eglise_saint_joseph_2.jpg',
            'assets/havre/eglise_saint_joseph_3.jpg',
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
                  // EN-TÊTE : retour + langue, puis le titre sur sa propre ligne
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 14, 8, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Icon(
                            isRtl ? Icons.arrow_forward_ios : Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        GestureDetector(
                          onTap: _toggleLanguage,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                            decoration: BoxDecoration(
                              color: _currentColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: _currentColor.withOpacity(0.4)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.language, color: _currentColor, size: 17),
                                const SizedBox(width: 6),
                                Text(
                                  _currentLanguageCode.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      data['pageTitle'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        height: 1.3,
                        letterSpacing: 0.15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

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
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(leftVal, style: GoogleFonts.montserrat(color: color, fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(width: 12),
          const Icon(Icons.arrow_forward, color: Colors.white24, size: 16),
          const SizedBox(width: 12),
          Expanded(child: Text(rightVal, style: GoogleFonts.montserrat(color: Colors.white70, fontSize: 15))),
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