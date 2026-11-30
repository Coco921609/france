import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants.dart';
import 'profil.dart' hide BubbleTheme, localizedSlides, localizedUi, ArcDeTriomphePainter;

// ===========================================================================
//  PRÉSENTATION : design premium en mode sombre
//  - Haut : grand fond coloré vivant (dégradé + bulles) avec illustration
//  - Interface entièrement en mode sombre, avec cartes bleu nuit et accents colorés
//  La couleur change à chaque slide.
// ===========================================================================

class PresentationScreen extends StatefulWidget {
  final String languageCode;
  const PresentationScreen({super.key, this.languageCode = 'fr'});

  @override
  State<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends State<PresentationScreen>
    with TickerProviderStateMixin {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  late String _currentLanguage;

  late final AnimationController _entrance; // apparition en cascade
  late final AnimationController _ambient; // animations en boucle
  late final AnimationController _pulse; // pulsation du bouton

  static const Color _coral = Color(0xFFFF5252);
  static const Color _teal = Color(0xFF00BFA5);
  static const Color _amber = Color(0xFFFFA726);
  static const Color _violet = Color(0xFF7B61FF);

  static const Color _ink = Color(0xFF14103A); // texte foncé
  static const Color _paper = Color(0xFFFFFCF8); // feuille crème

  static const Map<String, String> _skipLabels = {
    'fr': 'Passer',
    'en': 'Skip',
    'ar': 'تخطي',
  };

  @override
  void initState() {
    super.initState();
    _currentLanguage = widget.languageCode;

    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _entrance.dispose();
    _ambient.dispose();
    _pulse.dispose();
    super.dispose();
  }

  IconData _getSlideIcon(String? iconType) {
    switch (iconType) {
      case 'compass':
        return Icons.explore_rounded;
      case 'landscape':
        return Icons.landscape_rounded;
      case 'stars':
        return Icons.auto_awesome_rounded;
      case 'explore':
        return Icons.travel_explore_rounded;
      default:
        return Icons.location_on_rounded;
    }
  }

  Color _slideColor(String? iconType) {
    switch (iconType) {
      case 'compass':
        return _coral;
      case 'landscape':
        return _teal;
      case 'stars':
        return _amber;
      case 'explore':
        return _violet;
      default:
        return _coral;
    }
  }

  void _cycleLanguage() {
    HapticFeedback.selectionClick();
    setState(() {
      if (_currentLanguage == 'fr') {
        _currentLanguage = 'en';
      } else if (_currentLanguage == 'en') {
        _currentLanguage = 'ar';
      } else {
        _currentLanguage = 'fr';
      }
    });
  }

  void _goNext(int count) {
    if (_currentIndex >= count - 1) {
      _finishOnboarding();
    } else {
      HapticFeedback.selectionClick();
      _controller.nextPage(
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _skip(int count) {
    HapticFeedback.selectionClick();
    _controller.animateToPage(
      count - 1,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _finishOnboarding() async {
    HapticFeedback.mediumImpact();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(languageCode: _currentLanguage),
      ),
    );
  }

  Widget _stagger(double start, double end, Widget child) {
    return AnimatedBuilder(
      animation: _entrance,
      child: child,
      builder: (context, ch) {
        final double p = Curves.easeOutCubic.transform(
          ((_entrance.value - start) / (end - start)).clamp(0.0, 1.0).toDouble(),
        );
        return Opacity(
          opacity: p,
          child: Transform.translate(
            offset: Offset(0, (1 - p) * 26),
            child: ch,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final slides = localizedSlides[_currentLanguage] ?? localizedSlides['fr'] ?? [];
    final uiText = localizedUi[_currentLanguage] ?? localizedUi['fr'] ?? {};
    final bool isRtl = _currentLanguage == 'ar';
    final String nextLabel = uiText['next'] ?? 'Continuer';
    final String finishLabel = uiText['finish'] ?? 'Créer mon profil';
    final String countryLabel = uiText['country'] ?? 'France';
    final String skipLabel = uiText['skip'] ?? _skipLabels[_currentLanguage] ?? 'Passer';
    final int count = slides.length;
    final int safeIndex = count == 0 ? 0 : _currentIndex.clamp(0, count - 1).toInt();
    final Color accent = count == 0 ? _coral : _slideColor('${slides[safeIndex]['icon'] ?? ''}');
    final bool isLast = count > 0 && safeIndex == count - 1;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B1020),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double bottomInset = MediaQuery.of(context).padding.bottom;
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 8),
                    child: _buildTopBar(
                      countryLabel: countryLabel,
                      skipLabel: skipLabel,
                      count: count,
                      showSkip: !isLast,
                    ),
                  ),
                  Expanded(
                    child: count == 0
                        ? const Center(child: Text(''))
                        : PageView.builder(
                      controller: _controller,
                      physics: const BouncingScrollPhysics(),
                      itemCount: count,
                      onPageChanged: (index) {
                        HapticFeedback.selectionClick();
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) => _buildPage(
                        slides[index], index, isRtl, count, 0, 0,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(22, 8, 22, max(14, bottomInset + 10)),
                    child: _buildBottom(
                      count: count,
                      accent: accent,
                      label: isLast ? finishLabel : nextLabel,
                      isLast: isLast,
                      isRtl: isRtl,
                      bottomPad: 0,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  //  BARRE DU HAUT : langue, pays, passer
  // ---------------------------------------------------------------------
  Widget _buildTopBar({
    required String countryLabel,
    required String skipLabel,
    required int count,
    required bool showSkip,
  }) {
    return Row(
      children: [
        Material(
          color: const Color(0xFF172137),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: _cycleLanguage,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF2A3650)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.language_rounded, size: 18, color: Color(0xFFE5EAF5)),
                const SizedBox(width: 7),
                Text(
                  _currentLanguage == 'fr' ? 'FR' : _currentLanguage == 'en' ? 'EN' : 'AR',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFFE5EAF5)),
                ),
              ]),
            ),
          ),
        ),
        const Spacer(),
        Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(color: const Color(0xFF25334F), borderRadius: BorderRadius.circular(11)),
            child: const Icon(Icons.travel_explore_rounded, color: Color(0xFFB8C8EA), size: 19),
          ),
          const SizedBox(width: 9),
          Text(countryLabel, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFFF0F3FA))),
        ]),
        const Spacer(),
        AnimatedOpacity(
          opacity: showSkip ? 1 : 0,
          duration: const Duration(milliseconds: 220),
          child: IgnorePointer(
            ignoring: !showSkip,
            child: TextButton(
              onPressed: () => _skip(count),
              style: TextButton.styleFrom(foregroundColor: const Color(0xFFAAB5CA)),
              child: Text(skipLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  //  UNE PAGE : illustration (haut) + texte (feuille du bas)
  // ---------------------------------------------------------------------
  Widget _buildPage(
      Map<String, dynamic> slide,
      int index,
      bool isRtl,
      int count,
      double sheetH,
      double controlsH,
      ) {
    final String iconType = '${slide['icon'] ?? ''}';
    final Color color = _slideColor(iconType);
    final IconData icon = _getSlideIcon(iconType);
    return AnimatedBuilder(
      animation: _entrance,
      builder: (context, child) {
        final double p = Curves.easeOutCubic.transform(_entrance.value);
        return Opacity(
          opacity: p,
          child: Transform.translate(
            offset: Offset(0, (1 - p) * 12),
            child: child,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 8),
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 430, maxHeight: 390),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.lerp(color, const Color(0xFF111A2D), 0.78)!,
                              const Color(0xFF111827),
                              const Color(0xFF0D1423),
                            ],
                            stops: const [0, 0.58, 1],
                          ),
                          borderRadius: BorderRadius.circular(34),
                          border: Border.all(color: color.withOpacity(0.34), width: 1.2),
                          boxShadow: [
                            BoxShadow(color: color.withOpacity(0.13), blurRadius: 38, spreadRadius: 1, offset: const Offset(0, 16)),
                            BoxShadow(color: Colors.black.withOpacity(0.28), blurRadius: 22, offset: const Offset(0, 12)),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: -34,
                              right: -24,
                              child: Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: color.withOpacity(0.13), width: 1.2),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 38,
                              left: -30,
                              child: Container(
                                width: 105,
                                height: 105,
                                decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.07)),
                              ),
                            ),
                            Center(child: _buildHero(iconType, color)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 9),
                    decoration: BoxDecoration(
                      color: const Color(0xFF080E1A).withOpacity(0.82),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white.withOpacity(0.12)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          (index + 1).toString().padLeft(2, '0'),
                          style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 2),
                        ),
                        const SizedBox(width: 24),
                        Text(
                          '/',
                          style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 24),
                        Text(
                          count.toString().padLeft(2, '0'),
                          style: TextStyle(color: Colors.white.withOpacity(0.62), fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 560),
                padding: const EdgeInsets.fromLTRB(9, 20, 9, 10),
                child: _buildText(
                  tag: '${slide['tag'] ?? ''}',
                  title: '${slide['title'] ?? ''}',
                  highlight: '${slide['highlight'] ?? ''}',
                  description: '${slide['description'] ?? ''}',
                  color: color, icon: icon, isRtl: isRtl, index: index, count: count,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(String iconType, Color color) {
    return LayoutBuilder(
      builder: (context, c) {
        final double s = min(c.maxWidth - 36, c.maxHeight - 36).clamp(120.0, 330.0).toDouble();
        return SizedBox(width: s, height: s, child: CustomPaint(painter: _HeroPainter(animation: _ambient, color: color, kind: iconType)));
      },
    );
  }

  Widget _buildText({
    required String tag,
    required String title,
    required String highlight,
    required String description,
    required Color color,
    required IconData icon,
    required bool isRtl,
    required int index,
    required int count,
  }) {
    final Color deep = Color.lerp(color, const Color(0xFFF0F3FA), 0.48)!;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(5, 6, 5, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            Container(width: 34, height: 34, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: deep, size: 18)),
            const SizedBox(width: 10),
            Expanded(child: Text(tag, softWrap: true, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: deep, letterSpacing: isRtl ? 0 : 1.35))),
          ]),
          const SizedBox(height: 19),
          Text(title, softWrap: true, textAlign: TextAlign.start, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, height: 1.16, letterSpacing: -0.65, color: Color(0xFFF5F7FC))),
          if (highlight.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: BoxDecoration(color: color.withOpacity(0.09), borderRadius: BorderRadius.circular(13)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.auto_awesome_rounded, color: deep, size: 16),
                const SizedBox(width: 8),
                Flexible(child: Text(highlight, softWrap: true, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, height: 1.35, color: deep))),
              ]),
            ),
          ],
          const SizedBox(height: 12),
          Text(description, softWrap: true, textAlign: TextAlign.start, style: const TextStyle(fontSize: 14.5, color: Color(0xFFB0BAD0), height: 1.55, fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  //  BAS : indicateurs + bouton
  // ---------------------------------------------------------------------
  Widget _buildBottom({
    required int count,
    required Color accent,
    required String label,
    required bool isLast,
    required bool isRtl,
    required double bottomPad,
  }) {
    final Color arrowColor = ThemeData.estimateBrightnessForColor(accent) == Brightness.light ? const Color(0xFFF0F3FA) : Colors.white;
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final double pulse = Curves.easeInOut.transform(_pulse.value);
        return Column(mainAxisSize: MainAxisSize.min, children: [
          if (count > 0)
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(count, (index) {
              final bool active = _currentIndex == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: active ? 25 : 7, height: 7,
                decoration: BoxDecoration(color: active ? accent : const Color(0xFF34415B), borderRadius: BorderRadius.circular(8)),
              );
            })),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 58,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color.lerp(accent, const Color(0xFF18243A), 0.52)!,
                    Color.lerp(accent, const Color(0xFF25334D), 0.38)!,
                  ],
                ),
                boxShadow: [BoxShadow(color: const Color(0xFF000000).withOpacity(0.38), blurRadius: 18, offset: const Offset(0, 8))],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _goNext(count),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(children: [
                      const SizedBox(width: 44),
                      Expanded(child: Center(child: AnimatedSwitcher(duration: const Duration(milliseconds: 220), child: Text(label, key: ValueKey<String>(label), softWrap: true, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w800))))),
                      Container(
                        width: 43, height: 43,
                        decoration: BoxDecoration(color: accent, shape: BoxShape.circle, boxShadow: [BoxShadow(color: accent.withOpacity(0.22 + 0.20 * pulse), blurRadius: 12 + 4 * pulse)]),
                        child: Icon(isLast ? Icons.person_add_alt_1_rounded : (isRtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded), color: arrowColor, size: 21),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ]);
      },
    );
  }

}

