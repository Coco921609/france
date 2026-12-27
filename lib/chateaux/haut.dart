import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDuHautKoenigsbourgPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDuHautKoenigsbourgPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDuHautKoenigsbourgPage> createState() => _ChateauDuHautKoenigsbourgPageState();
}

class _ChateauDuHautKoenigsbourgPageState extends State<ChateauDuHautKoenigsbourgPage> {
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
      {'top': Colors.orange, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},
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
        'pageTitle': 'قلعة هوت كونيغسبورغ: حارسة الألزاس',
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
• من أبريل إلى يونيو: 
  من 9:30 صباحاً حتى 6:00 مساءً.

• يوليو وأغسطس: 
  من 9:00 صباحاً حتى 7:00 مساءً.

• سبتمبر وأكتوبر: 
  من 9:30 صباحاً حتى 6:00 مساءً.

• من نوفمبر إلى مارس: 
  من 9:30 صباحاً حتى 12:00 ظهراً، ومن 1:00 حتى 5:00 مساءً
  (قد يكون الدوام متواصلاً خلال الأعياد).

• أيام الاثنين: 
  يفتح الساعة 10:30 صباحاً.

• آخر دخول: 
  قبل ساعة من إغلاق القلعة.

• أيام الإغلاق السنوي: 
  1 يناير و 25 و 26 ديسمبر.''',
        'parkingTitle': 'المواقف والحافلة والأسعار',
        'parkingContent': '''
• موقف مجاني حول القلعة: 
  150 مكاناً (يزدحم صيفاً، يُنصح بالوصول مبكراً).

• المشي من الموقف: 
  حوالي 300 متر على طريق ترابي بصعود خفيف.

• أماكن مخصصة: 
  6 أماكن لذوي الإعاقة (مؤقتة خلال الأشغال)، وأماكن للحافلات والدراجات النارية.

• حافلة النقل (الخط 500) من محطة سيليستا: 
  من مارس إلى ديسمبر حسب الجدول، 3 يورو للرحلة، مع تخفيض على تذكرة القلعة.

• تذاكر الدخول: 
  البالغون: 12 يورو | من 6 إلى 17 سنة: 8 يورو | مخفضة: 6 يورو | أقل من 6 سنوات: مجاناً.
  تذكرة العائلة (4 أشخاص، منهم بالغان كحد أقصى): 30 يورو.

• الدخول المجاني: 
  أول أحد من كل شهر، من نوفمبر إلى مارس.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: يرجى التحقق بعناية من حالة الطقس وأسعار التذاكر ومواعيد العمل قبل زيارة قلعة هوت كونيغسبورغ.',
        'chateauInfo': {
          'titre': 'Château du Haut-Koenigsbourg',
          'titreAffichage': 'قلعة هوت كونيغسبورغ',
          'image': 'assets/chateaux/haut/2.jpg',
          'typeAcces': 'مدفوع / تذكرة دخول القلعة',
          'histoire': 'شيدت أسرة هوهنشتاوفن القلعة في القرن الثاني عشر على نتوء صخري في جبال الفوج لمراقبة طرق تجارة النبيذ والقمح والملح والفضة. أعاد كونتات تيرشتاين بناءها في أواخر القرن الخامس عشر، ثم أحرقتها القوات السويدية عام 1633 خلال حرب الثلاثين عاماً فهُجرت. وفي عام 1899 أهدت مدينة سيليستا أطلالها إلى الإمبراطور فيلهلم الثاني، الذي كلف المهندس المعماري بودو إبهارت بترميمها. أعادت الأشغال بين 1900 و1908 مظهرها الذي يعود إلى العصور الوسطى، وأصبحت ملكاً لفرنسا عام 1919.',
          'saviezVous': 'صُورت في قلعة هوت كونيغسبورغ مشاهد من فيلم «الوهم الكبير» الشهير للمخرج جان رينوار (1937).',
          'photoAstuce': 'من الحصن الكبير، التقط صورة تجمع البرج الرئيسي وسهل الألزاس في يوم صافٍ. يُمنع استخدام الحامل الثلاثي وعصا السيلفي في مسار الزيارة، ويتطلب استخدام الطائرة المسيرة تصريحاً.',
          'photosVerticales': [
            'assets/chateaux/haut/1.jpg',
            'assets/chateaux/haut/3.jpg',
            'assets/chateaux/haut/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château du Haut-Koenigsbourg: Sentinel of Alsace',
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
• April - June: 
  9:30 am – 6:00 pm.

• July - August: 
  9:00 am – 7:00 pm.

• September - October: 
  9:30 am – 6:00 pm.

• November - March: 
  9:30 am – 12:00 pm and 1:00 pm – 5:00 pm
  (may stay open all day during the holidays).

• Mondays: 
  Opens at 10:30 am.

• Last Entry: 
  1 hour before castle closing time.

• Annual Closure: 
  January 1st, December 25th and 26th.''',
        'parkingTitle': 'Parking, Shuttle & Rates',
        'parkingContent': '''
• Free parking around the castle: 
  150 spaces (busy in summer, arrive early).

• Walk from the car park: 
  About 300 m, slightly uphill on a dirt path.

• Reserved spaces: 
  6 disabled spaces (temporary during works), plus coach and motorcycle spaces.

• Shuttle (line 500) from Sélestat station: 
  March to December on set dates, €3 per trip, with reduced castle admission.

• Admission: 
  Adult: €12 | Ages 6-17: €8 | Reduced: €6 | Under 6: free.
  Family (4 people, max. 2 adults): €30.

• Free Entry: 
  First Sunday of the month, November to March.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: Please carefully check weather forecasts, ticket prices, and seasonal hours before visiting Haut-Koenigsbourg.',
        'chateauInfo': {
          'titre': 'Château du Haut-Koenigsbourg',
          'titreAffichage': 'Haut-Koenigsbourg Castle',
          'image': 'assets/chateaux/haut/2.jpg',
          'typeAcces': 'Paid / Castle Admission',
          'histoire': 'Built in the 12th century by the Hohenstaufen family on a rocky spur of the Vosges, the castle watched over the wine, wheat, salt and silver trade routes. Rebuilt in the late 15th century by the Counts of Thierstein, it was burned by Swedish troops in 1633 during the Thirty Years\' War and then abandoned. In 1899, the town of Sélestat gave the ruins to Emperor Wilhelm II, who entrusted their restoration to architect Bodo Ebhardt. The work, carried out from 1900 to 1908, restored its medieval appearance. The castle became French property in 1919.',
          'saviezVous': 'Scenes from Jean Renoir\'s famous 1937 film “La Grande Illusion” were shot at Haut-Koenigsbourg Castle.',
          'photoAstuce': 'From the Grand Bastion, frame the keep and the Alsace plain on a clear day. Tripods and selfie sticks are not allowed on the visitor route, and drones require permission.',
          'photosVerticales': [
            'assets/chateaux/haut/1.jpg',
            'assets/chateaux/haut/3.jpg',
            'assets/chateaux/haut/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château du Haut-Koenigsbourg : Sentinelle de l’Alsace',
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
• Avril - Juin : 
  De 9h30 à 18h00.

• Juillet - Août : 
  De 9h00 à 19h00.

• Septembre - Octobre : 
  De 9h30 à 18h00.

• Novembre - Mars : 
  De 9h30 à 12h00 et de 13h00 à 17h00
  (journée continue possible pendant les fêtes).

• Les lundis : 
  Ouverture à 10h30.

• Dernier accès : 
  1 heure avant la fermeture du château.

• Fermetures annuelles : 
  1er janvier, 25 et 26 décembre.''',
        'parkingTitle': 'Parking, navette & tarifs',
        'parkingContent': '''
• Parking gratuit autour du château : 
  150 places (très demandées en été, arrivez tôt).

• Accès à pied depuis le parking : 
  Environ 300 m en légère montée, sur chemin de terre.

• Places réservées : 
  6 places PMR (temporaires pendant les travaux), places pour autocars et motos.

• Navette (ligne 500) depuis la gare de Sélestat : 
  De mars à décembre selon calendrier, 3 € par trajet, avec tarif réduit à l’entrée du château.

• Billets d’entrée : 
  Adulte : 12 € | 6 à 17 ans : 8 € | Réduit : 6 € | Moins de 6 ans : gratuit.
  Famille (4 personnes, 2 adultes max.) : 30 €.

• Gratuité : 
  Le 1er dimanche du mois, de novembre à mars.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Vérifiez attentivement la météo ainsi que les tarifs et horaires du château du Haut-Koenigsbourg, car les conditions peuvent varier au fil de l’année.',
        'chateauInfo': {
          'titre': 'Château du Haut-Koenigsbourg',
          'titreAffichage': 'Le château du Haut-Koenigsbourg',
          'image': 'assets/chateaux/haut/2.jpg',
          'typeAcces': 'Payant / Billet d\'entrée au château',
          'histoire': 'Édifié au XIIe siècle par les Hohenstaufen sur un éperon rocheux des Vosges, le château surveillait les routes du vin, du blé, du sel et de l\'argent. Reconstruit à la fin du XVe siècle par les comtes de Thierstein, il est incendié par les troupes suédoises en 1633, pendant la guerre de Trente Ans, puis abandonné. En 1899, la ville de Sélestat offre les ruines à l\'empereur Guillaume II, qui confie leur restauration à l\'architecte Bodo Ebhardt. Menés de 1900 à 1908, les travaux redonnent à la forteresse son allure médiévale. Elle redevient française en 1919.',
          'saviezVous': 'Saviez-vous que des scènes du célèbre film « La Grande Illusion » de Jean Renoir (1937) ont été tournées au château du Haut-Koenigsbourg ?',
          'photoAstuce': 'Depuis le Grand Bastion, cadrez le donjon et la plaine d\'Alsace par temps clair. Les trépieds et perches à selfie sont interdits sur le circuit de visite, et le drone est soumis à autorisation.',
          'photosVerticales': [
            'assets/chateaux/haut/1.jpg',
            'assets/chateaux/haut/3.jpg',
            'assets/chateaux/haut/4.jpg',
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