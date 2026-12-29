import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ChateauDePierrefondsPage extends StatefulWidget {
  final String languageCode;
  final Color themeColor;

  const ChateauDePierrefondsPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  @override
  State<ChateauDePierrefondsPage> createState() => _ChateauDePierrefondsPageState();
}

class _ChateauDePierrefondsPageState extends State<ChateauDePierrefondsPage> {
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
        'pageTitle': 'قلعة بييرفوند : قلعة تاريخية مهيبة',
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
        'horairesContent': '''• القلعة: تختلف ساعات الزيارة حسب الموسم.

• المسارات الخارجية: تحقق من إمكانية الوصول إليها حسب الطقس.

• الإغلاق الأسبوعي أو الاستثنائي: راجع الجدول الرسمي قبل الزيارة.

• قد تتغير المواعيد خلال الفعاليات أو أعمال الصيانة؛ تحقق من المعلومات الرسمية قبل الانطلاق.''',
        'tarifsTitle': 'أسعار الدخول',
        'tarifsContent': '''• السعر الكامل: 9 يورو.
• الدخول مجاني لمن هم دون 26 عاماً، وفق شروط الأهلية.
• الدليل الصوتي: 4 يورو إضافية.''',
        'tarifsWarning': '⚠️ تنبيه: قد تتغير الأسعار خلال السنة. تحقق دائماً من الأسعار والشروط الرسمية قبل الزيارة.',
        'parkingTitle': 'مواقف السيارات والأسعار',
        'parkingContent': '''• تتوفر مواقف للسيارات في بلدة بييرفوند ومحيط القلعة.

• تختلف الأسعار وشروط الوقوف حسب الموقف المختار.

• تحقق من اللوحات المحلية ومعلومات البلدية قبل الزيارة.

• قد تتغير شروط الوصول خلال الفعاليات والمواسم السياحية.''',
        'histoireLabel': 'التاريخ والقصة بالتفصيل',
        'saviezVousLabel': 'هل كنت تعلم؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة',
        'mapsLabel': 'فتح في الخرائط',
        'avertissementMeteo': '⚠️ تنبيه: تحقق من حالة الطقس في بييرفوند يوم الزيارة، ومن مواعيد فتح القلعة وشروط الزيارة قبل الانطلاق.',
        'chateauInfo': {
          'titre': 'Château de Pierrefonds, 60350 Pierrefonds, France',
          'titreAffichage': 'قلعة بييرفوند',
          'image': 'assets/chateaux/pierrefonds/5.jpg',
          'typeAcces': 'مدفوع / تذكرة دخول القلعة',
          'histoire': 'تُعد قلعة بييرفوند من أبرز القلاع التاريخية في فرنسا. شُيّدت في أواخر القرن الرابع عشر بأمر من لويس دورليان، ثم هُدمت جزئياً في القرن السابع عشر. وفي القرن التاسع عشر، طلب نابليون الثالث ترميمها، وتولى المعماري أوجين فيوليه لو دوك مشروع إعادة إحيائها بأسلوب يجمع بين الترميم والخيال المعماري. تطل القلعة بأبراجها وأسوارها الضخمة على بلدة بييرفوند، وتُعد مثالاً لافتاً على العمارة القروسطية كما أعاد القرن التاسع عشر تصورها.',
          'saviezVous': 'تشتهر القلعة بأبراجها الكثيرة وأسمائها المستوحاة من شخصيات تاريخية وأسطورية، كما استُخدمت أجواؤها المعمارية في أعمال سينمائية وتلفزيونية.',
          'photoAstuce': 'للحصول على صورة مميزة، التقط الواجهة والأبراج من الساحة الأمامية، ثم تجوّل حول الأسوار لإظهار ارتفاع الأبراج وتفاصيل الحجر. جرّب التصوير في ضوء الصباح أو قبل الغروب لإبراز ملمس الجدران.',
          'photosVerticales': [
            'assets/chateaux/pierrefonds/2.webp',
            'assets/chateaux/pierrefonds/1.webp',
            'assets/chateaux/pierrefonds/4.jpg',
          ]
        }
      };
    } else if (_currentLang == 'en') {
      return {
        'pageTitle': 'Château de Pierrefonds : History & Architecture',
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
        'horairesContent': '''• Château: opening times vary according to the season.

• Outdoor areas: access may depend on weather and site conditions.

• Weekly or exceptional closures: check the official schedule before your visit.

• Hours may change during events or maintenance work; consult official information before travelling.''',
        'tarifsTitle': 'Admission Prices',
        'tarifsContent': '''• Standard admission: €9.
• Free admission for visitors under 26, subject to eligibility conditions.
• Audio guide: €4 extra.''',
        'tarifsWarning': '⚠️ Please note: prices may change during the year. Always check the official prices and conditions before your visit.',
        'parkingTitle': 'Parking Information & Rates',
        'parkingContent': '''• Car parks are available in and around the town of Pierrefonds.

• Parking rates and conditions vary depending on the car park.

• Check local signs and town information before your visit.

• Access arrangements may change during events and busy periods.''',
        'histoireLabel': 'Detailed History & Heritage',
        'saviezVousLabel': 'Did you know?',
        'photoAstuceLabel': '📸 Photo Tip',
        'mapsLabel': 'Open in Maps',
        'avertissementMeteo': '⚠️ Check the local weather in Pierrefonds on the day of your visit, as well as the château opening hours and visitor conditions before setting off.',
        'chateauInfo': {
          'titre': 'Château de Pierrefonds, 60350 Pierrefonds, France',
          'titreAffichage': 'The Château de Pierrefonds',
          'image': 'assets/chateaux/pierrefonds/5.jpg',
          'typeAcces': 'Paid / Château admission',
          'histoire': 'The Château de Pierrefonds is a remarkable French fortress, built in the late fourteenth century for Louis of Orléans. Partly dismantled in the seventeenth century, it was restored in the nineteenth century at the request of Napoleon III, under the direction of architect Eugène Viollet-le-Duc. The restoration created a striking interpretation of medieval architecture, combining historical references with a romantic nineteenth-century vision of the Middle Ages. Its towers, defensive walls and richly decorated interiors overlook the town of Pierrefonds.',
          'saviezVous': 'The castle is famous for its many towers, imposing defensive walls and imaginative nineteenth-century restoration, which gives it a distinctive storybook appearance.',
          'photoAstuce': 'For a striking photograph, frame the main façade from the square, then walk around the outer walls to capture the towers from different angles. Soft morning or late-afternoon light brings out the texture of the stonework.',
          'photosVerticales': [
            'assets/chateaux/pierrefonds/2.webp',
            'assets/chateaux/pierrefonds/1.webp',
            'assets/chateaux/pierrefonds/4.jpg',
          ]
        }
      };
    } else {
      return {
        'pageTitle': 'Château de Pierrefonds : histoire et architecture',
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
        'horairesContent': '''• Château : les horaires de visite varient selon la saison.

• Espaces extérieurs : leur accès peut dépendre de la météo et des conditions du site.

• Fermetures hebdomadaires ou exceptionnelles : consultez les horaires officiels avant votre visite.

• Les horaires peuvent évoluer lors d’événements ou de travaux ; vérifiez les informations officielles avant votre déplacement.''',
        'tarifsTitle': 'Tarifs d’entrée',
        'tarifsContent': '''• Plein tarif : 9 €.
• Gratuit pour les moins de 26 ans, sous réserve des conditions d’éligibilité.
• Audioguide : 4 € en supplément.''',
        'tarifsWarning': '⚠️ Attention : les prix peuvent changer au cours de l’année. Vérifiez toujours les tarifs et les conditions sur le site officiel avant votre visite.',
        'parkingTitle': 'Informations et tarifs des parkings',
        'parkingContent': '''• Des parkings sont disponibles dans le village et à proximité du château.

• Les tarifs et conditions de stationnement dépendent du parking choisi.

• Consultez la signalisation locale et les informations de la commune avant votre visite.

• Les conditions d’accès peuvent évoluer lors des événements et des périodes de forte fréquentation.''',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo',
        'mapsLabel': 'Ouvrir dans Maps',
        'avertissementMeteo': '⚠️ Attention : vérifiez la météo locale à Pierrefonds le jour même, ainsi que les horaires d’ouverture et les conditions de visite, avant de partir.',
        'chateauInfo': {
          'titre': 'Château de Pierrefonds, 60350 Pierrefonds, France',
          'titreAffichage': 'Le château de Pierrefonds',
          'image': 'assets/chateaux/pierrefonds/5.jpg',
          'typeAcces': 'Payant / Billet d’entrée au château',
          'histoire': 'Le château de Pierrefonds est une remarquable forteresse française, édifiée à la fin du XIVe siècle pour Louis d’Orléans. Partiellement démantelé au XVIIe siècle, il fut restauré au XIXe siècle à la demande de Napoléon III, sous la direction de l’architecte Eugène Viollet-le-Duc. Cette restauration propose une interprétation spectaculaire de l’architecture médiévale, mêlant références historiques et vision romantique du Moyen Âge. Ses tours, ses remparts et ses décors intérieurs dominent le village de Pierrefonds.',
          'saviezVous': 'Le château est particulièrement connu pour ses nombreuses tours, ses remparts imposants et sa restauration spectaculaire du XIXe siècle, qui lui donne une silhouette presque féerique.',
          'photoAstuce': 'Pour une belle photo, commencez par la façade principale depuis la place, puis contournez les remparts afin de photographier les tours sous plusieurs angles. La lumière du matin ou de fin d’après-midi met particulièrement en valeur la texture de la pierre.',
          'photosVerticales': [
            'assets/chateaux/pierrefonds/2.webp',
            'assets/chateaux/pierrefonds/1.webp',
            'assets/chateaux/pierrefonds/4.jpg',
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

                  // TARIFS D'ENTRÉE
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
                        Row(
                          children: [
                            Icon(Icons.confirmation_number, color: _currentColor, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              data['tarifsTitle'],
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
                          data['tarifsContent'],
                          style: const TextStyle(
                            color: Color(0xFFB0B4C3),
                            fontSize: 12,
                            height: 1.7,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data['tarifsWarning'],
                          style: const TextStyle(
                            color: Colors.orangeAccent,
                            fontSize: 11,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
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