// ===========================================================================
//  FOND : halos lumineux + bulles flottantes
// ===========================================================================

class _BubblesPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _BubblesPainter({required this.animation, required this.color})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double t = animation.value;
    final double a = t * 2 * pi;

    void halo(Offset c, double r, double o) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              Colors.white.withOpacity(o),
              Colors.white.withOpacity(0.0),
            ],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    halo(Offset(w * 0.15 + sin(a) * w * 0.04, h * 0.16 + cos(a) * h * 0.02),
        w * 0.55, 0.28);
    halo(Offset(w * 0.92 + cos(a) * w * 0.03, h * 0.40 + sin(a) * h * 0.02),
        w * 0.42, 0.18);

    final Random rnd = Random(12);
    final Paint fill = Paint();
    final Paint ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (int i = 0; i < 18; i++) {
      final double x0 = rnd.nextDouble();
      final double y0 = rnd.nextDouble();
      final int sp = 1 + rnd.nextInt(3);
      final double r = 1.5 + rnd.nextDouble() * 3.5;
      final bool isRing = rnd.nextBool();
      final double y = ((y0 - t * sp) % 1.0) * h * 0.62;
      final double x = (x0 + 0.02 * sin(a * sp + i)) * w;
      final double o = 0.16 + 0.22 * (0.5 + 0.5 * sin(a * 3 + i));
      if (isRing) {
        ring.color = Colors.white.withOpacity(o);
        canvas.drawCircle(Offset(x, y), r * 1.8, ring);
      } else {
        fill.color = Colors.white.withOpacity(o);
        canvas.drawCircle(Offset(x, y), r, fill);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BubblesPainter old) => old.color != color;
}

