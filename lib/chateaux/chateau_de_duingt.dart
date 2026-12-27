import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeDuingtPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeDuingtPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeDuingtPage> createState() => _ChateauDeDuingtPageState();
}

class _ChateauDeDuingtPageState extends State<ChateauDeDuingtPage> {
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
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},
      {'top': Colors.orange, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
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
        'pageTitle': 'قصر دوان: حارس بحيرة أنسي',
        'bestMonthsTitle': 'الازدحام حول البحيرة (مشاهدة من الخارج)',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ تقدير للازدحام حول دوان. القصر غير مفتوح للزيارة.',
        'legendeVert': '🟢 أخضر: فترة مثالية (ازدحام قليل وطقس ممتاز)',
        'legendeOrange': '🟠 برتقالي: ازدحام متوسط حول البحيرة',
        'legendeRouge': '🔴 أحمر: ازدحام شديد (طرق ومواقف مكتظة)',
        'legendeGris': '⚪ رمادي: فترة منخفضة الموسم (طقس بارد أو ممطر، لكنها مثالية لتجنب الحشود الكبيرة)',
        'horairesTitle': 'الزيارة',
        'horairesContent': '''
• من الداخل: 
  مغلق أمام الجمهور. القصر ملكية خاصة ومأهول.

• استثناءات: 
  فعاليات ثقافية نادرة جداً.

• المشاهدة من الخارج: 
  طوال السنة، من الضفاف أو بالقارب في البحيرة.''',
        'parkingTitle': 'مواقف السيارات في دوان',
        'parkingContent': '''
• موقف Colonie: 
  مجاني دون حد زمني (على بعد نحو 100 متر فوق المدرسة).

• موقف الكنيسة: 
  مجاني باستثناء يوليو وأغسطس.

• المنطقة الزرقاء: 
  ساعة واحدة مع قرص الوقوف.

• صيفاً: 
  الوقوف مدفوع في ساحة الكنيسة والممر الجانبي للشاطئ.

• تحقق من اللافتات في الموقع : قد تكون هذه القواعد تغيرت.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: قصر دوان ملكية خاصة. لا تدخل دون إذن.',
        'chateauInfo': {
          'titre': 'Château de Duingt, 74410 Duingt',
          'titreAffichage': 'قصر دوان',
          'image': 'assets/chateaux/duingt/2.jpg',
          'typeAcces': 'ملكية خاصة / مشاهدة من الخارج فقط',
          'histoire': 'يقع قصر دوان على شبه جزيرة في بحيرة أنسي يربطها بالضفة طريق ضيق، ويُعرف أيضاً باسم شاتوفيو أو قصر روفي، ويعود إلى القرن الحادي عشر. ظل بيد سادة دوان، أتباع كونتات جنيف، حتى القرن السادس عشر، واتخذ شكله الحالي بين القرنين السابع عشر والتاسع عشر. بيع ضمن الأملاك الوطنية أثناء الثورة، وأُدرج ضمن المعالم التاريخية عام 1994.',
          'saviezVous': 'تقول إحدى الأساطير إن كنزاً مخبأ في القصر.',
          'photoAstuce': 'صوّر القصر من البحيرة مع الجبال في الخلفية، ويُفضل في الصباح الباكر.',
          'photosVerticales': [
            'assets/chateaux/duingt/1.jpg',
            'assets/chateaux/duingt/3.jpg',
            'assets/chateaux/duingt/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Duingt : Guardian of Lake Annecy',
        'bestMonthsTitle': 'Crowds around the Lake (Exterior View)',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Estimated crowds around Duingt. The castle is not open to visitors.',
        'legendeVert': '🟢 Green: Ideal period (low crowds and great weather)',
        'legendeOrange': '🟠 Orange: Moderate crowds around the lake',
        'legendeRouge': '🔴 Red: Heavy crowds (busy roads and car parks)',
        'legendeGris': '⚪ Grey: Low season period (cooler or rainy weather, but ideal for avoiding massive crowds)',
        'horairesTitle': 'Visiting',
        'horairesContent': '''
• Interior: 
  Closed to the public. The castle is private and lived in.

• Exceptions: 
  Very rare cultural events.

• Exterior view: 
  All year, from the shore or by boat on the lake.''',
        'parkingTitle': 'Parking in Duingt',
        'parkingContent': '''
• "Colonie" car park: 
  Free, no time limit (about 100 m above the school).

• Church car park: 
  Free except in July and August.

• Blue zone: 
  1 hour with a parking disc.

• Summer: 
  Paid parking on the church square and the beach side lane.

• Check the signs on site: these rules may have changed.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: Duingt Castle is private property. Do not enter without permission.',
        'chateauInfo': {
          'titre': 'Château de Duingt, 74410 Duingt',
          'titreAffichage': 'Duingt Castle',
          'image': 'assets/chateaux/duingt/2.jpg',
          'typeAcces': 'Private Property / Exterior View Only',
          'histoire': 'Set on a peninsula in Lake Annecy, linked to the shore by a causeway, Duingt Castle, also called Châteauvieux or Château de Ruphy, dates back to the 11th century. The lords of Duin, vassals of the Counts of Geneva, held it until the 16th century. It took its present form between the 17th and 19th centuries. Sold as national property during the Revolution, it was listed as a historic monument in 1994.',
          'saviezVous': 'Legend has it that a treasure is hidden in the castle.',
          'photoAstuce': 'Photograph the castle from the lake with the mountains behind it, preferably early in the morning.',
          'photosVerticales': [
            'assets/chateaux/duingt/1.jpg',
            'assets/chateaux/duingt/3.jpg',
            'assets/chateaux/duingt/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Duingt : Sentinelle du lac d’Annecy',
        'bestMonthsTitle': 'Affluence autour du lac (vue extérieure)',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Affluence estimée autour de Duingt. Le château ne se visite pas.',
        'legendeVert': '🟢 Vert : Période idéale (peu d’affluence et météo agréable)',
        'legendeOrange': '🟠 Orange : Affluence modérée autour du lac',
        'legendeRouge': '🔴 Rouge : Forte affluence (routes et parkings chargés)',
        'legendeGris': '⚪ Gris : Basse saison (météo fraîche ou pluvieuse, mais idéal pour éviter la foule)',
        'horairesTitle': 'Visite',
        'horairesContent': '''
• Intérieur : 
  Fermé au public. Le château est privé et habité.

• Exceptions : 
  De très rares manifestations culturelles.

• Vue extérieure : 
  Toute l'année, depuis les rives ou en bateau sur le lac.''',
        'parkingTitle': 'Stationnement à Duingt',
        'parkingContent': '''
• Parking de la colonie : 
  Gratuit, sans limite de durée (environ 100 m au-dessus de l'école).

• Parking de l'église : 
  Gratuit sauf en juillet et août.

• Zone bleue : 
  1 heure avec disque.

• Été : 
  Stationnement payant place de l'église et contre-allée de la plage.

• Vérifiez la signalisation sur place : ces règles peuvent avoir changé.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Le château de Duingt est une propriété privée. N\'entrez pas sans autorisation.',
        'chateauInfo': {
          'titre': 'Château de Duingt, 74410 Duingt',
          'titreAffichage': 'Le château de Duingt',
          'image': 'assets/chateaux/duingt/2.jpg',
          'typeAcces': 'Propriété privée / Vue extérieure uniquement',
          'histoire': 'Posé sur une presqu\'île du lac d\'Annecy, reliée à la rive par une chaussée, le château de Duingt, aussi appelé Châteauvieux ou château de Ruphy, remonte au XIe siècle. Les seigneurs de Duin, vassaux des comtes de Genève, le tiennent jusqu\'au XVIe siècle. Il prend son aspect actuel entre le XVIIe et le XIXe siècle. Vendu comme bien national à la Révolution, il est inscrit aux Monuments historiques en 1994.',
          'saviezVous': 'Saviez-vous qu\'une légende raconte qu\'un trésor serait caché dans le château ?',
          'photoAstuce': 'Photographiez le château depuis le lac, avec les montagnes en arrière-plan, de préférence tôt le matin.',
          'photosVerticales': [
            'assets/chateaux/duingt/1.jpg',
            'assets/chateaux/duingt/3.jpg',
            'assets/chateaux/duingt/4.jpg',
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