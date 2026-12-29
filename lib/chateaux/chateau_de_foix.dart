import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeFoixPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeFoixPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeFoixPage> createState() => _ChateauDeFoixPageState();
}

class _ChateauDeFoixPageState extends State<ChateauDeFoixPage> {
  late Color _currentColor;
  late String _currentLang;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _currentLang = widget.languageCode;
  }

  void _toggleLanguage() {
    setState(() {
      if (_currentLang == 'fr') {
        _currentLang = 'en';
      } else if (_currentLang == 'en') {
        _currentLang = 'ar';
      } else {
        _currentLang = 'fr';
      }
    });
  }

  List<Map<String, dynamic>> _generateDynamicMonths(String lang) {
    final List<Map<String, Color>> baseSeasonData = [
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.green},
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.orange},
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

  Map<String, dynamic> _getLocalizedChateauData() {
    if (_currentLang == 'ar') {
      return {
        'pageTitle': 'قلعة فوا: حصن الكونتات',
        'bestMonthsTitle': 'مستويات الازدحام والفترات المثالية للزيارة',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ تنبيه: يرجى التحقق من حالة الطقس في أول الشهر، منتصف الشهر وآخر الشهر.',
        'legendeVert': '🟢 أخضر: فترة مثالية (ازدحام قليل وطقس ممتاز)',
        'legendeOrange': '🟠 برتقالي: ازدحام متوسط (فترة انتقالية، يتطلب حجزاً مسبقاً)',
        'legendeRouge': '🔴 أحمر: ازدحام شديد (ذروة السياحة)',
        'legendeGris': '⚪ رمادي: فترة منخفضة الموسم (طقس بارد أو ممطر، لكنها مثالية لتجنب الحشود الكبيرة)',
        'horairesTitle': 'مواعيد العمل والإغلاق',
        'horairesContent': '''
• معظم أيام السنة: 
  من 10:00 صباحاً حتى 5:30 مساءً.

• صيف 2027 (5 يوليو - 29 أغسطس): 
  من 10:00 صباحاً حتى 7:30 مساءً يومياً.

• 28 يونيو - 4 يوليو و13 - 19 سبتمبر 2027: 
  من 10:00 حتى 6:00 مساءً (7:30 في عطلة نهاية الأسبوع).

• يناير (4 - 31): 
  مفتوحة السبت والأحد فقط.

• فترات أخرى: 
  تُغلق بعض أيام الاثنين، راجع التقويم الرسمي.

• تُغلق القلعة قبل المتحف بـ30 دقيقة.''',
        'parkingTitle': 'الوصول والمواقف والأسعار',
        'parkingContent': '''
• موقف السيارات: 
  لا يوجد موقف عند القلعة. مواقف في المدينة، بعضها مجاني، على بعد أقل من 10 دقائق مشياً.

• المشي: 
  حوالي 10 دقائق على طريق مرصوف ومنحدر. محطة قطار فوا على بعد 10 دقائق.

• الأسعار (2 نوفمبر 2026 - 28 فبراير 2027): 
  البالغون: 12.50 يورو | من 5 إلى 17 سنة: 9 يورو | الطلاب: 10 يورو | العائلة (2+2): 40 يورو.

• الموسم المرتفع: 
  أسعار أعلى، راجع الموقع الرسمي.

• إمكانية الوصول: 
  المتحف مهيأ للكراسي المتحركة، دون الأبراج والقلعة. يُمنع دخول الحيوانات.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: تحقق من الطقس والأسعار وتقويم الفتح قبل زيارة قلعة فوا.',
        'chateauInfo': {
          'titre': 'Château de Foix, 09000 Foix',
          'titreAffichage': 'قلعة فوا',
          'image': 'assets/chateaux/foix/1.webp',
          'typeAcces': 'مدفوع / القلعة والمتحف',
          'histoire': 'تقوم قلعة فوا على صخرة تشرف على المدينة، وكانت معقل كونتات فوا الذين تعود سلالتهم إلى نحو عام 1000. خلال الحملة الصليبية على الألبيجيين عجز سيمون دو مونفور عن الاستيلاء عليها. وترك غاستون فيبوس، أشهر أفراد السلالة، بصمته في القرن الرابع عشر. ثم ارتبطت الكونتية بالتاج الفرنسي حين أصبح هنري دو نافار الملك هنري الرابع عام 1589. واستُخدمت القلعة لاحقاً سجناً قبل أن تصبح متحفاً.',
          'saviezVous': 'أُعيد بناء منجنيق بالحجم الطبيعي بارتفاع 16 متراً في القلعة باستخدام تقنيات ذلك العصر.',
          'photoAstuce': 'التقط الأبراج الثلاثة بصورة عمودية من ضفاف نهر أرييج، ويُفضل في آخر النهار.',
          'photosVerticales': [
            'assets/chateaux/foix/1.webp',
            'assets/chateaux/foix/2.jpg',
            'assets/chateaux/foix/3.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Foix : Fortress of the Counts',
        'bestMonthsTitle': 'Crowd Levels & Best Times to Visit',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Note: Please check weather conditions at early, mid, and late month periods.',
        'legendeVert': '🟢 Green: Ideal period (low crowds and great weather)',
        'legendeOrange': '🟠 Orange: Moderate crowds (transition period, advance booking recommended)',
        'legendeRouge': '🔴 Red: Heavy crowds (peak tourism)',
        'legendeGris': '⚪ Grey: Low season period (cooler or rainy weather, but ideal for avoiding massive crowds)',
        'horairesTitle': 'Opening Hours & Closures',
        'horairesContent': '''
• Most of the year: 
  10:00 am – 5:30 pm.

• Summer 2027 (July 5 - August 29): 
  10:00 am – 7:30 pm daily.

• June 28 - July 4 and September 13 - 19, 2027: 
  10:00 am – 6:00 pm (7:30 pm on weekends).

• January (4 - 31): 
  Open Saturdays and Sundays only.

• Other periods: 
  Closed some Mondays, check the official calendar.

• The castle closes 30 minutes before the museum.''',
        'parkingTitle': 'Access, Parking & Rates',
        'parkingContent': '''
• Parking: 
  None at the castle. Car parks in town, some free, less than 10 minutes' walk.

• On foot: 
  About 10 minutes on a steep cobbled path. Foix station is 10 minutes away.

• Rates (Nov 2, 2026 - Feb 28, 2027): 
  Adult: €12.50 | Ages 5-17: €9 | Student: €10 | Family (2+2): €40.

• High season: 
  Higher rates, check the official website.

• Accessibility: 
  Museum is wheelchair accessible, towers and castle are not. No animals.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: Check the weather, prices and opening calendar before visiting Foix Castle.',
        'chateauInfo': {
          'titre': 'Château de Foix, 09000 Foix',
          'titreAffichage': 'Foix Castle',
          'image': 'assets/chateaux/foix/1.webp',
          'typeAcces': 'Paid / Castle & Museum',
          'histoire': 'Standing on a rock above the town, Foix Castle was the stronghold of the Counts of Foix, a dynasty dating back to around the year 1000. During the Albigensian Crusade, Simon de Montfort failed to take it. Gaston Fébus, the most famous member of the line, left his mark in the 14th century. The county was then linked to the French crown when Henry of Navarre became Henry IV in 1589. The castle later served as a prison before becoming a museum.',
          'saviezVous': 'A full-size trebuchet, 16 metres high, was rebuilt at the castle using period techniques.',
          'photoAstuce': 'Frame the three towers vertically from the banks of the Ariège river, ideally late in the day.',
          'photosVerticales': [
            'assets/chateaux/foix/1.webp',
            'assets/chateaux/foix/2.jpg',
            'assets/chateaux/foix/3.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Foix : Forteresse des comtes',
        'bestMonthsTitle': 'Calendrier d’affluence et de saisonnalité',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Attention : Veuillez vérifier la météo début mois, mi-mois et fin mois.',
        'legendeVert': '🟢 Vert : Période idéale (peu d’affluence et météo agréable)',
        'legendeOrange': '🟠 Orange : Affluence modérée (période de transition, réservation conseillée)',
        'legendeRouge': '🔴 Rouge : Forte affluence (pic touristique)',
        'legendeGris': '⚪ Gris : Basse saison (météo fraîche ou pluvieuse, mais idéal pour éviter la foule)',
        'horairesTitle': 'Horaires d\'ouverture',
        'horairesContent': '''
• Une grande partie de l'année : 
  De 10h00 à 17h30.

• Été 2027 (5 juillet - 29 août) : 
  De 10h00 à 19h30 tous les jours.

• 28 juin - 4 juillet et 13 - 19 septembre 2027 : 
  De 10h00 à 18h00 (19h30 le week-end).

• Janvier (4 - 31) : 
  Ouvert le samedi et le dimanche uniquement.

• Autres périodes : 
  Certains lundis fermés, consultez le calendrier officiel.

• Le château ferme 30 minutes avant le musée.''',
        'parkingTitle': 'Accès, parking & tarifs',
        'parkingContent': '''
• Parking : 
  Aucun au château. Parkings en ville, dont des gratuits à moins de 10 minutes à pied.

• Accès à pied : 
  Environ 10 minutes, sol pavé et en pente. Gare de Foix à 10 minutes.

• Tarifs (2 nov. 2026 - 28 fév. 2027) : 
  Adulte : 12,50 € | 5 à 17 ans : 9 € | Étudiant : 10 € | Famille (2+2) : 40 €.

• Haute saison : 
  Tarifs plus élevés, à vérifier sur le site officiel.

• Accessibilité : 
  Musée accessible en fauteuil roulant, pas les tours ni le château. Animaux non admis.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Vérifiez la météo, les tarifs et le calendrier d\'ouverture avant de visiter le château de Foix.',
        'chateauInfo': {
          'titre': 'Château de Foix, 09000 Foix',
          'titreAffichage': 'Le château de Foix',
          'image': 'assets/chateaux/foix/1.webp',
          'typeAcces': 'Payant / Château et musée',
          'histoire': 'Perché sur un rocher au-dessus de la ville, le château de Foix fut la place forte des comtes de Foix, dont la dynastie remonte aux environs de l\'an mil. Pendant la croisade contre les Albigeois, Simon de Montfort ne parvint pas à s\'en emparer. Gaston Fébus, la figure la plus célèbre de la lignée, marqua son histoire au XIVe siècle. Le comté fut ensuite lié à la couronne de France avec Henri de Navarre, devenu Henri IV en 1589. Le château servit plus tard de prison avant de devenir un musée.',
          'saviezVous': 'Saviez-vous qu\'un trébuchet de 16 mètres, grandeur nature, a été reconstruit au château avec des techniques d\'époque ?',
          'photoAstuce': 'Cadrez les trois tours à la verticale depuis les bords de l\'Ariège, idéalement en fin de journée.',
          'photosVerticales': [
            'assets/chateaux/foix/1.webp',
            'assets/chateaux/foix/2.jpg',
            'assets/chateaux/foix/3.jpg',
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

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _currentLang == 'ar';
    final data = _getLocalizedChateauData();
    final months = data['months'] as List;
    final chateauInfo = data['chateauInfo'] as Map<String, dynamic>;
    final verticalPhotos = chateauInfo['photosVerticales'] as List<String>;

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
                  // Ligne 1 : Bouton retour et Titre sur toute la largeur
                  Row(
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
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // En dessous : Langue uniquement
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // BOUTON DE CHANGEMENT DE LANGUE ULTRA JOLIE
                      GestureDetector(
                        onTap: _toggleLanguage,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                _currentColor.withOpacity(0.25),
                                _currentColor.withOpacity(0.05),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _currentColor.withOpacity(0.6),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _currentColor.withOpacity(0.15),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.language,
                                color: _currentColor,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _currentLang.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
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
                      chateauInfo['image'],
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

                  // AVERTISSEMENT MÉTÉO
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
                          chateauInfo['titreAffichage'],
                          style: const TextStyle(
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
                            chateauInfo['typeAcces'],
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

                  // 2. HISTOIRE DÉTAILLÉE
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
                          chateauInfo['histoire'],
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
                      onPressed: () => _openMap(chateauInfo['titre']),
                      icon: const Icon(Icons.map, size: 18),
                      label: Text(
                        data['mapsLabel'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. SAVIEZ-VOUS ?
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
                            Text(
                              data['saviezVousLabel'],
                              style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          chateauInfo['saviezVous'],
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

                  // 4. ASTUCE PHOTO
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
                            Text(
                              data['photoAstuceLabel'],
                              style: const TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          chateauInfo['photoAstuce'],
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

                  // 5. CALENDRIER D'AFFLUENCE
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
                                      Column(
                                        children: [
                                          Text(data['periodStart'], style: const TextStyle(color: Colors.white54, fontSize: 10)),
                                          const SizedBox(height: 4),
                                          Container(width: 16, height: 16, decoration: BoxDecoration(color: m['top'], shape: BoxShape.circle)),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(data['periodMid'], style: const TextStyle(color: Colors.white54, fontSize: 10)),
                                          const SizedBox(height: 4),
                                          Container(width: 16, height: 16, decoration: BoxDecoration(color: m['mid'], shape: BoxShape.circle)),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(data['periodEnd'], style: const TextStyle(color: Colors.white54, fontSize: 10)),
                                          const SizedBox(height: 4),
                                          Container(width: 16, height: 16, decoration: BoxDecoration(color: m['bot'], shape: BoxShape.circle)),
                                        ],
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

                  // 6. HORAIRES D'OUVERTURE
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
                        Row(
                          children: [
                            Icon(Icons.access_time, color: _currentColor, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              data['horairesTitle'],
                              style: TextStyle(
                                color: _currentColor,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data['horairesContent'],
                          style: const TextStyle(
                            color: Color(0xFFB0B4C3),
                            fontSize: 12,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 7. PARKINGS & TARIFS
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
                        Row(
                          children: [
                            Icon(Icons.local_parking, color: _currentColor, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              data['parkingTitle'],
                              style: TextStyle(
                                color: _currentColor,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data['parkingContent'],
                          style: const TextStyle(
                            color: Color(0xFFB0B4C3),
                            fontSize: 12,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 8. GALERIE PHOTOS VERTICALES
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: verticalPhotos.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        width: double.infinity,
                        height: 380,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            verticalPhotos[index],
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
                    },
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
}