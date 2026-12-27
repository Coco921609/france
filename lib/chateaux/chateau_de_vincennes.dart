import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeVincennesPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeVincennesPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeVincennesPage> createState() => _ChateauDeVincennesPageState();
}

class _ChateauDeVincennesPageState extends State<ChateauDeVincennesPage> {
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
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.green},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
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
        'pageTitle': 'قصر فانسان : مقر الملوك',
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
• 21 مايو - 22 سبتمبر: 
  من 10:00 صباحاً حتى 6:00 مساءً.

• 23 سبتمبر - 20 مايو: 
  من 10:00 صباحاً حتى 5:00 مساءً.

• من عيد الفصح حتى 20 مايو: 
  حتى 6:00 مساءً في عطلات نهاية الأسبوع والأعياد.

• آخر دخول: 
  قبل 45 دقيقة من الإغلاق.

• أيام الإغلاق السنوي: 
  1 يناير و1 مايو و25 ديسمبر.''',
        'parkingTitle': 'الوصول والمواقف والأسعار',
        'parkingContent': '''
• المترو وقطار RER: 
  المترو 1، محطة Château de Vincennes (المخرج 2) | RER A، محطة Vincennes (المخرج 1) | الحافلتان 46 و56.

• موقف السيارات: 
  Cour des Maréchaux أو الموقف البلدي Château-Marigny. الوقوف داخل الأسوار مخصص لحاملي بطاقة الإعاقة الفرنسية (CMI).

• التذاكر: 
  السعر الكامل: 13 يورو | المجموعات (20 شخصاً فأكثر): 11.50 يورو.