// ===========================================================================
//  ILLUSTRATIONS : une scène dessinée par slide
//  compass -> boussole, landscape -> montagnes, stars -> étoile,
//  explore -> globe, sinon -> repère de lieu
// ===========================================================================

class _HeroPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;
  final String kind;

  _HeroPainter({
    required this.animation,
    required this.color,
    required this.kind,
  }) : super(repaint: animation);

  static const Color _ink = Color(0xFF14103A);
  static const Color _cream = Color(0xFFFFFCF8);

  Color get _deep => Color.lerp(color, _ink, 0.45)!;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = min(size.width, size.height);
    final Offset c = size.center(Offset.zero);
    final double t = animation.value;
    final double a = t * 2 * pi;

    // Disques concentriques de la scène
    canvas.drawCircle(
        c, s * 0.49, Paint()..color = Colors.white.withOpacity(0.12));
    canvas.drawCircle(
        c, s * 0.41, Paint()..color = Colors.white.withOpacity(0.12));

    // Orbite pointillée
    final Rect orbit = Rect.fromCircle(center: c, radius: s * 0.46);
    final Paint dash = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withOpacity(0.55);
    for (int i = 0; i < 36; i++) {
      canvas.drawArc(orbit, i * 2 * pi / 36 + a, 2 * pi / 90, false, dash);
    }

    // Satellites
    for (int k = 0; k < 3; k++) {
      final double ang = a * 2 + k * 2 * pi / 3;
      final Offset pos = c + Offset(cos(ang), sin(ang)) * (s * 0.46);
      canvas.drawCircle(pos, s * 0.026,
          Paint()..color = Colors.white.withOpacity(0.25));
      canvas.drawCircle(
        pos,
        k == 0 ? s * 0.014 : s * 0.010,
        Paint()..color = Colors.white.withOpacity(k == 0 ? 1.0 : 0.75),
      );
    }

    switch (kind) {
      case 'compass':
        _compass(canvas, c, s, a);
        break;
      case 'landscape':
        _landscape(canvas, c, s, a, t);
        break;
      case 'stars':
        _stars(canvas, c, s, a);
        break;
      case 'explore':
        _explore(canvas, c, s, a, t);
        break;
      default:
        _pinScene(canvas, c, s, a, t);
    }
  }

  // ---- Outils ----

  void _shadow(Canvas canvas, Offset center, double r, double s) {
    canvas.drawCircle(
      center + Offset(0, s * 0.035),
      r,
      Paint()
        ..color = Colors.black.withOpacity(0.20)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.035),
    );
  }

  Path _poly(Offset c, double r, List<List<double>> pts) {
    final Path p = Path();
    for (int i = 0; i < pts.length; i++) {
      final double x = c.dx + pts[i][0] * r;
      final double y = c.dy + pts[i][1] * r;
      if (i == 0) {
        p.moveTo(x, y);
      } else {
        p.lineTo(x, y);
      }
    }
    p.close();
    return p;
  }

  Path _starPath(Offset c, double outer, double inner, double rot) {
    final Path p = Path();
    for (int i = 0; i < 10; i++) {
      final double r = i.isEven ? outer : inner;
      final double ang = rot + i * pi / 5;
      final double x = c.dx + cos(ang) * r;
      final double y = c.dy + sin(ang) * r;
      if (i == 0) {
        p.moveTo(x, y);
      } else {
        p.lineTo(x, y);
      }
    }
    p.close();
    return p;
  }

  void _sparkle(Canvas canvas, Offset p, double r, Paint paint) {
    final Path path = Path()
      ..moveTo(p.dx, p.dy - r)
      ..quadraticBezierTo(p.dx, p.dy, p.dx + r, p.dy)
      ..quadraticBezierTo(p.dx, p.dy, p.dx, p.dy + r)
      ..quadraticBezierTo(p.dx, p.dy, p.dx - r, p.dy)
      ..quadraticBezierTo(p.dx, p.dy, p.dx, p.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawPin(
      Canvas canvas, Offset tip, double size, Color fill, Color hole) {
    final Path p = Path()
      ..moveTo(tip.dx, tip.dy)
      ..cubicTo(
        tip.dx - size * 0.9,
        tip.dy - size * 0.75,
        tip.dx - size * 0.62,
        tip.dy - size * 1.7,
        tip.dx,
        tip.dy - size * 1.7,
      )
      ..cubicTo(
        tip.dx + size * 0.62,
        tip.dy - size * 1.7,
        tip.dx + size * 0.9,
        tip.dy - size * 0.75,
        tip.dx,
        tip.dy,
      )
      ..close();
    canvas.drawPath(p, Paint()..color = fill);
    canvas.drawCircle(
      Offset(tip.dx, tip.dy - size * 1.05),
      size * 0.3,
      Paint()..color = hole,
    );
  }

  // ---- Boussole ----

  void _compass(Canvas canvas, Offset c, double s, double a) {
    final double r = s * 0.30;
    _shadow(canvas, c, r, s);
    canvas.drawCircle(c, r, Paint()..color = _cream);
    canvas.drawCircle(
      c,
      r * 0.93,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color.withOpacity(0.25),
    );

    final Paint tick = Paint()..strokeCap = StrokeCap.round;
    for (int i = 0; i < 48; i++) {
      final double ang = i * 2 * pi / 48;
      final bool big = i % 12 == 0;
      final bool mid = i % 4 == 0;
      final double len = big ? 0.20 : (mid ? 0.12 : 0.07);
      final Offset dir = Offset(cos(ang), sin(ang));
      tick.strokeWidth = big ? 3.0 : (mid ? 1.8 : 1.1);
      tick.color = big ? color : _deep.withOpacity(0.28);
      canvas.drawLine(
        c + dir * (r * 0.88),
        c + dir * (r * (0.88 - len)),
        tick,
      );
    }

    // Aiguille qui oscille doucement
    final double ang = -pi / 4 + sin(a * 3) * 0.30;
    final double nl = r * 0.62;
    final double nw = r * 0.13;
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(ang);
    canvas.drawPath(
      Path()
        ..moveTo(0, -nl)
        ..lineTo(-nw, 0)
        ..lineTo(nw, 0)
        ..close(),
      Paint()..color = color,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, nl)
        ..lineTo(-nw, 0)
        ..lineTo(nw, 0)
        ..close(),
      Paint()..color = _deep.withOpacity(0.35),
    );
    canvas.restore();

    canvas.drawCircle(c, r * 0.09, Paint()..color = Colors.white);
    canvas.drawCircle(
      c,
      r * 0.09,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = _deep,
    );
    canvas.drawCircle(c, r * 0.03, Paint()..color = _deep);
  }

  // ---- Montagnes ----

  void _landscape(Canvas canvas, Offset c, double s, double a, double t) {
    final double r = s * 0.40;
    final Rect rect = Rect.fromCircle(center: c, radius: r);
    _shadow(canvas, c, r, s);

    canvas.save();
    canvas.clipPath(Path()..addOval(rect));

    // Ciel
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(color, Colors.white, 0.55)!,
            Color.lerp(color, Colors.white, 0.90)!,
          ],
        ).createShader(rect),
    );

    // Soleil
    final Offset sun = c + Offset(r * 0.38, -r * 0.38);
    final double sr = r * 0.17 * (1 + 0.05 * sin(a * 6));
    canvas.drawCircle(
      sun,
      sr * 2.4,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFD27A).withOpacity(0.55),
            const Color(0xFFFFD27A).withOpacity(0.0),
          ],
        ).createShader(Rect.fromCircle(center: sun, radius: sr * 2.4)),
    );
    canvas.drawCircle(sun, sr, Paint()..color = const Color(0xFFFFC043));

    // Nuages
    for (int i = 0; i < 2; i++) {
      final double span = rect.width + r * 0.8;
      final double x = rect.left - r * 0.4 + ((t * 2 + i * 0.5) % 1.0) * span;
      final double y = c.dy - r * (0.55 - i * 0.22);
      final double cw = r * (0.5 - i * 0.1);
      final Paint cp = Paint()..color = Colors.white.withOpacity(0.95);
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: cw, height: cw * 0.34),
        cp,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x + cw * 0.18, y - cw * 0.1),
          width: cw * 0.5,
          height: cw * 0.34,
        ),
        cp,
      );
    }

    // Montagnes (3 plans)
    canvas.drawPath(
      _poly(c, r, [
        [-1.0, 0.30],
        [-0.55, -0.20],
        [-0.25, 0.12],
        [0.10, -0.30],
        [0.55, 0.15],
        [1.0, -0.05],
        [1.0, 1.0],
        [-1.0, 1.0],
      ]),
      Paint()..color = Color.lerp(color, Colors.white, 0.35)!,
    );
    canvas.drawPath(
      _poly(c, r, [
        [-1.0, 0.55],
        [-0.60, 0.05],
        [-0.20, 0.50],
        [0.20, 0.0],
        [0.65, 0.50],
        [1.0, 0.30],
        [1.0, 1.0],
        [-1.0, 1.0],
      ]),
      Paint()..color = color,
    );
    // Neige du sommet
    canvas.drawPath(
      _poly(c, r, [
        [0.20, 0.0],
        [0.09, 0.14],
        [0.16, 0.11],
        [0.20, 0.15],
        [0.26, 0.11],
        [0.31, 0.14],
      ]),
      Paint()..color = Colors.white,
    );
    canvas.drawPath(
      _poly(c, r, [
        [-1.0, 0.78],
        [-0.50, 0.55],
        [0.0, 0.80],
        [0.50, 0.62],
        [1.0, 0.80],
        [1.0, 1.0],
        [-1.0, 1.0],
      ]),
      Paint()..color = _deep,
    );

    // Oiseaux
    final Paint bp = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = _deep.withOpacity(0.55);
    for (int i = 0; i < 3; i++) {
      final double bx = c.dx - r * 0.5 + i * r * 0.28 + sin(a * 2 + i) * r * 0.03;
      final double by =
          c.dy - r * 0.1 - i * r * 0.12 + sin(a * 3 + i) * r * 0.02;
      final double flap = sin(a * 30 + i) * r * 0.015;
      canvas.drawPath(
        Path()
          ..moveTo(bx - r * 0.07, by - flap)
          ..quadraticBezierTo(
              bx - r * 0.035, by - r * 0.05 + flap, bx, by)
          ..quadraticBezierTo(
              bx + r * 0.035, by - r * 0.05 + flap, bx + r * 0.07, by - flap),
        bp,
      );
    }

    canvas.restore();

    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.012
        ..color = Colors.white.withOpacity(0.9),
    );
  }

  // ---- Étoile ----

  void _stars(Canvas canvas, Offset c, double s, double a) {
    final double outer = s * 0.27 * (1 + 0.03 * sin(a * 6));
    final double rot = -pi / 2 + sin(a * 2) * 0.10;
    _shadow(canvas, c, outer * 0.8, s);

    final Path star = _starPath(c, outer, outer * 0.46, rot);
    canvas.drawPath(star, Paint()..color = _cream);
    canvas.drawPath(
      star,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.03
        ..strokeJoin = StrokeJoin.round
        ..color = _cream,
    );

    final Path inner = _starPath(c, outer * 0.52, outer * 0.24, rot);
    canvas.drawPath(inner, Paint()..color = color);
    canvas.drawPath(
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.012
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );

    // Étincelles qui scintillent
    const List<List<double>> sp = [
      [-0.80, -0.55, 0.075],
      [0.85, -0.35, 0.055],
      [-0.70, 0.60, 0.050],
      [0.65, 0.72, 0.070],
      [0.0, -1.05, 0.045],
    ];
    for (int i = 0; i < sp.length; i++) {
      final Offset pos = c + Offset(sp[i][0] * s * 0.40, sp[i][1] * s * 0.40);
      final double tw = 0.55 + 0.45 * sin(a * 4 + i * 1.3);
      _sparkle(
        canvas,
        pos,
        s * sp[i][2] * tw,
        Paint()..color = Colors.white.withOpacity(0.95),
      );
    }
  }

  // ---- Globe ----

  void _explore(Canvas canvas, Offset c, double s, double a, double t) {
    final double r = s * 0.27;
    final Rect gr = Rect.fromCircle(center: c, radius: r);

    void ring(bool front) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(-0.45);
      final Rect oval =
      Rect.fromCenter(center: Offset.zero, width: s * 0.84, height: s * 0.30);
      final Paint rp = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white.withOpacity(front ? 0.85 : 0.35);
      if (front) {
        canvas.drawArc(oval, 0, pi, false, rp);
      } else {
        canvas.drawOval(oval, rp);
      }
      final double pa = a * 2;
      final Offset pp = Offset(cos(pa) * s * 0.42, sin(pa) * s * 0.15);
      final bool planeFront = sin(pa) > 0;
      if (planeFront == front) {
        canvas.drawCircle(
            pp, s * 0.055, Paint()..color = Colors.white.withOpacity(0.30));
        canvas.drawCircle(pp, s * 0.028, Paint()..color = Colors.white);
      }
      canvas.restore();
    }

    ring(false);
    _shadow(canvas, c, r, s);

    canvas.save();
    canvas.clipPath(Path()..addOval(gr));
    canvas.drawRect(
      gr,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.5),
          radius: 1.1,
          colors: [
            Colors.white,
            Color.lerp(color, Colors.white, 0.55)!,
          ],
        ).createShader(gr),
    );

    // Continents qui défilent
    final Paint land = Paint()..color = color.withOpacity(0.75);
    for (int i = 0; i < 5; i++) {
      final double bx = c.dx - 1.3 * r + ((t + i * 0.2) % 1.0) * 2.6 * r;
      final double by = c.dy + sin(i * 2.3 + 1) * r * 0.55;
      final double br = r * (0.15 + 0.03 * (i % 3));
      canvas.drawOval(
        Rect.fromCenter(
            center: Offset(bx, by), width: br * 2.2, height: br * 1.5),
        land,
      );
    }

    // Méridiens et parallèles
    final Paint grid = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = _deep.withOpacity(0.22);
    final double phase = t * pi;
    for (int k = 0; k < 4; k++) {
      final double w = 2 * r * cos(phase + k * pi / 4).abs();
      canvas.drawOval(
        Rect.fromCenter(center: c, width: max(w, 0.1), height: 2 * r),
        grid,
      );
    }
    for (final double y in [-0.5, 0.0, 0.5]) {
      final double half = sqrt(1 - y * y) * r;
      canvas.drawLine(
        Offset(c.dx - half, c.dy + y * r),
        Offset(c.dx + half, c.dy + y * r),
        grid,
      );
    }
    canvas.restore();

    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = _deep.withOpacity(0.25),
    );

    ring(true);

    // Repère qui rebondit + ondes
    final double ps = s * 0.055;
    final Offset tip = Offset(
      c.dx + r * 0.55,
      c.dy - r * 0.72 - sin(a * 5).abs() * s * 0.012,
    );
    final Offset ground = Offset(c.dx + r * 0.55, c.dy - r * 0.72);
    for (int i = 0; i < 2; i++) {
      final double p = (t * 3 + i * 0.5) % 1.0;
      canvas.drawOval(
        Rect.fromCenter(
          center: ground,
          width: ps * 3.2 * p,
          height: ps * 1.1 * p,
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = Colors.white.withOpacity((1 - p) * 0.8),
      );
    }
    _drawPin(canvas, tip, ps, Colors.white, color);
  }

  // ---- Repère de lieu (par défaut) ----

  void _pinScene(Canvas canvas, Offset c, double s, double a, double t) {
    final double size = s * 0.17;
    final Offset ground = c + Offset(0, s * 0.20);

    for (int i = 0; i < 3; i++) {
      final double p = (t * 3 + i / 3.0) % 1.0;
      canvas.drawOval(
        Rect.fromCenter(
          center: ground,
          width: s * 0.55 * p,
          height: s * 0.19 * p,
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white.withOpacity((1 - p) * 0.7),
      );
    }

    canvas.drawOval(
      Rect.fromCenter(center: ground, width: size * 1.1, height: size * 0.35),
      Paint()..color = Colors.black.withOpacity(0.22),
    );

    final Offset tip = ground - Offset(0, sin(a * 4).abs() * s * 0.04);
    _drawPin(canvas, tip, size, _cream, color);
  }

  @override
  bool shouldRepaint(covariant _HeroPainter old) =>
      old.color != color || old.kind != kind;
}