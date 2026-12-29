import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDeChantillyPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDeChantillyPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDeChantillyPage> createState() => _ChateauDeChantillyPageState();
}

class _ChateauDeChantillyPageState extends State<ChateauDeChantillyPage> {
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
      {'top': Colors.grey, 'mid': Colors.orange, 'bot': Colors.grey},
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.orange},
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.red},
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
        'pageTitle': 'قصر شانتيي : تحفة فنية وتاريخية',
        'bestMonthsTitle': 'مستويات الازدحام وأفضل فترات الزيارة',
        'periodStart': 'بداية الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'نهاية الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': '⚠️ تنبيه: يختلف الازدحام حسب العطل والفعاليات؛ تحقق من البرنامج قبل الزيارة.',
        'legendeVert': '🟢 أخضر: فترة هادئة نسبياً، مناسبة للاستمتاع بالزيارة.',
        'legendeOrange': '🟠 برتقالي: ازدحام متوسط؛ يُنصح بحجز التذاكر مسبقاً.',
        'legendeRouge': '🔴 أحمر: فترات الذروة والعطل والفعاليات الكبرى.',
        'legendeGris': '⚪ رمادي: موسم هادئ أو طقس بارد/ممطر؛ تحقق من فتح الأقسام الخارجية.',
        'horairesTitle': 'مواعيد الفتح والإغلاق',
        'horairesContent': '''
• القصر: عادةً من 10:00 صباحاً إلى 5:00 مساءً.

• الحديقة: عادةً من 10:00 صباحاً إلى 6:00 مساءً.

• الإسطبلات الكبرى: عادةً من 12:00 ظهراً إلى 5:00 مساءً.

• يوم الإغلاق الأسبوعي: الثلاثاء وفق الجدول المنشور؛ قد تختلف المواعيد حسب الموسم والفعاليات.

• إغلاق سنوي أو استثنائي: تحقق من التقويم الرسمي قبل الانطلاق.''',
        'parkingTitle': 'مواقف السيارات والأسعار',
        'parkingContent': '''
• موقف السيارات: تتوفر أماكن لوقوف السيارات بالقرب من القصر.

• السعر المنشور: 5 يورو للمركبة طوال اليوم.

• الدفع: بالبطاقة المصرفية عند مدخل موقف السيارات.

• الحافلات السياحية: موقف مجاني مخصص للحافلات.

• لا تتوفر محطات شحن للسيارات الكهربائية في المواقف بحسب المعلومات المنشورة.

• قد تتغير الأسعار وشروط الوصول؛ تحقق من الموقع الرسمي قبل الزيارة.''',
        'histoireLabel': 'التاريخ والقصة بالتفصيل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: تحقق من الطقس ومواعيد فتح القصر والحديقة والإسطبلات، وكذلك أسعار التذاكر والفعاليات قبل زيارة شانتيي.',
        'chateauInfo': {
          'titre': 'Château de Chantilly, 60500 Chantilly, France',
          'titreAffichage': 'قصر شانتيي ومتحف كوندي',
          'image': 'assets/chateaux/chantilly/4.webp',
          'typeAcces': 'مدفوع / تذكرة زيارة القصر والحديقة والإسطبلات الكبرى',
          'histoire': 'يُعد قصر شانتيي من أبرز المواقع التراثية الفرنسية. يضم القصر متحف كوندي ومجموعات فنية ومكتبة شهيرة، ويحيط به متنزه واسع وحدائق ذات أنماط مختلفة. ارتبط تاريخ المكان بعائلة مونمورنسي ثم بأمراء كوندي، قبل أن يصبح في القرن التاسع عشر مقر إقامة هنري دورليان، دوق أومال. وفي عام 1886 أوصى الدوق بالممتلكات لمعهد فرنسا، مع الحفاظ على المجموعات وفتحها للجمهور. يجمع الموقع بين العمارة والتاريخ والفنون والطبيعة.',
          'saviezVous': 'تضم مكتبة القصر مخطوطات وكتباً نادرة، ومن أشهر كنوزها مخطوطة «ساعات دوق بيري» المزخرفة، وهي من روائع فن المخطوطات في العصور الوسطى.',
          'photoAstuce': 'لالتقاط صورة مميزة، ابتعد قليلاً عبر الحديقة لالتقاط انعكاس القصر في الماء، ثم صوّر الواجهة والأبراج من الجسر أو من مسارات الحديقة. وتُعد الإسطبلات الكبرى ذات القبة مكاناً رائعاً للتصوير المعماري.',
          'photosVerticales': [
            'assets/chateaux/chantilly/2.webp',
            'assets/chateaux/chantilly/3.webp',
            'assets/chateaux/chantilly/1.webp',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Chantilly : Art & Heritage',
        'bestMonthsTitle': 'Crowd Levels & Best Times to Visit',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': '⚠️ Note: Crowds vary with school holidays and events; check the official calendar before visiting.',
        'legendeVert': '🟢 Green: Generally quieter period, ideal for a relaxed visit.',
        'legendeOrange': '🟠 Orange: Moderate crowds; advance ticket booking is recommended.',
        'legendeRouge': '🔴 Red: Peak periods, school holidays and major events.',
        'legendeGris': '⚪ Grey: Quieter season or colder/rainy weather; check outdoor-area access.',
        'horairesTitle': 'Opening Hours & Closures',
        'horairesContent': '''
• Château: generally 10:00 am to 5:00 pm.

• Park: generally 10:00 am to 6:00 pm.

• Great Stables: generally 12:00 pm to 5:00 pm.

• Weekly closing day: Tuesday according to the published schedule; hours may vary by season and events.

• Annual or exceptional closures: check the official calendar before travelling.''',
        'parkingTitle': 'Parking Information & Rates',
        'parkingContent': '''
• Parking: spaces are available near the château.

• Published rate: €5 per vehicle for the day.

• Payment: bank card at the parking entrance.

• Tourist coaches: a free coach parking area is available.

• No electric-vehicle charging stations are available in the car parks according to the published information.

• Rates and access conditions may change; check the official website before your visit.''',
        'histoireLabel': 'Detailed History & Heritage',
        'saviezVousLabel': 'Did you know?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Please check the weather, opening times for the château, park and Great Stables, ticket prices and event schedule before visiting Chantilly.',
        'chateauInfo': {
          'titre': 'Château de Chantilly, 60500 Chantilly, France',
          'titreAffichage': 'The Château de Chantilly & Musée Condé',
          'image': 'assets/chateaux/chantilly/4.webp',
          'typeAcces': 'Paid / Château, Park & Great Stables admission',
          'histoire': 'The Château de Chantilly is one of France’s major heritage sites. It houses the Musée Condé, important art collections and a renowned library, and is surrounded by a vast park with several distinct gardens. The estate was associated with the Montmorency family and the Princes of Condé before becoming, in the nineteenth century, the residence of Henri d’Orléans, Duke of Aumale. In 1886, the Duke bequeathed the estate to the Institut de France, with the collections preserved and opened to the public. Chantilly brings together architecture, history, fine arts and nature.',
          'saviezVous': 'The château library preserves rare books and manuscripts. One of its greatest treasures is the richly illuminated Très Riches Heures du Duc de Berry, a masterpiece of medieval manuscript art.',
          'photoAstuce': 'For a memorable photo, step back into the park to capture the château reflected in the water, then photograph the façade and towers from a bridge or garden path. The domed Great Stables also make a striking architectural subject.',
          'photosVerticales': [
            'assets/chateaux/chantilly/2.webp',
            'assets/chateaux/chantilly/3.webp',
            'assets/chateaux/chantilly/1.webp',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Chantilly : Art et patrimoine',
        'bestMonthsTitle': 'Calendrier d’affluence et meilleures périodes',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': '⚠️ Attention : l’affluence varie selon les vacances scolaires et les événements. Consultez le calendrier officiel avant la visite.',
        'legendeVert': '🟢 Vert : Période généralement plus calme, agréable pour une visite tranquille.',
        'legendeOrange': '🟠 Orange : Affluence modérée ; réservation des billets conseillée.',
        'legendeRouge': '🔴 Rouge : Périodes de forte fréquentation, vacances et grands événements.',
        'legendeGris': '⚪ Gris : Période plus calme ou météo fraîche/pluvieuse ; vérifiez l’accès aux espaces extérieurs.',
        'horairesTitle': 'Horaires d’ouverture et fermetures',
        'horairesContent': '''
• Château : généralement de 10h00 à 17h00.

• Parc : généralement de 10h00 à 18h00.

• Grandes Écuries : généralement de 12h00 à 17h00.

• Jour de fermeture hebdomadaire : le mardi selon le calendrier publié ; les horaires peuvent varier selon la saison et les événements.

• Fermetures annuelles ou exceptionnelles : consultez le calendrier officiel avant votre déplacement.''',
        'parkingTitle': 'Informations et tarifs des parkings',
        'parkingContent': '''
• Stationnement : des places sont disponibles à proximité du château.

• Tarif publié : 5 € par véhicule pour la journée.

• Paiement : par carte bancaire à l’entrée du parking.

• Autocars : un parking gratuit est réservé aux autocars.

• Les parkings ne disposent pas de bornes de recharge pour véhicules électriques selon les informations publiées.

• Les tarifs et conditions d’accès peuvent évoluer ; vérifiez le site officiel avant votre visite.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : vérifiez la météo, les horaires du château, du parc et des Grandes Écuries, ainsi que les tarifs et le programme des événements avant de visiter Chantilly.',
        'chateauInfo': {
          'titre': 'Château de Chantilly, 60500 Chantilly, France',
          'titreAffichage': 'Le château de Chantilly et le musée Condé',
          'image': 'assets/chateaux/chantilly/4.webp',
          'typeAcces': 'Payant / Billet château, parc et Grandes Écuries',
          'histoire': 'Le château de Chantilly est l’un des grands sites patrimoniaux français. Il abrite le musée Condé, d’importantes collections d’art et une bibliothèque renommée. Le domaine est entouré d’un vaste parc composé de plusieurs jardins aux styles différents. L’histoire du lieu est notamment liée aux familles de Montmorency et aux princes de Condé, puis à Henri d’Orléans, duc d’Aumale, qui en fit sa résidence au XIXe siècle. En 1886, le duc légua le domaine à l’Institut de France, avec la volonté de préserver les collections et de les ouvrir au public. Chantilly réunit ainsi architecture, histoire, beaux-arts et nature.',
          'saviezVous': 'La bibliothèque du château conserve des livres et manuscrits rares. Parmi ses trésors figure le célèbre manuscrit enluminé des Très Riches Heures du duc de Berry, chef-d’œuvre de l’art médiéval.',
          'photoAstuce': 'Pour une photo remarquable, prenez du recul dans le parc afin de saisir le reflet du château dans l’eau. Photographiez ensuite la façade et les tours depuis un pont ou une allée des jardins. Les Grandes Écuries et leur dôme offrent également un superbe sujet architectural.',
          'photosVerticales': [
            'assets/chateaux/chantilly/2.webp',
            'assets/chateaux/chantilly/3.webp',
            'assets/chateaux/chantilly/1.webp',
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