• الدخول المجاني: 
  أقل من 18 سنة، ومقيمو الاتحاد الأوروبي من 18 إلى 25 سنة، وذوو الإعاقة مع مرافق، والباحثون عن عمل.
  أول أحد من كل شهر، من نوفمبر إلى مارس.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: تحقق من الطقس والأسعار ومواعيد العمل قبل زيارة قصر فانسان.',
        'chateauInfo': {
          'titre': 'Château de Vincennes, Avenue de Paris, 94300 Vincennes',
          'titreAffichage': 'قصر فانسان',
          'image': 'assets/chateaux/vincennes/2.jpg',
          'typeAcces': 'مدفوع / البرج والمصلى الملكي',
          'histoire': 'كان فانسان في البداية قصر صيد في القرن الثاني عشر، ثم أصبح مقراً ملكياً محصناً. بدأ بناء البرج الرئيسي في عهد جان الثاني مع بداية حرب المئة عام، وأتمه شارل الخامس نحو عام 1370، وأقام سوراً بتسعة أبراج وشرع في بناء المصلى الملكي الذي اكتمل عام 1552. ولما انتقل بلاط لويس الرابع عشر إلى فرساي فقد فانسان دوره الملكي، ثم أصبح ترسانة وموقعاً عسكرياً، ويضم اليوم المصلحة التاريخية للدفاع.',
          'saviezVous': 'توفي ملك إنجلترا هنري الخامس في قصر فانسان عام 1422.',
          'photoAstuce': 'قف في الساحة أمام المصلى الملكي، ثم التقط البرج بصورة عمودية من قاعدته.',
          'photosVerticales': [
            'assets/chateaux/vincennes/1.jpg',
            'assets/chateaux/vincennes/3.jpg',
            'assets/chateaux/vincennes/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Vincennes : Home of Kings',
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
• May 21 - September 22: 
  10:00 am – 6:00 pm.

• September 23 - May 20: 
  10:00 am – 5:00 pm.

• Easter to May 20: 
  Until 6:00 pm on weekends and public holidays.

• Last Entry: 
  45 minutes before closing.

• Annual Closure: 
  January 1st, May 1st and December 25th.''',
        'parkingTitle': 'Access, Parking & Rates',
        'parkingContent': '''
• Metro and RER: 
  Metro 1, Château de Vincennes (exit 2) | RER A, Vincennes (exit 1) | Bus 46 and 56.

• Parking: 
  Cour des Maréchaux or the Château-Marigny municipal car park. Parking inside the walls is for French disability parking card (CMI) holders.

• Admission: 
  Full price: €13 | Groups (20 or more): €11.50.

• Free Entry: 
  Under 18, EU residents aged 18-25, disabled visitors and one companion, jobseekers.
  First Sunday of the month, November to March.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: Check the weather, prices and opening hours before visiting Vincennes Castle.',
        'chateauInfo': {
          'titre': 'Château de Vincennes, Avenue de Paris, 94300 Vincennes',
          'titreAffichage': 'Vincennes Castle',
          'image': 'assets/chateaux/vincennes/2.jpg',
          'typeAcces': 'Paid / Keep & Sainte-Chapelle',
          'histoire': 'First a hunting manor in the 12th century, Vincennes became a fortified royal residence. The keep, begun under John II at the start of the Hundred Years\' War, was completed around 1370 by Charles V, who had a wall with nine towers built and started the Sainte-Chapelle, finished in 1552. When Louis XIV\'s court moved to Versailles, Vincennes lost its royal role. It later became an arsenal and a military stronghold, and now houses the French Defence Historical Service.',
          'saviezVous': 'King Henry V of England died at the Château de Vincennes in 1422.',
          'photoAstuce': 'Stand in the courtyard facing the Sainte-Chapelle, then frame the keep vertically from the foot of the tower.',
          'photosVerticales': [
            'assets/chateaux/vincennes/1.jpg',
            'assets/chateaux/vincennes/3.jpg',
            'assets/chateaux/vincennes/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Vincennes : Résidence des rois',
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
• 21 mai - 22 septembre : 
  De 10h00 à 18h00.

• 23 septembre - 20 mai : 
  De 10h00 à 17h00.

• De Pâques au 20 mai : 
  Jusqu'à 18h00 les week-ends et jours fériés.

• Dernier accès : 
  45 minutes avant la fermeture.

• Fermetures annuelles : 
  1er janvier, 1er mai et 25 décembre.''',
        'parkingTitle': 'Accès, parking & tarifs',
        'parkingContent': '''
• Métro et RER : 
  Métro 1, Château de Vincennes (sortie 2) | RER A, Vincennes (sortie 1) | Bus 46 et 56.

• Parking : 
  Cour des Maréchaux ou parking municipal Château-Marigny. Stationnement dans l'enceinte réservé aux titulaires de la carte CMI « stationnement ».

• Tarifs : 
  Plein tarif : 13 € | Groupe (20 personnes et plus) : 11,50 €.

• Gratuité : 
  Moins de 18 ans, 18-25 ans de l'UE, visiteur handicapé et accompagnateur, demandeurs d'emploi.
  Le 1er dimanche du mois, de novembre à mars.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Vérifiez la météo, les tarifs et les horaires avant de visiter le château de Vincennes.',
        'chateauInfo': {
          'titre': 'Château de Vincennes, Avenue de Paris, 94300 Vincennes',
          'titreAffichage': 'Le château de Vincennes',
          'image': 'assets/chateaux/vincennes/2.jpg',
          'typeAcces': 'Payant / Donjon et Sainte-Chapelle',
          'histoire': 'D\'abord manoir de chasse au XIIe siècle, Vincennes devient une résidence royale fortifiée. Le donjon, entrepris au début de la guerre de Cent Ans sous Jean II le Bon, est achevé vers 1370 par Charles V, qui fait élever une enceinte à neuf tours et lance la Sainte-Chapelle, terminée en 1552. Quand la cour de Louis XIV s\'installe à Versailles, Vincennes perd son rôle royal. Il devient ensuite un arsenal et une place militaire. Il abrite aujourd\'hui le Service historique de la Défense.',
          'saviezVous': 'Saviez-vous que le roi d\'Angleterre Henri V est mort au château de Vincennes en 1422 ?',
          'photoAstuce': 'Placez-vous dans la cour, face à la Sainte-Chapelle, puis cadrez le donjon à la verticale depuis le pied de la tour.',
          'photosVerticales': [
            'assets/chateaux/vincennes/1.jpg',
            'assets/chateaux/vincennes/3.jpg',
            'assets/chateaux/vincennes/4.jpg',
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