import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class CanyonRiviereMoustiquePage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const CanyonRiviereMoustiquePage({
    super.key,
    this.languageCode = 'fr',
    this.themeColor = const Color(0xFF2E8B6F),
  });

  @override
  State<CanyonRiviereMoustiquePage> createState() => _CanyonRiviereMoustiquePageState();
}

class _CanyonRiviereMoustiquePageState extends State<CanyonRiviereMoustiquePage> {
  late Color _currentColor;
  late String _currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLanguageCode = widget.languageCode;
  }

  @override
  void didUpdateWidget(covariant CanyonRiviereMoustiquePage oldWidget) {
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
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},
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
        'title': "وادي نهر موستيك 🏞️",
        'pageTitle': "نهر موستيك : الوادي الاستوائي في بوتي بورغ",
        'introTitle': "🇫🇷 ممر أخضر في باس تير",
        'introText': "نهر صافٍ وجدران تغطيها النباتات ومقطع للسباحة في قلب الغابة الاستوائية في بوتي بورغ.",
        'translationsTitle': "التناظر والمنطقة",
        'saisonsTitle': "📅 أفضل المواسم",
        'saisonHeader': "الموسم",
        'conseilsHeader': "الأجواء والنصائح",
        'horairesTitle': "⏰ التصوير والأوقات",
        'momentHeader': "الوقت",
        'galerieTitle': "📸 لمحة عن المكان",
        'infosTitle': "📋 الضروريات والمعلومات",
        'bestMonthsTitle': "تقويم الظروف (تقريبي)",
        'periodStart': "أول الشهر",
        'periodMid': "منتصف الشهر",
        'periodEnd': "آخر الشهر",
        'legendeNote': "⚠️ تنبيه : قد يحدث فيضان مفاجئ حتى لو لم تمطر في مكانك.",
        'legendeVert': "🟢 أخضر : موسم جاف وظروف ملائمة عموماً",
        'legendeOrange': "🟠 برتقالي : فترة انتقالية، توخَّ الحذر",
        'legendeRouge': "🔴 أحمر : موسم الأمطار والأعاصير، يُنصح بتجنبه",
        'mapsLabel': "فتح في الخرائط",
        'avertissementMeteo': "⚠️ تنبيه : تحقق من الطقس قبل الانطلاق. تراجع إذا أمطرت أو تعكر الماء أو ارتفع.",
        'histoireLabel': "الموقع بالتفصيل",
        'saviezVousLabel': "هل كنت تعلم ؟",
        'photoAstuceLabel': "📸 نصيحة لأفضل صورة",
        'similarPlacesTitle': "🌍 أماكن مشابهة في الخارج (خارج فرنسا)",
        'translations': [
          ["غوادلوب، باس تير", "وادٍ استوائي ضيق وسط الغابة"],
          ["نهر بين جدران صخرية", "مسير ثم عبور سباحةً"],
        ],
        'saisons': [
          ["☀️ ديسمبر إلى أبريل", "الموسم الجاف، أنسب فترة"],
          ["🌦️ مايو ويونيو", "فترة انتقالية : راقب الطقس"],
          ["🌧️ يوليو إلى نوفمبر", "أمطار وأعاصير : خطر فيضان مرتفع"],
        ],
        'horaires': [
          ["🌅 الصباح الباكر", "زحام أقل في الوادي"],
          ["📸 الكاميرا", "عدسة واسعة وحقيبة مقاومة للماء"],
        ],
        'similarPlaces': [
          ["وادي تيتو (دومينيكا) 🇩🇲", "وادٍ ضيق في غابة استوائية يُستكشف سباحةً."],
          ["وادي سوموتو (نيكاراغوا) 🇳🇮", "جدران صخرية ومقاطع طويلة داخل الماء."],
        ],
        'infos': [
          [Icons.pool, "يجب إتقان السباحة : الماء عميق في جزء من الوادي"],
          [Icons.map_outlined, "نقطة الانطلاق المقترحة : موقف حلقة ديبورد"],
          [Icons.terrain, "حوالي 4 كم ذهاباً وإياباً، خصص 3 ساعات"],
          [Icons.warning_amber, "منحدر شديد وزلق، لا يناسب المبتدئين"],
          [Icons.lock_outline, "المدخل القديم عبر دوكيري يُقال إنه خاص : احترم الملكيات"],
        ],
        'months': _generateDynamicMonths('ar'),
        'altInfo': {
          'titre': "Canyon de la Rivière Moustique, Petit-Bourg, Guadeloupe",
          'titreAffichage': "وادي نهر موستيك - بوتي بورغ",
          'typeAcces': "مسير مائي / باس تير",
          'histoire': "ينبع نهر موستيك من مرتفع مورن موستيك في المنتزه الوطني لغوادلوب. وفي بلدية بوتي بورغ يعبر ممراً ضيقاً يجب اجتيازه سباحةً، وينتهي بشلال صغير بين صخرتين كبيرتين.",
          'saviezVous': "هل تعلم أن اجتياز الممر سباحةً لا يستغرق سوى 5 إلى 10 دقائق تقريباً ؟",
          'photoAstuce': "تقدم قليلاً نحو أعلى النهر : شجرة ساقطة عبر المجرى تشكل مقدمة جميلة للصورة.",
          'image': 'assets/images/canyon_riviere_moustique_petit_bourg/5.webp',
          'photosVerticales': [
            'assets/images/canyon_riviere_moustique_petit_bourg/1.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/2.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/3.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/4.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/5.webp'

          ],
        },
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'title': "Moustique River Canyon 🏞️",
        'pageTitle': "Moustique River : The Tropical Canyon of Petit-Bourg",
        'introTitle': "🇫🇷 A green corridor in Basse-Terre",
        'introText': "A clear river, walls draped in vegetation and a swim through the heart of the Petit-Bourg rainforest.",
        'translationsTitle': "Analogy & Region",
        'saisonsTitle': "📅 Best Seasons",
        'saisonHeader': "Season",
        'conseilsHeader': "Ambience & Advice",
        'horairesTitle': "⏰ Photography & Hours",
        'momentHeader': "Time",
        'galerieTitle': "📸 Place Overview",
        'infosTitle': "📋 Essentials & Info",
        'bestMonthsTitle': "Conditions Calendar (indicative)",
        'periodStart': "Early Month",
        'periodMid': "Mid Month",
        'periodEnd': "Late Month",
        'legendeNote': "⚠️ Warning : a flash flood can occur even when it is not raining where you are.",
        'legendeVert': "🟢 Green : dry season, generally favourable",
        'legendeOrange': "🟠 Orange : transition period, take care",
        'legendeRouge': "🔴 Red : rainy and hurricane season, avoid",
        'mapsLabel': "Open in Maps",
        'avertissementMeteo': "⚠️ Warning : check the weather before leaving. Turn back if it rains or the water turns cloudy or rises.",
        'histoireLabel': "About the site",
        'saviezVousLabel': "Did you know ?",
        'photoAstuceLabel': "📸 Photo Tip",
        'similarPlacesTitle': "🌍 Similar Places Abroad (Outside France)",
        'translations': [
          ["Guadeloupe, Basse-Terre", "A tropical gorge in the middle of the forest"],
          ["Narrow river passage", "A hike followed by a swim"],
        ],
        'saisons': [
          ["☀️ December to April", "Dry season, the most favourable time"],
          ["🌦️ May and June", "Transition : watch the weather"],
          ["🌧️ July to November", "Rain and hurricanes : high flood risk"],
        ],
        'horaires': [
          ["🌅 Early morning", "Fewer people in the canyon"],
          ["📸 Camera", "Wide-angle lens and a dry bag"],
        ],
        'similarPlaces': [
          ["Titou Gorge (Dominica) 🇩🇲", "A narrow rainforest gorge explored by swimming."],
          ["Somoto Canyon (Nicaragua) 🇳🇮", "Rock walls and long stretches in the water."],
        ],
        'infos': [
          [Icons.pool, "You must be able to swim : part of the canyon is out of your depth"],
          [Icons.map_outlined, "Suggested start : Boucle de Desbordes car park"],
          [Icons.terrain, "About 4 km there and back, allow 3 h"],
          [Icons.warning_amber, "Very steep, slippery descent, not for beginners"],
          [Icons.lock_outline, "Old access via Duquerry reported private : respect private property"],
        ],
        'months': _generateDynamicMonths('en'),
        'altInfo': {
          'titre': "Canyon de la Rivière Moustique, Petit-Bourg, Guadeloupe",
          'titreAffichage': "Moustique River Canyon - Petit-Bourg",
          'typeAcces': "River Hike / Basse-Terre",
          'histoire': "The Moustique River rises at Morne Moustique, in the Guadeloupe National Park. In Petit-Bourg it runs through a narrow passage that has to be swum, ending at a small waterfall between two large boulders.",
          'saviezVous': "Did you know the swim through takes only about 5 to 10 minutes ?",
          'photoAstuce': "Go a little further upstream : a fallen tree across the river makes a lovely foreground.",
          'image': 'assets/images/canyon_riviere_moustique_petit_bourg/5.webp',
          'photosVerticales': [
            'assets/images/canyon_riviere_moustique_petit_bourg/1.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/2.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/3.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/4.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/5.webp'
          ],
        },
      };
    } else {
      return {
        'title': "Canyon de la Rivière Moustique 🏞️",
        'pageTitle': "Rivière Moustique : le canyon tropical de Petit-Bourg",
        'introTitle': "🇫🇷 Un couloir de verdure en Basse-Terre",
        'introText': "Une rivière claire, des parois couvertes de végétation et un passage à la nage au cœur de la forêt tropicale de Petit-Bourg.",
        'translationsTitle': "Analogie & Région",
        'saisonsTitle': "📅 Meilleures saisons",
        'saisonHeader': "Saison",
        'conseilsHeader': "Ambiance & Conseils",
        'horairesTitle': "⏰ Photographie & horaires",
        'momentHeader': "Moment",
        'galerieTitle': "📸 Aperçu du lieu",
        'infosTitle': "📋 Indispensables & infos",
        'bestMonthsTitle': "Calendrier des conditions (indicatif)",
        'periodStart': "Début de mois",
        'periodMid': "Milieu de mois",
        'periodEnd': "Fin de mois",
        'legendeNote': "⚠️ Attention : une crue peut survenir même s’il ne pleut pas sur place.",
        'legendeVert': "🟢 Vert : saison sèche, conditions généralement favorables",
        'legendeOrange': "🟠 Orange : période de transition, prudence",
        'legendeRouge': "🔴 Rouge : saison des pluies et des cyclones, à éviter",
        'mapsLabel': "Ouvrir dans Maps",
        'avertissementMeteo': "⚠️ Attention : vérifiez la météo avant de partir. Renoncez en cas de pluie ou si l’eau est trouble ou monte.",
        'histoireLabel': "Le site en détail",
        'saviezVousLabel': "Saviez-vous ?",
        'photoAstuceLabel': "📸 Astuce photo",
        'similarPlacesTitle': "🌍 Endroits similaires à l’étranger (hors de France)",
        'translations': [
          ["Guadeloupe, Basse-Terre", "Une gorge tropicale au milieu de la forêt"],
          ["Rivière encaissée", "Randonnée puis passage à la nage"],
        ],
        'saisons': [
          ["☀️ Décembre à avril", "Saison sèche, la période la plus favorable"],
          ["🌦️ Mai et juin", "Transition : surveillez la météo"],
          ["🌧️ Juillet à novembre", "Pluies et cyclones : risque de crue élevé"],
        ],
        'horaires': [
          ["🌅 Tôt le matin", "Moins de monde dans le canyon"],
          ["📸 Appareil photo", "Grand angle et sac étanche"],
        ],
        'similarPlaces': [
          ["Titou Gorge (Dominique) 🇩🇲", "Gorge étroite en forêt tropicale que l’on parcourt à la nage."],
          ["Canyon de Somoto (Nicaragua) 🇳🇮", "Parois rocheuses et longs passages dans l’eau."],
        ],
        'infos': [
          [Icons.pool, "Il faut savoir nager : on n’a pas pied sur une partie du canyon"],
          [Icons.map_outlined, "Départ conseillé : parking de la Boucle de Desbordes"],
          [Icons.terrain, "Environ 4 km aller-retour, comptez 3 h"],
          [Icons.warning_amber, "Descente très raide et glissante, déconseillée aux débutants"],
          [Icons.lock_outline, "Ancien accès par Duquerry signalé privé : respectez les propriétés"],
        ],
        'months': _generateDynamicMonths('fr'),
        'altInfo': {
          'titre': "Canyon de la Rivière Moustique, Petit-Bourg, Guadeloupe",
          'titreAffichage': "Canyon de la Rivière Moustique - Petit-Bourg",
          'typeAcces': "Randonnée aquatique / Basse-Terre",
          'histoire': "La rivière Moustique prend sa source au Morne Moustique, dans le Parc national de la Guadeloupe. Sur la commune de Petit-Bourg, elle traverse un passage encaissé où il faut nager, avant une petite cascade entre deux gros rochers.",
          'saviezVous': "Saviez-vous que la traversée à la nage ne dure qu’environ 5 à 10 minutes ?",
          'photoAstuce': "Avancez un peu en amont : un arbre tombé en travers de la rivière offre un beau premier plan.",
          'image': 'assets/images/canyon_riviere_moustique_petit_bourg/5.webp',
          'photosVerticales': [
            'assets/images/canyon_riviere_moustique_petit_bourg/1.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/2.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/3.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/4.jpg',
            'assets/images/canyon_riviere_moustique_petit_bourg/5.webp'
          ],
        },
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
                  // EN-TÊTE AVEC BOUTON INTERNATIONAL (SANS FAVORIS)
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