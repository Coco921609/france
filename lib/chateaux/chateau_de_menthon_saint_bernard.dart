import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeMenthonSaintBernardPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeMenthonSaintBernardPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeMenthonSaintBernardPage> createState() => _ChateauDeMenthonSaintBernardPageState();
}

class _ChateauDeMenthonSaintBernardPageState extends State<ChateauDeMenthonSaintBernardPage> {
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
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.green},
      {'top': Colors.orange, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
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
        'pageTitle': 'قصر مانتون سان برنار : شرفة بحيرة أنسي',
        'bestMonthsTitle': 'تقويم فتح القصر للزيارة',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ التقويم مبني على موسم 2026. يرجى التحقق من التواريخ قبل الزيارة.',
        'legendeVert': '🟢 أخضر: مفتوح يومياً',
        'legendeOrange': '🟠 برتقالي: مفتوح من الجمعة إلى الأحد وأيام العطل الرسمية',
        'legendeGris': '⚪ رمادي: مغلق أمام الزوار (باستثناء فعاليات عيد الميلاد)',
        'horairesTitle': 'مواعيد العمل والإغلاق',
        'horairesContent': '''
• أبريل ومايو ويونيو وسبتمبر وأكتوبر وأوائل نوفمبر: 
  من الجمعة إلى الأحد والعطل، من 1:00 حتى 6:00 مساءً.

• يوليو - أوائل سبتمبر: 
  يومياً من 10:00 صباحاً حتى 7:00 مساءً.

• عطلتا الفصح وعيد جميع القديسين: 
  يومياً من 1:00 حتى 6:00 مساءً.

• آخر دخول: 
  قبل 30 دقيقة من الإغلاق.

• جولة مع مرشد مدتها نحو 45 دقيقة، مشمولة في التذكرة.''',
        'parkingTitle': 'الموقف والأسعار',
        'parkingContent': '''
• موقف السيارات: 
  مجاني داخل الموقع (Allée du Château). أماكنه محدودة صيفاً، احضر مبكراً.

• التذاكر (تُباع في الموقع فقط): 
  15 سنة فأكثر: 12 يورو | من 5 إلى 14 سنة: 6 يورو | أقل من 5 سنوات: مجاناً.
  الحدائق والشرفات فقط: 3 يورو.
  المجموعات (10 أشخاص فأكثر): 10 يورو للشخص.

• معلومات مهمة: 
  درجات كثيرة، غير مهيأ لمحدودي الحركة. يُمنع دخول الحيوانات والنزهات.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: تحقق من الطقس والتواريخ والأسعار قبل زيارة قصر مانتون.',
        'chateauInfo': {
          'titre': 'Château de Menthon-Saint-Bernard, Allée du Château, 74290',
          'titreAffichage': 'قصر مانتون سان برنار',
          'image': 'assets/chateaux/menthon/2.webp',
          'typeAcces': 'مدفوع / جولة مع مرشد',
          'histoire': 'يشرف القصر على بحيرة أنسي، وتسكنه عائلة مانتون منذ القرن الحادي عشر. كان حصناً بثلاثة أبراج مربعة حول ساحة واسعة يلجأ إليها القرويون، ثم أصبح مقراً سكنياً في عصر النهضة. أضيفت إليه واجهة مطلة على البحيرة في أواخر القرن الثامن عشر، وفي أواخر القرن التاسع عشر بدأ رينيه دو مانتون تحويلاً رومانسياً منحه شكله الحالي.',
          'saviezVous': 'تقول الرواية المتوارثة إن القديس برنار دو مانتون، شفيع متسلقي الجبال، وُلد في القصر عام 1008.',
          'photoAstuce': 'من الشرفات، التقط الأبراج الصغيرة مع بحيرة أنسي في الخلفية.',
          'photosVerticales': [
            'assets/chateaux/menthon/1.jpg',
            'assets/chateaux/menthon/3.webp',
            'assets/chateaux/menthon/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Menthon-Saint-Bernard : Above Lake Annecy',
        'bestMonthsTitle': 'Visitor Opening Calendar',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Calendar based on the 2026 season. Check dates before you go.',
        'legendeVert': '🟢 Green: Open daily',
        'legendeOrange': '🟠 Orange: Open Friday to Sunday and public holidays',
        'legendeGris': '⚪ Grey: Closed to visitors (except Christmas events)',
        'horairesTitle': 'Opening Hours & Closures',
        'horairesContent': '''
• April, May, June, September, October, early November: 
  Friday to Sunday and holidays, 1:00 pm – 6:00 pm.

• July - early September: 
  Daily, 10:00 am – 7:00 pm.

• Easter and All Saints' school holidays: 
  Daily, 1:00 pm – 6:00 pm.

• Last Entry: 
  30 minutes before closing.

• Guided tour of about 45 minutes, included in the ticket.''',
        'parkingTitle': 'Parking & Rates',
        'parkingContent': '''
• Parking: 
  Free on site, Allée du Château. Limited in summer, arrive early.

• Tickets (sold on site only): 
  Ages 15+: €12 | Ages 5-14: €6 | Under 5: free.
  Gardens and terraces only: €3.
  Groups (10 or more): €10 per person.

• Good to know: 
  Many steps, not accessible to people with reduced mobility. No animals or picnics.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: Check the weather, dates and prices before visiting Menthon Castle.',
        'chateauInfo': {
          'titre': 'Château de Menthon-Saint-Bernard, Allée du Château, 74290',
          'titreAffichage': 'Menthon-Saint-Bernard Castle',
          'image': 'assets/chateaux/menthon/2.webp',
          'typeAcces': 'Paid / Guided Tour',
          'histoire': 'Overlooking Lake Annecy, the castle has been home to the Menthon family since the 11th century. Once a fortress with three square towers around a large courtyard where villagers took refuge, it became a residence during the Renaissance. A lakeside façade was added in the late 18th century. In the late 19th century, René de Menthon began a romantic remodeling that gave it its current silhouette.',
          'saviezVous': 'According to tradition, Saint Bernard of Menthon, patron saint of mountaineers, was born at the castle in 1008.',
          'photoAstuce': 'From the terraces, frame the turrets with Lake Annecy in the background.',
          'photosVerticales': [
            'assets/chateaux/menthon/1.jpg',
            'assets/chateaux/menthon/3.webp',
            'assets/chateaux/menthon/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Menthon-Saint-Bernard : Balcon du lac d’Annecy',
        'bestMonthsTitle': 'Calendrier d’ouverture aux visites',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Calendrier basé sur la saison 2026. Vérifiez les dates avant de venir.',
        'legendeVert': '🟢 Vert : Ouvert tous les jours',
        'legendeOrange': '🟠 Orange : Ouvert du vendredi au dimanche et jours fériés',
        'legendeGris': '⚪ Gris : Fermé aux visites (hors animations de Noël)',
        'horairesTitle': 'Horaires d\'ouverture',
        'horairesContent': '''
• Avril, mai, juin, septembre, octobre, début novembre : 
  Vendredi à dimanche et fériés, de 13h00 à 18h00.

• Juillet - début septembre : 
  Tous les jours, de 10h00 à 19h00.

• Vacances de Pâques et de la Toussaint : 
  Tous les jours, de 13h00 à 18h00.

• Dernière entrée : 
  30 minutes avant la fermeture.

• Visite guidée d'environ 45 minutes, incluse dans le billet.''',
        'parkingTitle': 'Parking & tarifs',
        'parkingContent': '''
• Parking : 
  Gratuit sur place, allée du Château. Places limitées en été, arrivez tôt.

• Billets (vendus sur place uniquement) : 
  15 ans et plus : 12 € | 5 à 14 ans : 6 € | Moins de 5 ans : gratuit.
  Jardins et terrasses seuls : 3 €.
  Groupe (10 personnes et plus) : 10 € par personne.

• À savoir : 
  Nombreuses marches, non accessible aux personnes à mobilité réduite. Animaux et pique-niques non admis.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Vérifiez la météo, les dates et les tarifs avant de visiter le château de Menthon.',
        'chateauInfo': {
          'titre': 'Château de Menthon-Saint-Bernard, Allée du Château, 74290',
          'titreAffichage': 'Le château de Menthon-Saint-Bernard',
          'image': 'assets/chateaux/menthon/2.webp',
          'typeAcces': 'Payant / Visite guidée',
          'histoire': 'Dominant le lac d\'Annecy, le château est habité par la famille de Menthon depuis le XIe siècle. Forteresse à trois tours carrées autour d\'une vaste cour où les villageois trouvaient refuge, il devient une résidence à la Renaissance. Une façade côté lac est ajoutée à la fin du XVIIIe siècle. À la fin du XIXe siècle, René de Menthon entreprend une transformation romantique qui lui donne sa silhouette actuelle.',
          'saviezVous': 'Saviez-vous que, selon la tradition, saint Bernard de Menthon, patron des alpinistes, serait né au château en 1008 ?',
          'photoAstuce': 'Depuis les terrasses, cadrez les tourelles avec le lac d\'Annecy en arrière-plan.',
          'photosVerticales': [
            'assets/chateaux/menthon/1.jpg',
            'assets/chateaux/menthon/3.webp',
            'assets/chateaux/menthon/4.jpg',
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