import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeMarcillyPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeMarcillyPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeMarcillyPage> createState() => _ChateauDeMarcillyPageState();
}

class _ChateauDeMarcillyPageState extends State<ChateauDeMarcillyPage> {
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
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.green},
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.grey},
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
        'pageTitle': 'قصر مارسيي سور مولن : جوهرة خفية في تورين',
        'bestMonthsTitle': 'تقويم فتح القصر للزيارة',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ التقويم مبني على موسم 2026. يرجى التحقق من التواريخ قبل الزيارة.',
        'legendeVert': '🟢 أخضر: مفتوح للزيارة (من 14 يوليو إلى 30 أغسطس)',
        'legendeOrange': '🟠 برتقالي: فتح استثنائي (أيام التراث الأوروبي)',
        'legendeGris': '⚪ رمادي: مغلق أمام الزوار',
        'horairesTitle': 'مواعيد العمل',
        'horairesContent': '''
• الموسم الصيفي (14 يوليو - 30 أغسطس): 
  من 10:00 إلى 12:00، ومن 2:30 إلى 6:30 مساءً.

• مواعيد الجولات المصحوبة بمرشد (45 دقيقة): 
  10:00، 11:00، 2:30، 3:30، 4:30 و 5:30.

• أيام التراث: 
  عطلة نهاية الأسبوع الثالثة من سبتمبر.

• أيام الأحد صيفاً: 
  يرجى التأكد هاتفياً.

• للتواصل: 
  ‎+33 2 47 24 06 78''',
        'parkingTitle': 'الموقف والأسعار',
        'parkingContent': '''
• موقف السيارات: 
  داخل الموقع، مع مساحة للنزهة.

• العنوان: 
  10 route du Lude, 37330 Marcilly-sur-Maulne

• تذاكر الدخول: 
  البالغون: 10 يورو | من 5 إلى 10 سنوات: 5 يورو | أقل من 5 سنوات وذوو الإعاقة الحركية: مجاناً.
  المجموعات (12 شخصاً على الأقل): ابتداءً من 8 يورو.

• وسائل الدفع: 
  بطاقة بنكية أو شيك أو نقداً.''',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: لا يفتح القصر إلا أسابيع قليلة في السنة. تحقق من التواريخ والمواعيد والأسعار قبل الزيارة.',
        'chateauInfo': {
          'titre': 'Château de Marcilly, 37330 Marcilly-sur-Maulne',
          'titreAffichage': 'قصر مارسيي سور مولن',
          'image': 'assets/chateaux/marcilly/2.jpg',
          'typeAcces': 'مدفوع / جولة مع مرشد',
          'histoire': 'في عام 1608 اشترى شارل فوكيه، أمين خزانة فرنسا في مدينة تور، هذه الأملاك وأعاد بناء القصر على طراز عصر هنري الرابع ولويس الثالث عشر، مستلهماً أعمال المعماري جاك أندرويه دو سيرسو. ثم انتقل بالمصاهرة إلى عائلة لوزينيان دو سان جيليه. أما المباني الملحقة الأقدم (القرنان الخامس عشر والسادس عشر) فما زالت تحتفظ بهيكل سقفها الخشبي الأصلي. ويجمع القصر، بخنادقه الجافة ومصلاه ذي القبو المرصع بالنجوم وأسقفه المرسومة ومنسوجاته، بين الطابع الدفاعي وطابع قصور المتعة، ولا تزال العائلة المالكة تسكنه.',
          'saviezVous': 'إحدى مالكات القصر، ماري ماغدلين دو فاسيه الملقبة بـ«الشيطانة»، كانت ترتدي ملابس الرجال، واضطرت إلى طلب العفو من الملك لويس الخامس عشر بعد طلقة نارية قاتلة.',
          'photoAstuce': 'التقط صورة للجناح المركزي من حافة الخندق الجاف. وللتصوير أثناء الجولة، اسأل المرشدة عن الشروط عند البداية.',
          'photosVerticales': [
            'assets/chateaux/marcilly/1.jpg',
            'assets/chateaux/marcilly/3.jpg',
            'assets/chateaux/marcilly/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Marcilly-sur-Maulne : A Hidden Gem of Touraine',
        'bestMonthsTitle': 'Visitor Opening Calendar',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Calendar based on the 2026 season. Check dates before you go.',
        'legendeVert': '🟢 Green: Open to visitors (July 14 to August 30)',
        'legendeOrange': '🟠 Orange: Special opening (European Heritage Days)',
        'legendeGris': '⚪ Grey: Closed to visitors',
        'horairesTitle': 'Opening Hours',
        'horairesContent': '''
• Summer season (July 14 - August 30): 
  10:00 am – 12:00 pm and 2:30 pm – 6:30 pm.

• Guided tour departures (45 min): 
  10:00, 11:00, 2:30, 3:30, 4:30 and 5:30.

• Heritage Days: 
  Third weekend of September.

• Summer Sundays: 
  Please confirm by phone.

• Contact: 
  +33 2 47 24 06 78''',
        'parkingTitle': 'Parking & Rates',
        'parkingContent': '''
• Parking: 
  On site, with a picnic area.

• Address: 
  10 route du Lude, 37330 Marcilly-sur-Maulne.

• Admission: 
  Adult: €10 | Ages 5-10: €5 | Under 5 and reduced mobility: free.
  Groups (12 people minimum): from €8.

• Payment Methods: 
  Credit card, cheque or cash.''',
        'histoireLabel': 'Detailed History & Riches',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Attention: The castle opens only a few weeks a year. Check dates, hours and prices before visiting.',
        'chateauInfo': {
          'titre': 'Château de Marcilly, 37330 Marcilly-sur-Maulne',
          'titreAffichage': 'Château de Marcilly-sur-Maulne',
          'image': 'assets/chateaux/marcilly/2.jpg',
          'typeAcces': 'Paid / Guided Tour',
          'histoire': 'In 1608, Charles Fouquet, a royal treasurer in Tours, acquired the estate and had the castle rebuilt in the Henri IV - Louis XIII style, inspired by Jacques Androuet du Cerceau. It later passed by marriage to the Lusignan de Saint-Gelais family. The older outbuildings (15th-16th centuries) keep their original timber roof frame. Dry moats, a chapel with a starred vault, painted ceilings and tapestries make it both a defensive and a pleasure residence, still lived in by the owning family.',
          'saviezVous': 'A former owner, Marie Magdelaine de Vassé, nicknamed “the She-Devil”, dressed as a man and had to seek Louis XV\'s mercy after a fatal gunshot.',
          'photoAstuce': 'Frame the central pavilion from the edge of the dry moat. For photos during the tour, ask your guide about the conditions at the start.',
          'photosVerticales': [
            'assets/chateaux/marcilly/1.jpg',
            'assets/chateaux/marcilly/3.jpg',
            'assets/chateaux/marcilly/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Marcilly-sur-Maulne : Secret de Touraine',
        'bestMonthsTitle': 'Calendrier d’ouverture aux visites',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Calendrier basé sur la saison 2026. Vérifiez les dates avant de venir.',
        'legendeVert': '🟢 Vert : Ouvert aux visites (du 14 juillet au 30 août)',
        'legendeOrange': '🟠 Orange : Ouverture spéciale (Journées du patrimoine)',
        'legendeGris': '⚪ Gris : Fermé aux visites',
        'horairesTitle': 'Horaires d\'ouverture',
        'horairesContent': '''
• Saison d'été (14 juillet - 30 août) : 
  De 10h00 à 12h00 et de 14h30 à 18h30.

• Départs des visites guidées (45 min) : 
  10h00, 11h00, 14h30, 15h30, 16h30 et 17h30.

• Journées du patrimoine : 
  3e week-end de septembre.

• Dimanches d'été : 
  À confirmer par téléphone.

• Contact : 
  02 47 24 06 78''',
        'parkingTitle': 'Parking & tarifs',
        'parkingContent': '''
• Parking : 
  Sur place, avec aire de pique-nique.

• Adresse : 
  10 route du Lude, 37330 Marcilly-sur-Maulne.

• Billets d'entrée : 
  Adulte : 10 € | 5 à 10 ans : 5 € | Moins de 5 ans et PMR : gratuit.
  Groupe (12 personnes minimum) : à partir de 8 €.

• Modes de règlement : 
  Carte bancaire, chèque ou espèces.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : Le château n\'ouvre que quelques semaines par an. Vérifiez les dates, horaires et tarifs avant de visiter.',
        'chateauInfo': {
          'titre': 'Château de Marcilly, 37330 Marcilly-sur-Maulne',
          'titreAffichage': 'Le château de Marcilly-sur-Maulne',
          'image': 'assets/chateaux/marcilly/2.jpg',
          'typeAcces': 'Payant / Visite guidée',
          'histoire': 'En 1608, Charles Fouquet, trésorier de France à Tours, acquiert le domaine et fait reconstruire le château dans le style Henri IV - Louis XIII, inspiré de Jacques Androuet du Cerceau. Il passe ensuite par alliance à la famille de Lusignan de Saint-Gelais. Les communs, plus anciens (XVe-XVIe siècles), conservent leur charpente d\'origine. Douves sèches, chapelle à voûte étoilée, plafonds peints et tapisseries en font une demeure à la fois défensive et de plaisance, toujours habitée par la famille propriétaire.',
          'saviezVous': 'Saviez-vous qu\'une ancienne propriétaire, Marie Magdelaine de Vassé, surnommée « la Diablesse », s\'habillait en homme et dut demander la clémence de Louis XV après un coup de feu mortel ?',
          'photoAstuce': 'Cadrez le pavillon central depuis le bord des douves sèches. Pour les photos pendant la visite, demandez les conditions à la guide dès le départ.',
          'photosVerticales': [
            'assets/chateaux/marcilly/1.jpg',
            'assets/chateaux/marcilly/3.jpg',
            'assets/chateaux/marcilly/4.jpg',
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