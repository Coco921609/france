import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;
import 'dart:ui' as ui;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:france/paysages/eaux/cascades_du_herisson.dart' as cascades_du_herisson;
import 'package:france/paysages/eaux/gorges_de_nouailles.dart' as gorges_de_nouailles;
import 'package:france/paysages/eaux/gorges_du_tarn.dart' as gorges_du_tarn;
import 'package:france/paysages/eaux/lac_bleu.dart' as lac_bleu;
import 'package:france/paysages/eaux/lac_d_annecy.dart' as lac_d_annecy;
import 'package:france/paysages/eaux/lac_d_oo.dart' as lac_d_oo;
import 'package:france/paysages/eaux/lac_de_capitello.dart' as lac_de_capitello;
import 'package:france/paysages/eaux/les_4_lacs.dart' as les_4_lacs;
import 'package:france/paysages/eaux/marais_poitevin.dart' as marais_poitevin;
import 'package:france/paysages/eaux/sillans_la_cascade.dart' as sillans_la_cascade;

import 'chateaux/chantilly.dart' as chabtilly;
import 'chateaux/chateau_de_pierrefonds.dart';
import 'chateaux/chateau_de_verseilles.dart';
import 'chateaux/chateau_de_chambord.dart';
import 'chateaux/haut.dart' as haut;
import 'chateaux/chateau_de_marcilly.dart';
import 'chateaux/chateau_de_menthon_saint_bernard.dart';
import 'chateaux/chateau_de_duingt.dart';
import 'chateaux/chateau_de_foix.dart';
import 'chateaux/chateau_de_vincennes.dart';

import 'monuments/havre.dart' as havre;
import 'monuments/dragons.dart' as dragons;
import 'monuments/mont_saint_michel.dart' as mont_saint_michel;
import 'monuments/palais_ideal.dart' as palais_ideal;

import 'paysages/calanques/calanque_de_sugiton.dart' as sugiton;
import 'paysages/calanques/calanques_de_cassis.dart' as cassis;
import 'paysages/calanques/calanques_de_piana.dart' as piana;
import 'paysages/calanques/anse_castalia_anse_bertrand.dart' as anse_castalia_anse_bertrand;
import 'paysages/calanques/anse_a_la_fontaine_capesterre.dart' as anse_a_la_fontaine_capesterre;
import 'paysages/calanques/cote_de_granit_rose.dart' as cote_de_granit_rose;
import 'paysages/calanques/massif_de_l_esterel.dart' as massif_de_l_esterel;

import 'paysages/canyons/altschlossfelsen.dart' as altschlossfelsen;
import 'paysages/canyons/dune_du_pilat.dart' as dune_du_pilat;
import 'paysages/canyons/orgues_d_ille.dart' as orgues_d_ille;
import 'paysages/canyons/rougier_de_camares.dart' as rougier_de_camares;
import 'paysages/canyons/sentier_des_ocres.dart' as sentier_des_ocres;

import 'paysages/eaux/cascades_des_tufs.dart' as cascades_des_tufs;
import 'paysages/eaux/gorges_du_fier.dart' as gorges_du_fier;
import 'paysages/eaux/gorges_du_verdon.dart' as gorges_du_verdon;
import 'paysages/eaux/ile_de_la_vierge.dart' as ile_de_la_vierge;
import 'paysages/eaux/lac_d_allos.dart' as lac_d_allos;
import 'paysages/eaux/lac_de_lorceyrette.dart' as lac_de_lorceyrette;
import 'paysages/eaux/meandre_de_queuille.dart' as meandre_de_queuille;
import 'paysages/eaux/plateau_des_1000_etangs.dart' as plateau_des_1000_etangs;
import'paysages/eaux/canyon_riviere_moustique_petit_bourg.dart' as canyon_riviere_moustique_petit_bourg;
import 'paysages/eaux/pont_du_gard.dart' as pont_du_gard;

import 'paysages/panoramas/etretat.dart' as etretat;
import 'paysages/panoramas/marais_d_aigues_mortes.dart' as marais_d_aigues_mortes;
import 'paysages/panoramas/puy_de_dome.dart' as puy_de_dome;

// Montagnes et grands sites naturels
import 'paysages/montagnes/mont_blanc.dart' as mont_blanc;
import 'paysages/montagnes/pic_du_canigou.dart' as pic_du_canigou;
import 'paysages/montagnes/montagne_sainte_victoire.dart' as montagne_sainte_victoire;
import 'paysages/montagnes/aiguilles_de_bavella.dart' as aiguilles_de_bavella;
import 'paysages/montagnes/terrils_jumeaux_haillicourt.dart' as terrils_jumeaux_haillicourt;
import 'paysages/montagnes/roche_verre_bouteille_dos_dane.dart' as roche_verre_bouteille_dos_dane;
import 'paysages/montagnes/cirque_de_navacelles.dart' as cirque_de_navacelles;
import 'paysages/montagnes/dentelles_de_montmirail.dart' as dentelles_de_montmirail;

import 'paysages/parcs/buttes_chaumont.dart' as buttes_chaumont;
import 'paysages/parcs/chemin_des_cimes.dart' as chemin_des_cimes;
import 'paysages/parcs/foret_de_broceliande.dart' as foret_de_broceliande;
import 'paysages/parcs/foret_fontainebleau.dart' as foret_fontainebleau;
import 'paysages/parcs/parc_monceau.dart' as parc_monceau;
import 'paysages/parcs/foret_des_volcans_montagne_pelee.dart' as foret_des_volcans_montagne_pelee;
import 'paysages/parcs/foret_des_makes.dart' as foret_des_makes;
import 'paysages/parcs/parc_grandes_fougeres_farino.dart' as parc_grandes_fougeres_farino;

import 'Curiosites/camargue.dart' as camargue;
import 'Curiosites/reserve_de_scandola.dart' as reserve_de_scandola;
import 'Curiosites/puits_tournants_frechencourt.dart' as puits_tournants_frechencourt;
import 'Curiosites/hottee_du_diable_coincy.dart' as hottee_du_diable_coincy;
import 'Curiosites/trou_de_bone_mare.dart' as trou_de_bone_mare;
import 'Curiosites/gouffre_de_padirac.dart' as gouffre_de_padirac;
import 'Curiosites/pont_d_arc.dart' as pont_d_arc;

import 'parametres.dart';
import 'favoris.dart';


// ===========================================================================
//  SYSTÈME DE DESIGN
//  (partagé avec favoris.dart et parametres.dart)
// ===========================================================================
class ModernTheme {
  static const Color background = Color(0xFF07080F);
  static const Color surface = Color(0xFF10121F);
  static const Color surfaceCard = Color(0xFF181B2E);
  static const Color primaryAccent = Color(0xFF7C5CFF);
  static const Color secondaryAccent = Color(0xFFFF5C8A); // cœur / favoris
  static const Color gold = Color(0xFFFFC857);
  static const Color textLight = Color(0xFFF4F5FA);
  static const Color textMuted = Color(0xFF9A9FB8);
  static const Color borderLight = Color(0xFF272B47);

  // Palette « carte postale » utilisée par les cartes de lieux.
  static const Color postcardPaper = Color(0xFFF7F1E3);
  static const Color postcardPaperShade = Color(0xFFEFE6D1);
  static const Color postcardInk = Color(0xFF2E2A3D);
  static const Color postcardInkMuted = Color(0xFF6E6658);
  static const Color postcardRed = Color(0xFFD8473B);
  static const Color postcardBlue = Color(0xFF2E5AA8);
}

/// Retire les emojis / symboles placés au début d'un libellé.
String luxClean(String s) =>
    s.replaceFirst(RegExp(r'^[^\p{L}\p{N}]+', unicode: true), '').trim();

/// Éclaircit (amount < 0) ou assombrit (amount > 0) une couleur en gardant sa teinte.
Color luxShade(Color c, double amount) {
  final HSLColor hsl = HSLColor.fromColor(c);
  return hsl
      .withLightness((hsl.lightness - amount).clamp(0.0, 1.0).toDouble())
      .toColor();
}

/// Dégradé monochrome (même teinte) pour les boutons et états actifs.
LinearGradient luxGradient(Color c) => LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [luxShade(c, -0.05), luxShade(c, 0.10)],
);

/// Style des grands titres : empattement façon magazine de voyage.
TextStyle luxDisplay(
    double size, {
      Color color = Colors.white,
      bool rtl = false,
      double height = 1.08,
      double letterSpacing = -0.8,
      FontWeight weight = FontWeight.w700,
    }) {
  return TextStyle(
    color: color,
    fontSize: size,
    height: height,
    fontWeight: rtl ? FontWeight.w800 : weight,
    letterSpacing: rtl ? 0 : letterSpacing,
    fontFamily: rtl ? null : 'Georgia',
    fontFamilyFallback: rtl ? null : const ['Times New Roman', 'serif'],
  );
}

/// « 3 lieux », « 1 place », « 5 أماكن »…
String luxPlaces(int n, String lang) {
  if (lang == 'en') return n == 1 ? '1 place' : '$n places';
  if (lang == 'ar') {
    if (n == 1) return 'مكان واحد';
    if (n == 2) return 'مكانان';
    if (n >= 3 && n <= 10) return '$n أماكن';
    return '$n مكانًا';
  }
  return n <= 1 ? '$n lieu' : '$n lieux';
}

/// Icône, couleur et libellé court de chaque catégorie.
class LuxCategory {
  LuxCategory._();

  static const Map<String, IconData> _icons = {
    'catChateauxHeritage': Icons.fort_rounded,
    'catCanyons': Icons.landscape_rounded,
    'catMontagnes': Icons.filter_hdr_rounded,
    'catGorges': Icons.water_drop_rounded,
    'catParks': Icons.park_rounded,
    'catPanoramas': Icons.terrain_rounded,
    'catCalanques': Icons.waves_rounded,
    'catCuriosites': Icons.auto_awesome_rounded,
    'catMonuments': Icons.account_balance_rounded,
  };

  static const Map<String, Color> _colors = {
    'catChateauxHeritage': Color(0xFFFFC857),
    'catCanyons': Color(0xFFFF8A4C),
    'catMontagnes': Color(0xFFA3B8CC),
    'catGorges': Color(0xFF2DD4BF),
    'catParks': Color(0xFF4ADE80),
    'catPanoramas': Color(0xFF8AB4FF),
    'catCalanques': Color(0xFF22D3EE),
    'catCuriosites': Color(0xFFF472B6),
    'catMonuments': Color(0xFFB794F6),
  };

  static const Map<String, Map<String, String>> _short = {
    'catChateauxHeritage': {'fr': 'Châteaux', 'en': 'Castles', 'ar': 'القلاع'},
    'catCanyons': {'fr': 'Canyons', 'en': 'Canyons', 'ar': 'الأخدود'},
    'catGorges': {'fr': 'Eaux', 'en': 'Waters', 'ar': 'المياه'},
    'catMontagnes': {'fr': 'Montagnes', 'en': 'Mountains', 'ar': 'الجبال'},
    'catParks': {'fr': 'Parcs & forêts', 'en': 'Parks & forests', 'ar': 'الحدائق والغابات'},
    'catPanoramas': {'fr': 'Panoramas', 'en': 'Panoramas', 'ar': 'المناظر'},
    'catCalanques': {'fr': 'Calanques', 'en': 'Coves', 'ar': 'الخلجان'},
    'catCuriosites': {'fr': 'Curiosités', 'en': 'Wonders', 'ar': 'العجائب'},
    'catMonuments': {'fr': 'Monuments', 'en': 'Monuments', 'ar': 'المعالم'},
  };

  static IconData icon(String key) => _icons[key] ?? Icons.place_rounded;

  static Color color(String key) => _colors[key] ?? ModernTheme.primaryAccent;

  static String shortLabel(String key, String lang) {
    final Map<String, String>? m = _short[key];
    if (m == null) return key;
    return m[lang] ?? m['fr'] ?? key;
  }
}

/// Fond : encre profonde + deux halos de la couleur du thème.
class LuxBackdrop extends StatelessWidget {
  final Color color;
  final Widget child;

  const LuxBackdrop({super.key, required this.color, required this.child});

  Widget _glow(Color c, double size, double opacity) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [c.withOpacity(opacity), c.withOpacity(0.0)],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(begin: color, end: color),
      duration: const Duration(milliseconds: 500),
      child: child,
      builder: (context, animated, staticChild) {
        final Color c = animated ?? color;
        return Stack(
          children: [
            const Positioned.fill(child: ColoredBox(color: ModernTheme.background)),
            Positioned(top: -200, left: -150, child: _glow(c, 540, 0.24)),
            Positioned(bottom: -240, right: -170, child: _glow(c, 500, 0.11)),
            Positioned.fill(child: staticChild!),
          ],
        );
      },
    );
  }
}

/// Panneau « verre » (flou optionnel).
class LuxGlass extends StatelessWidget {
  final Widget? child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;
  final double blur;
  final double fillOpacity;
  final double borderOpacity;
  final Gradient? gradient;
  final AlignmentGeometry? alignment;

  const LuxGlass({
    super.key,
    this.child,
    this.radius = 22,
    this.padding = EdgeInsets.zero,
    this.width,
    this.height,
    this.blur = 0,
    this.fillOpacity = 0.07,
    this.borderOpacity = 0.12,
    this.gradient,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius br = BorderRadius.circular(radius);
    final Widget box = Container(
      width: width,
      height: height,
      padding: padding,
      alignment: alignment,
      decoration: BoxDecoration(
        borderRadius: br,
        color: gradient == null ? Colors.white.withOpacity(fillOpacity) : null,
        gradient: gradient,
        border: Border.all(color: Colors.white.withOpacity(borderOpacity), width: 1),
      ),
      child: child,
    );
    if (blur <= 0) return box;
    return ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: box,
      ),
    );
  }
}

/// Effet de pression : l'élément rétrécit légèrement sous le doigt.
class LuxPress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;

  const LuxPress({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.97,
  });

  @override
  State<LuxPress> createState() => _LuxPressState();
}

class _LuxPressState extends State<LuxPress> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? widget.pressedScale : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Texte « mots entiers » : jamais de « … », jamais un mot coupé en deux.
/// Les lignes ne passent à la ligne qu'ENTRE les mots. Si le mot le plus long
/// ne tient pas dans la largeur disponible, la taille de la police est réduite
/// juste ce qu'il faut pour qu'il tienne en entier.
class LuxText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final double minScale;

  const LuxText(
      this.text, {
        super.key,
        this.style,
        this.textAlign,
        this.maxLines,
        this.overflow,
        this.softWrap,
        this.minScale = 0.5,
      });

  // Les mots sont séparés par les espaces, les tirets et les barres obliques.
  static final RegExp _splitter = RegExp(r'[\s\-–—/]+');

  static String _punctuation(String value) {
    // Espace typographique avant ? et ! dans les trois langues de l’application.
    return value.replaceAllMapped(RegExp(r'\s*([?!؟！])'), (match) => ' ${match[1]}').replaceAll(RegExp(r' {2,}'), ' ').trim();
  }

  @override
  Widget build(BuildContext context) {
    final String displayText = _punctuation(text);
    return LayoutBuilder(
      builder: (context, constraints) {
        TextStyle? effective = style;
        final double maxW = constraints.maxWidth;
        if (softWrap != false && maxW.isFinite && maxW > 0 && displayText.isNotEmpty) {
          final TextStyle base = DefaultTextStyle.of(context).style.merge(style);
          final double size = base.fontSize ?? 14;
          final TextDirection dir = Directionality.of(context);
          final TextScaler scaler = MediaQuery.textScalerOf(context);
          double widest = 0;
          for (final String word in displayText.split(_splitter)) {
            if (word.isEmpty) continue;
            final TextPainter tp = TextPainter(
              text: TextSpan(text: word, style: base),
              textDirection: dir,
              textScaler: scaler,
            )..layout();
            if (tp.width > widest) widest = tp.width;
            tp.dispose();
          }
          if (widest > maxW) {
            final double k = (maxW / widest).clamp(minScale, 1.0).toDouble() * 0.97;
            effective = (style ?? const TextStyle()).copyWith(fontSize: size * k);
          }
        }
        return Text(
          displayText,
          style: effective,
          textAlign: textAlign,
          maxLines: maxLines == 1 ? null : maxLines,
          overflow: maxLines == 1 ? null : overflow,
          softWrap: maxLines == 1 ? true : softWrap,
        );
      },
    );
  }
}

/// Défilement « site web » : la souris, le trackpad et le stylet font défiler
/// la page en glissant, pas de rebond élastique en haut ni en bas, pas de halo.
class LuxSiteScrollBehavior extends MaterialScrollBehavior {
  const LuxSiteScrollBehavior();

  @override
  Set<ui.PointerDeviceKind> get dragDevices => <ui.PointerDeviceKind>{
    ui.PointerDeviceKind.touch,
    ui.PointerDeviceKind.mouse,
    ui.PointerDeviceKind.stylus,
    ui.PointerDeviceKind.invertedStylus,
    ui.PointerDeviceKind.trackpad,
    ui.PointerDeviceKind.unknown,
  };

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const ClampingScrollPhysics(parent: AlwaysScrollableScrollPhysics());

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) => child;

  // La barre de défilement de la page est posée à la main (voir build).
  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) => child;
}

/// Anneau lumineux qui tourne autour d'un avatar.
class LuxRingPainter extends CustomPainter {
  final double angle;
  final Color color;

  LuxRingPainter({required this.angle, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    final double r = size.width / 2 - 3;
    final Rect rect = Rect.fromCircle(center: c, radius: r);

    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withOpacity(0.14),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          colors: [
            color.withOpacity(0.0),
            color,
            luxShade(color, -0.18),
            color.withOpacity(0.0),
          ],
          stops: const [0.0, 0.5, 0.8, 1.0],
          transform: GradientRotation(angle),
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant LuxRingPainter old) =>
      old.angle != angle || old.color != color;
}

// ===========================================================================
//  DÉCOR « CARTE POSTALE »
//  (liseré « par avion », tampon-timbre et cachet de la poste des cartes
//  de lieux : purement décoratif, aucun texte traduisible ici.)
// ===========================================================================

/// Liseré pointillé rouge/bleu façon enveloppe « Par Avion », tout le tour
/// de la carte, à l'intérieur de ses coins arrondis.
class _AirmailBorderPainter extends CustomPainter {
  const _AirmailBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2.2, 2.2, size.width - 4.4, size.height - 4.4),
      const Radius.circular(17),
    );
    final Path path = Path()..addRRect(rrect);
    final Paint red = Paint()
      ..color = ModernTheme.postcardRed
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    final Paint blue = Paint()
      ..color = ModernTheme.postcardBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    const double dash = 7.5, gap = 5.5;
    for (final ui.PathMetric metric in path.computeMetrics()) {
      double d = 0;
      bool isRed = true;
      while (d < metric.length) {
        final double next = math.min(d + dash, metric.length);
        canvas.drawPath(metric.extractPath(d, next), isRed ? red : blue);
        d = next + gap;
        isRed = !isRed;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AirmailBorderPainter oldDelegate) => false;
}

/// Petit filet pointillé façon ligne d'adresse d'une carte postale.
class _DashedDividerPainter extends CustomPainter {
  final Color color;
  const _DashedDividerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    const double dash = 4, gap = 3.5;
    final double y = size.height / 2;
    double x = 0;
    while (x < size.width) {
      final double next = math.min(x + dash, size.width);
      canvas.drawLine(Offset(x, y), Offset(next, y), paint);
      x = next + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedDividerPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Remplit un rectangle arrondi puis « perfore » son contour de petites
/// encoches de la couleur du papier, façon dentelure de timbre-poste.
class _StampPerforationPainter extends CustomPainter {
  final Color fill;
  final Color holeColor;
  const _StampPerforationPainter({required this.fill, required this.holeColor});

  @override
  void paint(Canvas canvas, Size size) {
    final RRect base = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(3));
    canvas.drawRRect(base, Paint()..color = fill);
    canvas.drawRRect(
      base.deflate(2.4),
      Paint()
        ..color = Colors.white.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    const double r = 2.1;
    final double step = r * 2.6;
    final int nx = math.max(3, (size.width / step).round());
    final int ny = math.max(3, (size.height / step).round());
    final Paint hole = Paint()..color = holeColor;
    for (int i = 0; i <= nx; i++) {
      final double cx = size.width * i / nx;
      canvas.drawCircle(Offset(cx, 0), r, hole);
      canvas.drawCircle(Offset(cx, size.height), r, hole);
    }
    for (int j = 1; j < ny; j++) {
      final double cy = size.height * j / ny;
      canvas.drawCircle(Offset(0, cy), r, hole);
      canvas.drawCircle(Offset(size.width, cy), r, hole);
    }
  }

  @override
  bool shouldRepaint(covariant _StampPerforationPainter oldDelegate) =>
      oldDelegate.fill != fill || oldDelegate.holeColor != holeColor;
}

/// Mini-timbre décoratif (dentelures + icône de catégorie), posé en coin
/// de la légende, légèrement incliné comme collé à la main.
class _PostageStamp extends StatelessWidget {
  final Color color;
  final IconData icon;
  final double size;

  const _PostageStamp({required this.color, required this.icon, this.size = 28});

  @override
  Widget build(BuildContext context) {
    final double h = size * 1.2;
    return Transform.rotate(
      angle: -0.12,
      child: DecoratedBox(
        decoration: const BoxDecoration(color: ModernTheme.postcardPaper),
        child: SizedBox(
          width: size,
          height: h,
          child: CustomPaint(
            painter: _StampPerforationPainter(fill: color, holeColor: ModernTheme.postcardPaper),
            child: Center(
              child: Icon(icon, size: size * 0.5, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

/// Cachet de la poste (deux cercles pointillés + coche), utilisé pour
/// signaler qu'un lieu a déjà été visité : la carte postale a été « envoyée ».
class _PostmarkPainter extends CustomPainter {
  final Color color;
  const _PostmarkPainter({required this.color});

  void _dashedCircle(Canvas canvas, Offset center, double radius, double strokeWidth, double dashDeg, double gapDeg) {
    final Paint paint = Paint()
      ..color = color.withOpacity(0.88)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    final double dash = dashDeg * math.pi / 180;
    final double gap = gapDeg * math.pi / 180;
    double angle = 0;
    while (angle < math.pi * 2) {
      final double sweep = math.min(dash, math.pi * 2 - angle);
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), angle, sweep, false, paint);
      angle += dash + gap;
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    _dashedCircle(canvas, c, size.width / 2 - 1, 2.2, 11, 6);
    _dashedCircle(canvas, c, size.width / 2 - 7, 1.5, 7, 5);
  }

  @override
  bool shouldRepaint(covariant _PostmarkPainter oldDelegate) => oldDelegate.color != color;
}

// ===========================================================================
//  ÉCRAN D'ACCUEIL
// ===========================================================================
class AccueilScreen extends StatefulWidget {
  final String userName;
  final String languageCode;
  final String selectedAvatar;
  final Color themeColor;

  const AccueilScreen({
    super.key,
    required this.userName,
    required this.languageCode,
    required this.selectedAvatar,
    required this.themeColor,
  });

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> with TickerProviderStateMixin {
  late String _currentLang;
  late String _userName;
  late String _selectedAvatar;
  late Color _themeColor;
  // 0: Châteaux · 1: Accueil · 2: Paysages · 3: Monuments · 4: Sites naturels
  int _currentIndex = 1;
  List<String> _favoriteKeys = [];
  final List<int> _tabHistory = [1];

  String _feedFilter = 'all';
  final Map<String, GlobalKey> _sectionKeys = {};
  final Set<int> _openFamilies = {2, 4};
  String _query = '';
  int _heroPage = 0;
  Timer? _heroTimer;
  Timer? _monthlyRecommendationTimer;
  int _lastRecommendationMonth = DateTime.now().year * 12 + DateTime.now().month;

  late final AnimationController _entryAnimController =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  late final Animation<double> _fadeAnimation =
  CurvedAnimation(parent: _entryAnimController, curve: Curves.easeOutCubic);
  late final AnimationController _ambientController =
  AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();

  final PageController _heroController = PageController(viewportFraction: 0.82);
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final LabStore _lab = LabStore(); // Atelier Voyage (20 fonctionnalités)
  final FlutterTts _voice = FlutterTts();
  bool _webVoicePending = true;
  Map<String, String>? _selectedVoice;
  List<Map<String, String>> _availableVoices = [];
  String _selectedVoiceGender = 'female';
  double _voiceRate = 1.0;
  double _voiceVolume = 1.0;
  bool _voicePaused = false;
  String _lastVoiceText = '';


  final Map<String, Map<String, String>> _translations = {
    'fr': {
      'welcome': 'Bonjour',
      'explore': 'Explore la France',
      'headline': 'La France,\nautrement.',
      'franceIntro': 'Partez à la découverte des plus beaux trésors, monuments historiques et paysages spectaculaires de la France à travers un voyage inoubliable.',
      'monuments': 'Monuments',
      'sites': 'Sites naturels',
      'monumentsIntro': 'Églises, ouvrages romains et palais insolites : les monuments qui racontent la France.',
      'sitesIntro': 'Gorges, lacs, forêts et curiosités naturelles à explorer.',
      'chateauxIntro': 'Plongez au cœur de l’histoire royale en explorant les plus majestueux châteaux et domaines du patrimoine français.',
      'paysagesIntro': 'Évadez-vous à travers des canyons grandioses, des lacs cristallins et des panoramas naturels d’exception.',
      'chateaux': 'Châteaux',
      'home': 'Évasion',
      'paysages': 'Paysages',
      'favorisBtn': 'Mes Favoris',
      'selectAllFavs': 'Tout ajouter aux favoris',
      'removeAllFavs': 'Tout retirer des favoris',
      'settings': 'Paramètres',
      'changeLangLabel': 'Langue de l’application',
      'discover': 'Découvrir',
      'featured': 'À la une',
      'searchHint': 'Rechercher un lieu',
      'all': 'Tous',
      'noResults': 'Aucun résultat',
      'noResultsHint': 'Essayez un autre mot ou changez de catégorie.',
      'catChateauxHeritage': '🏰 Châteaux & Patrimoine Historique',
      'catCanyons': '🏜️ Canyons & Déserts',
      'catGorges': '🛶 Gorges, lacs & cascades',
      'catMontagnes': '⛰️ Montagnes',
      'catParks': '🌳 Parcs & forêts',
      'catPanoramas': '🌋 Panoramas & reliefs',
      'catCalanques': '🌊 Calanques & côtes',
      'catCuriosites': '✨ Curiosités naturelles',
      'catMonuments': '⛪ Monuments & Lieux Historiques',
    },
    'en': {
      'welcome': 'Hello',
      'explore': 'Explore France',
      'headline': 'France,\nreimagined.',
      'franceIntro': 'Set out to discover France’s most beautiful treasures, historical monuments, and spectacular landscapes through an unforgettable journey.',
      'monuments': 'Monuments',
      'sites': 'Natural sites',
      'monumentsIntro': 'Churches, Roman works and unusual palaces\u00A0: the monuments that tell the story of France.',
      'sitesIntro': 'Gorges, lakes, forests and natural wonders to explore.',
      'chateauxIntro': 'Dive into royal history by exploring the most majestic castles and estates of French heritage.',
      'paysagesIntro': 'Escape through grandiose canyons, crystalline lakes, and exceptional natural panoramas.',
      'chateaux': 'Castles',
      'home': 'Explore',
      'paysages': 'Landscapes',
      'favorisBtn': 'My Favorites',
      'selectAllFavs': 'Add all to favorites',
      'removeAllFavs': 'Remove all from favorites',
      'settings': 'Settings',
      'changeLangLabel': 'App language',
      'discover': 'Discover',
      'featured': 'Featured',
      'searchHint': 'Search a place',
      'all': 'All',
      'noResults': 'No results',
      'noResultsHint': 'Try another word or switch category.',
      'catChateauxHeritage': '🏰 Castles & Historical Heritage',
      'catCanyons': '🏜️ Canyons & Deserts',
      'catGorges': '🛶 Gorges, Lakes & Waterfalls',
      'catMontagnes': '⛰️ Mountains',
      'catParks': '🌳 Parks & Forests',
      'catPanoramas': '🌋 Views & Peaks',
      'catCalanques': '🌊 Coves & Coasts',
      'catCuriosites': '✨ Natural Wonders',
      'catMonuments': '⛪ Monuments & Historical Sites',
    },
    'ar': {
      'welcome': 'أهلاً',
      'explore': 'استكشف فرنسا',
      'headline': 'فرنسا\nبعين جديدة',
      'franceIntro': 'انطلق في اكتشاف أجمل كنوز فرنسا ومعالمها التاريخية ومناظرها الطبيعية الخلابة من خلال رحلة لا تنسى.',
      'monuments': 'المعالم',
      'sites': 'المواقع الطبيعية',
      'monumentsIntro': 'كنائس وآثار رومانية وقصور فريدة\u00A0: معالم تروي تاريخ فرنسا.',
      'sitesIntro': 'مضايق وبحيرات وغابات وعجائب طبيعية للاستكشاف.',
      'chateauxIntro': 'غوصوا في أعماق التاريخ الملكي من خلال استكشاف أروع القلاع والمعالم التاريخية الفرنسية.',
      'paysagesIntro': 'اهربوا إلى طبيعة خلابة بين الأخدود المذهلة، البحيرات الصافية والمناظر الطبيعية الاستثنائية.',
      'chateaux': 'القلاع',
      'home': 'الرئيسية',
      'paysages': 'المناظر',
      'favorisBtn': 'المفضلة',
      'selectAllFavs': 'إضافة الكل إلى المفضلة',
      'removeAllFavs': 'إزالة الكل من المفضلة',
      'settings': 'الإعدادات',
      'changeLangLabel': 'لغة التطبيق',
      'discover': 'اكتشف',
      'featured': 'الأبرز',
      'searchHint': 'ابحث عن وجهة',
      'all': 'الكل',
      'noResults': 'لا توجد نتائج',
      'noResultsHint': 'جرّب كلمة أخرى أو غيّر الفئة.',
      'catChateauxHeritage': '🏰 القلاع والتراث التاريخي',
      'catCanyons': '🏜️ الأخدود والصحاري',
      'catGorges': '🛶 المضايق والبحيرات والشلالات',
      'catMontagnes': '⛰️ الجبال',
      'catParks': '🌳 الحدائق والغابات',
      'catPanoramas': '🌋 المناظر والقمم',
      'catCalanques': '🌊 الخلجان والسواحل',
      'catCuriosites': '✨ عجائب طبيعية',
      'catMonuments': '⛪ المعالم والمواقع التاريخية',
    },
  };

  List<Map<String, dynamic>> get _chateauxCategories => [
    {
      'categoryKey': 'catChateauxHeritage',
      'items': [
        {
          'key': 'chateau_de_verseilles',
          'name': {'fr': '🏰 Château de Versailles', 'en': '🏰 Palace of Versailles', 'ar': '🏰 قصر فرساي'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_verseilles', {'fr': 'Ancienne résidence royale des rois de France.', 'en': 'Former royal residence of the kings of France.', 'ar': 'المقر الملكي السابق لملوك فرنسا.'}),
          'imagepath': 'assets/chateaux/versailles/1.jpg'
        },
        {
          'key': 'chateau_de_chambord',
          'name': {'fr': '🏰 Château de Chambord', 'en': '🏰 Chambord Castle', 'ar': '🏰 قلعة شامبور'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_chambord', {'fr': 'Chef-d’œuvre de la Renaissance française.', 'en': 'Masterpiece of the French Renaissance.', 'ar': 'تحفة عصر النهضة الفرنسية.'}),
          'imagepath': 'assets/chateaux/cham/2.jpg'
        },
        {
          'key': 'chateau_du_haut_koenigsbourg',
          'name': {'fr': '🏰 Château du Haut-Kœnigsbourg', 'en': '🏰 Haut-Kœnigsbourg Castle', 'ar': '🏰 قلعة أوت كونيغسبورغ'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_du_haut_koenigsbourg', {'fr': 'Forteresse médiévale restaurée dominant la plaine d’Alsace.', 'en': 'Restored medieval fortress overlooking the Alsace plain.', 'ar': 'قلعة من العصور الوسطى تطل على سهل الألزاس.'}),
          'imagepath': 'assets/chateaux/haut_koenigsbourg/2.webp'
        },
        {
          'key': 'chateau_de_chantilly',
          'name': {'fr': '🏰 Château de Chantilly', 'en': '🏰 Chantilly Castle', 'ar': '🏰 قلعة شانتيي'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_chantilly', {'fr': 'Domaine royal, musée Condé et jardins à la française.', 'en': 'Royal estate, Condé museum and French gardens.', 'ar': 'ملكية ملكية ومتحف كوندي وحدائق فرنسية.'}),
          'imagepath': 'assets/chateaux/chantilly/5.jpg'
        },
        {
          'key': 'chateau_de_pierrefonds',
          'name': {'fr': '🏰 Château de Pierrefonds', 'en': '🏰 Pierrefonds Castle', 'ar': '🏰 قلعة بييرفون'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_pierrefonds', {'fr': 'Forteresse romantique restaurée par Viollet-le-Duc.', 'en': 'Romantic fortress restored by Viollet-le-Duc.', 'ar': 'قلعة رومانسية رممها فيوليه لو دوك.'}),
          'imagepath': 'assets/chateaux/pierrefonds/3.jpg'
        },
        {
          'key': 'chateau_de_marcilly',
          'name': {'fr': '🏰 Château de Marcilly', 'en': '🏰 Marcilly Castle', 'ar': '🏰 قلعة مارسيي'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_marcilly', {'fr': 'Élégante demeure nichée au cœur de la campagne.', 'en': 'Elegant residence nestled in the countryside.', 'ar': 'مقر أنيق وسط الريف.'}),
          'imagepath': 'assets/chateaux/marcilly/1.jpg'
        },
        {
          'key': 'chateau_de_menthon_saint_bernard',
          'name': {'fr': '🏰 Château de Menthon-Saint-Bernard', 'en': '🏰 Menthon-Saint-Bernard Castle', 'ar': '🏰 قلعة مونتون سان برنار'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_menthon_saint_bernard', {'fr': 'Silhouette féerique au bord du lac d’Annecy.', 'en': 'Fairy-tale silhouette on the shores of Lake Annecy.', 'ar': 'قلعة ساحرة على ضفاف بحيرة أنسي.'}),
          'imagepath': 'assets/chateaux/menthon/3.webp'
        },
        {
          'key': 'chateau_de_duingt',
          'name': {'fr': '🏰 Château de Duingt', 'en': '🏰 Duingt Castle', 'ar': '🏰 قلعة دوينت'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_duingt', {'fr': 'Petit château posé sur une presqu’île du lac d’Annecy.', 'en': 'Small castle on a peninsula of Lake Annecy.', 'ar': 'قلعة صغيرة على شبه جزيرة في بحيرة أنسي.'}),
          'imagepath': 'assets/chateaux/duingt/2.jpg'
        },
        {
          'key': 'chateau_de_foix',
          'name': {'fr': '🏰 Château de Foix', 'en': '🏰 Foix Castle', 'ar': '🏰 قلعة فوا'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_foix', {'fr': 'Trois tours médiévales dominant les Pyrénées ariégeoises.', 'en': 'Three medieval towers overlooking the Ariège Pyrenees.', 'ar': 'ثلاثة أبراج من العصور الوسطى تطل على جبال البيرينيه.'}),
          'imagepath': 'assets/chateaux/foix/1.webp'
        },
        {
          'key': 'chateau_de_vincennes',
          'name': {'fr': '🏰 Château de Vincennes', 'en': '🏰 Vincennes Castle', 'ar': '🏰 قلعة فانسين'}[_currentLang]!,
          'desc': _getLocalizedDesc('chateau_de_vincennes', {'fr': 'Plus haut donjon médiéval d’Europe aux portes de Paris.', 'en': 'Tallest medieval keep in Europe at the gates of Paris.', 'ar': 'أعلى برج من العصور الوسطى في أوروبا عند مداخل باريس.'}),
          'imagepath': 'assets/chateaux/vincennes/1.jpg'
        },
      ],
    },
  ];

  List<Map<String, dynamic>> get _monumentsCategories => [
    {
      'categoryKey': 'catMonuments',
      'items': [
        {
          'key': 'eglise_saint_joseph_du_havre',
          'name': {'fr': '⛪ Église Saint-Joseph du Havre', 'en': '⛪ St. Joseph’s Church, Le Havre', 'ar': '⛪ كنيسة القديس يوسف في لوهافر'}[_currentLang]!,
          'desc': _getLocalizedDesc('eglise_saint_joseph_du_havre', {'fr': 'Tour-lanterne emblématique conçue par Auguste Perret.', 'en': 'Iconic lantern tower designed by Auguste Perret.', 'ar': 'برج فانوس شهير من تصميم أوغست بيريه.'}),
          'imagepath': 'assets/havre/5.jpg'
        },
        {
          'key': 'pont_du_gard',
          'name': {'fr': '🏛️ Pont du Gard', 'en': '🏛️ Pont du Gard', 'ar': '🏛️ جسر غار'}[_currentLang]!,
          'desc': _getLocalizedDesc('pont_du_gard', {'fr': 'Chef-d’œuvre de l’architecture romaine.', 'en': 'Masterpiece of Roman architecture.', 'ar': 'تحفة الهندسة المعمارية الرومانية.'}),
          'imagepath': 'assets/images/pont.webp'
        },
        {
          'key': 'palais_ideal',
          'name': {'fr': '🏯 Palais Idéal', 'en': '🏯 Ideal Palace', 'ar': '🏯 القصر المثالي'}[_currentLang]!,
          'desc': _getLocalizedDesc('palais_ideal', {'fr': 'Chef-d’œuvre d’architecture naïve et insolite.', 'en': 'Masterpiece of naïve and unusual architecture.', 'ar': 'تحفة العمارة الساذجة وغير التقليدية.'}),
          'imagepath': 'assets/images/facteur-cheval.jpg'
        },
        {
          'key': 'mont_saint_michel',
          'name': {'fr': '🏰 Mont Saint-Michel', 'en': '🏰 Mont Saint-Michel', 'ar': '🏰 مون سان ميشل'}[_currentLang]!,
          'desc': _getLocalizedDesc('mont_saint_michel', {'fr': 'Merveille de l’Occident entre mer et ciel.', 'en': 'Wonder of the West between sea and sky.', 'ar': 'عجيبة الغرب بين البحر والسماء.'}),
          'imagepath': 'assets/image/24.webp'
        },
        {
          'key': 'dragon_des_marees',
          'name': {'fr': '🐉 Le Dragon des Marées', 'en': '🐉 The Tide Dragon', 'ar': '🐉 تنين المد والجزر'}[_currentLang]!,
          'desc': _getLocalizedDesc('dragon_des_marees', {'fr': 'Squelette marin géant dévoilé par la marée à Saint-Brevin-les-Pins.', 'en': 'Giant sea skeleton revealed by the tide at Saint-Brevin-les-Pins.', 'ar': 'هيكل بحري عملاق يكشفه الجزر في سان بريفان لي بان.'}),
          'imagepath': 'assets/dragon/1.webp'
        },
      ],
    },
  ];

  List<Map<String, dynamic>> get _paysagesRaw => [
    {
      'categoryKey': 'catCanyons',
      'items': [
        {
          'key': 'sentier_des_ocres',
          'name': {'fr': '🏜️ Sentier des ocres', 'en': '🏜️ Ochre Trail', 'ar': '🏜️ مسار الأوكر'}[_currentLang]!,
          'desc': _getLocalizedDesc('sentier_des_ocres', {'fr': 'Paysage flamboyant aux accents de Colorado.', 'en': 'Flamboyant landscape with Colorado accents.', 'ar': 'مشهد مذهل بألوان كولورادو.'}),
          'imagepath': 'assets/images/20190528-165859-largejpg.jpg'
        },
        {
          'key': 'orgues_d_ille',
          'name': {'fr': '⛰️ Les orgues d’Ille', 'en': '⛰️ Orgues d’Ille', 'ar': '⛰️ أورغ إيل'}[_currentLang]!,
          'desc': _getLocalizedDesc('orgues_d_ille', {'fr': 'Chemins de fées et cheminées de fées.', 'en': 'Fairy paths and fairy chimneys.', 'ar': 'مسارات الجنيات ومداخن الجنيات.'}),
          'imagepath': 'assets/images/108ff4_bbb7dcb34a5d4da58a2da3b0ff554797~mv2.jpg'
        },
        {
          'key': 'rougier_de_camares',
          'name': {'fr': '🤠 Rougier de Camarès', 'en': '🤠 Rougier de Camarès', 'ar': '🤠 روجيه دي كاماريس'}[_currentLang]!,
          'desc': _getLocalizedDesc('rougier_de_camares', {'fr': 'Terre rouge et paysages lunaires.', 'en': 'Red earth and lunar landscapes.', 'ar': 'أرض حمراء ومناظر طبيعية تشبه القمر.'}),
          'imagepath': 'assets/images/45.jpg'
        },
        {
          'key': 'altschlossfelsen',
          'name': {'fr': '🧗 Altschlossfelsen', 'en': '🧗 Altschlossfelsen', 'ar': '🧗 ألتشلوسفيلسن'}[_currentLang]!,
          'desc': _getLocalizedDesc('altschlossfelsen', {'fr': 'Grès sculpté et falaises mystérieuses.', 'en': 'Sculpted sandstone and mysterious cliffs.', 'ar': 'الحجر الرملي المنحوت والمنحدرات الغامضة.'}),
          'imagepath': 'assets/images/_MG_8016_bearb_Andere_080e7196a8b9e1f41bbd39c0768d7f94.jpg'
        },
        {
          'key': 'dune_du_pilat',
          'name': {'fr': '🐪 La dune du Pilat', 'en': '🐪 Dune of Pilat', 'ar': '🐪 كثبان بيلا'}[_currentLang]!,
          'desc': _getLocalizedDesc('dune_du_pilat', {'fr': 'La plus haute dune de sable d’Europe.', 'en': 'The highest sand dune in Europe.', 'ar': 'أعلى كثبان رملية في أوروبا.'}),
          'imagepath': 'assets/images/sudouest-photo-1-32378160-1600.jpg'
        },
      ],
    },
    {
      'categoryKey': 'catPanoramas',
      'items': [
        {
          'key': 'puy_de_dome',
          'name': {'fr': '🌋 Puy de Dôme', 'en': '🌋 Puy de Dôme', 'ar': '🌋 بوي دي دوم'}[_currentLang]!,
          'desc': _getLocalizedDesc('puy_de_dome', {'fr': 'Géant endormi de la chaîne des Puys.', 'en': 'Sleeping giant of the Puys chain.', 'ar': 'العملاق النائم لسلسلة بويس.'}),
          'imagepath': 'assets/images/dome.webp'
        },
        {
          'key': 'etretat',
          'name': {'fr': '🌊 Étretat', 'en': '🌊 Étretat Cliffs', 'ar': '🌊 إتريتا'}[_currentLang]!,
          'desc': _getLocalizedDesc('etretat', {'fr': 'Falaises crayeuses spectaculaires de Normandie.', 'en': 'Spectacular chalk cliffs of Normandy.', 'ar': 'المنحدرات الطباشيرية المذهلة في نورماندي.'}),
          'imagepath': 'assets/imag/33.webp'
        },
        {
          'key': 'marais_d_aigues_mortes',
          'name': {'fr': '🧂 Marais d’Aigues-Mortes', 'en': '🧂 Aigues-Mortes Salt Marshes', 'ar': '🧂 ملاحات إيغ مورت'}[_currentLang]!,
          'desc': _getLocalizedDesc('marais_d_aigues_mortes', {'fr': 'Miroirs d’eau aux teintes roses.', 'en': 'Water mirrors with pink hues.', 'ar': 'مرايا مائية ذات ألوان وردية.'}),
          'imagepath': 'assets/images/5.jpg'
        },
        {
          'key': 'pic_du_canigou',
          'name': {'fr': '⛰️ Pic du Canigou', 'en': '⛰️ Pic du Canigou', 'ar': '⛰️ قمة كانيغو'}[_currentLang]!,
          'desc': _getLocalizedDesc('pic_du_canigou', {'fr': 'Sommet sacré des Pyrénées-Orientales veillant sur la Catalogne.', 'en': 'Sacred summit of the Eastern Pyrenees overlooking Catalonia.', 'ar': 'قمة مقدسة في جبال البيرينيه الشرقية تطل على كاتالونيا.'}),
          'imagepath': 'assets/images/pic_du_canigou/1.jpg'
        },
        {
          'key': 'cote_de_granit_rose',
          'name': {'fr': '🌸 Côte de Granit Rose', 'en': '🌸 Pink Granite Coast', 'ar': '🌸 ساحل الغرانيت الوردي'}[_currentLang]!,
          'desc': _getLocalizedDesc('cote_de_granit_rose', {'fr': 'Rochers roses sculptés par la mer en Bretagne.', 'en': 'Pink rocks sculpted by the sea in Brittany.', 'ar': 'صخور وردية نحتها البحر في بريتاني.'}),
          'imagepath': 'assets/images/cote_de_granit_rose/2.webp'
        },
        {
          'key': 'massif_de_l_esterel',
          'name': {'fr': '🔥 Massif de l’Estérel', 'en': '🔥 Estérel Massif', 'ar': '🔥 كتلة إستيريل'}[_currentLang]!,
          'desc': _getLocalizedDesc('massif_de_l_esterel', {'fr': 'Roches rouges volcaniques plongeant dans la Méditerranée.', 'en': 'Red volcanic rocks plunging into the Mediterranean.', 'ar': 'صخور بركانية حمراء تنحدر نحو البحر المتوسط.'}),
          'imagepath': 'assets/images/massif_de_l_esterel/1.webp'
        },
        {
          'key': 'montagne_sainte_victoire',
          'name': {'fr': '🎨 Montagne Sainte-Victoire', 'en': '🎨 Sainte-Victoire Mountain', 'ar': '🎨 جبل سانت فيكتوار'}[_currentLang]!,
          'desc': _getLocalizedDesc('montagne_sainte_victoire', {'fr': 'Crête calcaire immortalisée par Cézanne près d’Aix-en-Provence.', 'en': 'Limestone ridge immortalized by Cézanne near Aix-en-Provence.', 'ar': 'سلسلة جيرية خلدها سيزان قرب إيكس أون بروفانس.'}),
          'imagepath': 'assets/images/montagne_sainte_victoire/1.png'
        },
        {
          'key': 'aiguilles_de_bavella',
          'name': {'fr': '🗻 Aiguilles de Bavella', 'en': '🗻 Bavella Needles', 'ar': '🗻 إبر بافيلا'}[_currentLang]!,
          'desc': _getLocalizedDesc('aiguilles_de_bavella', {'fr': 'Crêtes rocheuses spectaculaires au cœur de la Corse.', 'en': 'Spectacular rocky ridges in the heart of Corsica.', 'ar': 'سلاسل صخرية مذهلة في قلب كورسيكا.'}),
          'imagepath': 'assets/images/aiguilles_de_bavella/1.webp'
        },
        {
          'key': 'terrils_jumeaux_haillicourt',
          'name': {'fr': '⛰️ Terrils Jumeaux – Haillicourt', 'en': '⛰️ Twin Slag Heaps – Haillicourt', 'ar': '⛰️ التلال التوأم – هاييكور'}[_currentLang]!,
          'desc': _getLocalizedDesc('terrils_jumeaux_haillicourt', {'fr': 'Anciens terrils miniers reconvertis, classés à l’UNESCO.', 'en': 'Former mining slag heaps, UNESCO-listed.', 'ar': 'تلال مناجم قديمة مدرجة في اليونسكو.'}),
          'imagepath': 'assets/images/terrils_jumeaux_haillicourt/2.webp'
        },
        {
          'key': 'roche_verre_bouteille_dos_dane',
          'name': {'fr': '🟢 Roche Verre Bouteille – Dos-d’Âne', 'en': '🟢 Bottle-Glass Rock – Dos-d’Âne', 'ar': '🟢 صخرة زجاج الزجاجة – دو دان'}[_currentLang]!,
          'desc': _getLocalizedDesc('roche_verre_bouteille_dos_dane', {'fr': 'Point de vue vertigineux sur le cirque de Mafate à La Réunion.', 'en': 'Vertiginous viewpoint over the Mafate cirque in Réunion.', 'ar': 'نقطة مشاهدة مذهلة على حوض مافات في لا ريونيون.'}),
          'imagepath': 'assets/image/roche_verre_bouteille_dos_dane/1.webp'
        },
        {
          'key': 'cirque_de_navacelles',
          'name': {'fr': '🏞️ Cirque de Navacelles', 'en': '🏞️ Cirque de Navacelles', 'ar': '🏞️ حلبة نافاسيل'}[_currentLang]!,
          'desc': _getLocalizedDesc('cirque_de_navacelles', {'fr': 'Immense méandre creusé par la Vis entre Hérault et Gard.', 'en': 'A huge meander carved by the Vis river between Hérault and Gard.', 'ar': 'منعطف هائل حفره نهر فيس بين إيرو وغار.'}),
          'imagepath': 'assets/images/cirque_de_navacelles/1.jpg'
        },
        {
          'key': 'dentelles_de_montmirail',
          'name': {'fr': '⛰️ Dentelles de Montmirail', 'en': '⛰️ Dentelles de Montmirail', 'ar': '⛰️ قمم دنتيل دو مونميراي'}[_currentLang]!,
          'desc': _getLocalizedDesc('dentelles_de_montmirail', {'fr': 'Crêtes calcaires finement découpées au milieu des vignes du Vaucluse.', 'en': 'Jagged limestone ridges among the vineyards of Vaucluse.', 'ar': 'قمم كلسية مسننة وسط كروم فوكلوز.'}),
          'imagepath': 'assets/images/dentelles_de_montmirail/1.webp'
        },
        {
          'key': 'mont_blanc',
          'name': {'fr': '🏔️ Mont Blanc', 'en': '🏔️ Mont Blanc', 'ar': '🏔️ مون بلان'}[_currentLang]!,
          'desc': _getLocalizedDesc('mont_blanc', {'fr': 'Le plus haut sommet des Alpes, à admirer depuis la vallée de Chamonix.', 'en': 'The highest peak in the Alps, best admired from the Chamonix valley.', 'ar': 'أعلى قمة في الألب، تُشاهد من وادي شاموني.'}),
          'imagepath': 'assets/images/mont_blanc/1.jpeg'
        },
      ],
    },
    {
      'categoryKey': 'catCalanques',
      'items': [
        {
          'key': 'calanque_de_sugiton',
          'name': {'fr': '🌊 Calanque de Sugiton', 'en': '🌊 Sugiton Cove', 'ar': '🌊 خليج سوغيتون'}[_currentLang]!,
          'desc': _getLocalizedDesc('calanque_de_sugiton', {'fr': 'Joyau préservé des calanques marseillaises.', 'en': 'Preserved jewel of the Marseille coves.', 'ar': 'جوهرة محمية من خلجان مارسيليا.'}),
          'imagepath': 'assets/images/sugiton.jpg'
        },
        {
          'key': 'calanques_de_cassis',
          'name': {'fr': '🚤 Calanques de Cassis', 'en': '🚤 Cassis Coves', 'ar': '🚤 خلجان كاسييس'}[_currentLang]!,
          'desc': _getLocalizedDesc('calanques_de_cassis', {'fr': 'Eaux turquoises et falaises calcaires blanches.', 'en': 'Turquoise waters and white limestone cliffs.', 'ar': 'المياه الفيروزية والمنحدرات الجيرية البيضاء.'}),
          'imagepath': 'assets/image/33.webp'
        },
        {
          'key': 'calanques_de_piana',
          'name': {'fr': '🌋 Calanques de Piana', 'en': '🌋 Piana Coves', 'ar': '🌋 خلجان بيانا'}[_currentLang]!,
          'desc': _getLocalizedDesc('calanques_de_piana', {'fr': 'Roches rouges sculptées par le vent en Corse.', 'en': 'Red rocks sculpted by the wind in Corsica.', 'ar': 'الصخور الحمراء المنحوتة بفعل الرياح في كورسيكا.'}),
          'imagepath': 'assets/image/41.webp'
        },
        {
          'key': 'ile_de_la_vierge',
          'name': {'fr': '🏝️ Île de la Vierge', 'en': '🏝️ Virgin Island', 'ar': '🏝️ جزيرة العذراء'}[_currentLang]!,
          'desc': _getLocalizedDesc('ile_de_la_vierge', {'fr': 'Eaux cristallines et beauté sauvage en Bretagne.', 'en': 'Crystalline waters and wild beauty in Brittany.', 'ar': 'مياه صافية وجمال بري في بريتاني.'}),
          'imagepath': 'assets/images/crique-ile-vierge-crozon.jpg'
        },
        {
          'key': 'anse_castalia_anse_bertrand',
          'name': {'fr': '🏝️ Anse Castalia – Anse-Bertrand', 'en': '🏝️ Castalia Cove – Anse-Bertrand', 'ar': '🏝️ خليج كاستاليا – آنس برتران'}[_currentLang]!,
          'desc': _getLocalizedDesc('anse_castalia_anse_bertrand', {'fr': 'Crique sauvage et préservée au nord de la Guadeloupe.', 'en': 'Wild, unspoiled cove in northern Guadeloupe.', 'ar': 'خليج بري ومحمي في شمال غوادلوب.'}),
          'imagepath': 'assets/images/anse_castalia_anse_bertrand/1.jpg'
        },
        {
          'key': 'anse_a_la_fontaine_capesterre',
          'name': {'fr': '🌊 Anse à la Fontaine – Capesterre-Belle-Eau', 'en': '🌊 Anse à la Fontaine – Capesterre-Belle-Eau', 'ar': '🌊 آنس أ لا فونتين – كابستير بيل أو'}[_currentLang]!,
          'desc': _getLocalizedDesc('anse_a_la_fontaine_capesterre', {'fr': 'Plage confidentielle bordée de cocotiers en Guadeloupe.', 'en': 'Secluded beach lined with coconut trees in Guadeloupe.', 'ar': 'شاطئ هادئ محاط بأشجار النخيل في غوادلوب.'}),
          'imagepath': 'assets/images/anse_a_la_fontaine_capesterre/1.webp'
        },
      ],
    },
  ];

  List<Map<String, dynamic>> get _sitesRaw => [
    {
      'categoryKey': 'catGorges',
      'items': [
        {
          'key': 'gorges_du_verdon',
          'name': {'fr': '🛶 Gorges du Verdon', 'en': '🛶 Verdon Gorges', 'ar': '🛶 مضيق فيردون'}[_currentLang]!,
          'desc': _getLocalizedDesc('gorges_du_verdon', {'fr': 'Le Grand Canyon européen aux eaux émeraude.', 'en': 'The European Grand Canyon with emerald waters.', 'ar': 'الأخدود الأوروبي الكبير بمياهه الزمردية.'}),
          'imagepath': 'assets/images/VERDON.jpg'
        },
        {
          'key': 'gorges_du_tarn',
          'name': {'fr': '🛶 Gorges du Tarn', 'en': '🛶 Tarn Gorges', 'ar': '🛶 مضيق تارن'}[_currentLang]!,
          'desc': _getLocalizedDesc('gorges_du_tarn', {'fr': 'Canyon spectaculaire creusé entre Causses et falaises.', 'en': 'Spectacular canyon carved between causses and cliffs.', 'ar': 'أخدود مذهل بين الهضاب والمنحدرات.'}),
          'imagepath': 'assets/images/gorges_du_tarn/5.webp'
        },
        {
          'key': 'gorges_du_fier',
          'name': {'fr': '🌉 Gorges du Fier', 'en': '🌉 Fier Gorges', 'ar': '🌉 مضيق فيير'}[_currentLang]!,
          'desc': _getLocalizedDesc('gorges_du_fier', {'fr': 'Canyon spectaculaire creusé par l’eau.', 'en': 'Spectacular canyon carved by water.', 'ar': 'أخدود رائع حفرته المياه.'}),
          'imagepath': 'assets/images/gorges-du-fier-annecy-15.jpg'
        },
        {
          'key': 'canyon_riviere_moustique_petit_bourg',
          'name': {'fr': '🌿 Canyon de la Rivière Moustique – Petit-Bourg', 'en': '🌿 Moustique River Canyon – Petit-Bourg', 'ar': '🌿 وادي نهر موستيك – بوتي بورغ'}[_currentLang]!,
          'desc': _getLocalizedDesc('canyon_riviere_moustique_petit_bourg', {'fr': 'Canyon tropical et bassins naturels en pleine forêt guadeloupéenne.', 'en': 'Tropical canyon and natural pools in the Guadeloupe forest.', 'ar': 'وادٍ استوائي وأحواض طبيعية في غابة غوادلوب.'}),
          'imagepath': 'assets/images/canyon_riviere_moustique_petit_bourg/5.webp'
        },
        {
          'key': 'cascades_des_tufs',
          'name': {'fr': '💧 Cascades des Tufs', 'en': '💧 Tufs Waterfalls', 'ar': '💧 شلالات توف'}[_currentLang]!,
          'desc': _getLocalizedDesc('cascades_des_tufs', {'fr': 'Chutes d’eau féeriques et moussues.', 'en': 'Fairy and mossy waterfalls.', 'ar': 'شلالات ساحرة ومغطاة بالطحالب.'}),
          'imagepath': 'assets/images/Cascade-des-Tuffes-Les-Planches-pres-Arbois.jpg'
        },
        {
          'key': 'sillans_la_cascade',
          'name': {'fr': '💧 Cascade de Sillans', 'en': '💧 Sillans Waterfall', 'ar': '💧 شلال سيان'}[_currentLang]!,
          'desc': _getLocalizedDesc('sillans_la_cascade', {'fr': 'Chute d’eau turquoise nichée dans un écrin provençal.', 'en': 'Turquoise waterfall set in a Provençal landscape.', 'ar': 'شلال فيروزي وسط طبيعة بروفنسالية.'}),
          'imagepath': 'assets/images/sillans_la_cascade/2.jpg'
        },
        {
          'key': 'cascades_du_herisson',
          'name': {'fr': '💦 Cascades du Hérisson', 'en': '💦 Hérisson Waterfalls', 'ar': '💦 شلالات هيريسون'}[_currentLang]!,
          'desc': _getLocalizedDesc('cascades_du_herisson', {'fr': 'Chapelet de cascades et vasques turquoise dans le Jura.', 'en': 'String of waterfalls and turquoise pools in the Jura.', 'ar': 'سلسلة شلالات وبرك فيروزية في جورا.'}),
          'imagepath': 'assets/images/cascades_du_herisson/1.jpg'
        },
        {
          'key': 'meandre_de_queuille',
          'name': {'fr': '🌿 Méandre de Queuille', 'en': '🌿 Queuille Meander', 'ar': '🌿 منعطف كويي'}[_currentLang]!,
          'desc': _getLocalizedDesc('meandre_de_queuille', {'fr': 'Boucle spectaculaire de la rivière en Auvergne.', 'en': 'Spectacular river loop in Auvergne.', 'ar': 'حلقة نهر مذهلة في أوفيرني.'}),
          'imagepath': 'assets/images/4e582873ad7ec56c2ad9a98a3cca8ed8.jpg'
        },
        {
          'key': 'lac_d_annecy',
          'name': {'fr': '💎 Lac d’Annecy', 'en': '💎 Lake Annecy', 'ar': '💎 بحيرة أنسي'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_d_annecy', {'fr': 'L’un des lacs les plus purs d’Europe, bordé de montagnes.', 'en': 'One of Europe’s purest lakes, surrounded by mountains.', 'ar': 'واحدة من أنقى بحيرات أوروبا محاطة بالجبال.'}),
          'imagepath': 'assets/images/lac_d_annecy/1.jpg'
        },
        {
          'key': 'region_des_4_lacs',
          'name': {'fr': '🏔️ Région des 4 Lacs', 'en': '🏔️ Region of the 4 Lakes', 'ar': '🏔️ منطقة البحيرات الأربع'}[_currentLang]!,
          'desc': _getLocalizedDesc('region_des_4_lacs', {'fr': 'Panorama jurassien sur quatre lacs depuis un belvédère unique.', 'en': 'Jura panorama over four lakes from a unique viewpoint.', 'ar': 'بانوراما جورا على أربع بحيرات من نقطة مشاهدة فريدة.'}),
          'imagepath': 'assets/images/region_des_4_lacs/1.jpg'
        },
        {
          'key': 'lac_de_capitello',
          'name': {'fr': '💙 Lacs de Capitello', 'en': '💙 Capitello Lakes', 'ar': '💙 بحيرات كابيتيلو'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_de_capitello', {'fr': 'Lacs glaciaires turquoise au cœur du massif corse.', 'en': 'Turquoise glacial lakes in the heart of Corsica.', 'ar': 'بحيرات جليدية فيروزية في قلب جبال كورسيكا.'}),
          'imagepath': 'assets/images/lac_de_capitello/1.jpg'
        },
        {
          'key': 'lac_d_allos',
          'name': {'fr': '🇳🇴 Lac d’Allos', 'en': '🇳🇴 Lake Allos', 'ar': '🇳🇴 بحيرة ألوس'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_d_allos', {'fr': 'Plus grand lac naturel de altitude d’Europe.', 'en': 'Largest high-altitude natural lake in Europe.', 'ar': 'أكبر بحيرة طبيعية عالية السطح في أوروبا.'}),
          'imagepath': 'assets/images/19.jpg'
        },
        {
          'key': 'lac_de_lorceyrette',
          'name': {'fr': '🇨🇦 Lac de l’Orceyrette', 'en': '🇨🇦 Lake Lorceyrette', 'ar': '🇨🇦 بحيرة لورسيريت'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_de_lorceyrette', {'fr': 'Écrin d’eau paisible et verdoyant.', 'en': 'Peaceful and green water setting.', 'ar': 'محيط مائي هادئ وخراج.'}),
          'imagepath': 'assets/images/780_lac-de-lorceyrette-mducroux.jpg'
        },
        {
          'key': 'plateau_des_1000_etangs',
          'name': {'fr': '🇫🇮 Plateau des 1000 Étangs', 'en': '🇫🇮 Plateau of 1000 Ponds', 'ar': '🇫🇮 هضبة ألف بركة'}[_currentLang]!,
          'desc': _getLocalizedDesc('plateau_des_1000_etangs', {'fr': 'Petite Finlande française aux reflets miroirs.', 'en': 'Little French Finland with mirror reflections.', 'ar': 'فنلندا الفرنسية الصغيرة بانعكاسات المرايا.'}),
          'imagepath': 'assets/image/4.jpg'
        },
        {
          'key': 'gorges_de_nouailles',
          'name': {'fr': '🛶 Gorges de Nouailles', 'en': '🛶 Nouailles Gorges', 'ar': '🛶 مضيق نواي'}[_currentLang]!,
          'desc': _getLocalizedDesc('gorges_de_nouailles', {'fr': 'Gorges boisées près de la source de la Loue, dans le Doubs.', 'en': 'Wooded gorges near the source of the Loue river, in the Doubs.', 'ar': 'مضيق مشجر قرب منبع نهر لو في إقليم دو.'}),
          'imagepath': 'assets/images/gorges_de_nouailles/1.jpg'
        },
        {
          'key': 'lac_bleu',
          'name': {'fr': '💧 Lac Bleu', 'en': '💧 Blue Lake (Lac Bleu)', 'ar': '💧 البحيرة الزرقاء'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_bleu', {'fr': 'Grand lac de montagne aux eaux profondes dans les Hautes-Pyrénées.', 'en': 'Deep mountain lake in the Hautes-Pyrénées.', 'ar': 'بحيرة جبلية عميقة في جبال البرانس العليا.'}),
          'imagepath': 'assets/images/lac_bleu/1.webp'
        },
        {
          'key': 'lac_d_oo',
          'name': {'fr': '🏞️ Lac d’Oô', 'en': '🏞️ Lake Oô', 'ar': '🏞️ بحيرة أوو'}[_currentLang]!,
          'desc': _getLocalizedDesc('lac_d_oo', {'fr': 'Lac pyrénéen alimenté par une grande cascade, près de Luchon.', 'en': 'Pyrenean lake fed by a tall waterfall, near Luchon.', 'ar': 'بحيرة في البرانس يغذيها شلال كبير قرب لوشون.'}),
          'imagepath': 'assets/images/lac_d_oo/3.jpg'
        },
        {
          'key': 'marais_poitevin',
          'name': {'fr': '🚣 Marais poitevin', 'en': '🚣 Poitevin Marsh', 'ar': '🚣 مستنقع بواتو'}[_currentLang]!,
          'desc': _getLocalizedDesc('marais_poitevin', {'fr': 'La « Venise Verte » et ses canaux à parcourir en barque.', 'en': 'The “Green Venice” and its canals to explore by boat.', 'ar': '«البندقية الخضراء» وقنواتها التي تُستكشف بالقارب.'}),
          'imagepath': 'assets/images/marais_poitevin/1.jpg'
        },
      ],
    },
    {
      'categoryKey': 'catParks',
      'items': [
        {
          'key': 'foret_fontainebleau',
          'name': {'fr': '🌲 Foret Fontainebleau', 'en': '🌲 Fontainebleau Forest', 'ar': '🌲 غابة فونتينبلو'}[_currentLang]!,
          'desc': _getLocalizedDesc('foret_fontainebleau', {'fr': 'Hêtre majestueux et chaos rocheux légendaires.', 'en': 'Majestic beech and legendary rocky chaos.', 'ar': 'شجر الزان المهيب والفوضى الصخرية الأسطورية.'}),
          'imagepath': 'assets/images/foret-de-fontainebleau.jpg'
        },
        {
          'key': 'foret_de_broceliande',
          'name': {'fr': '🧙‍♂️ Forêt de Brocéliande', 'en': '🧙‍♂️ Brocéliande Forest', 'ar': '🧙‍♂️ غابة بروسيلياند'}[_currentLang]!,
          'desc': _getLocalizedDesc('foret_de_broceliande', {'fr': 'Forêt légendaire des contes arthuriens.', 'en': 'Legendary forest of Arthurian tales.', 'ar': 'غابة الأساطير لقصص الملك آرثر.'}),
          'imagepath': 'assets/image/51.jpg'
        },
        {
          'key': 'chemin_des_cimes',
          'name': {'fr': '🌳 Chemin des Cimes', 'en': '🌳 Treetop Walk', 'ar': '🌳 مسار القمم'}[_currentLang]!,
          'desc': _getLocalizedDesc('chemin_des_cimes', {'fr': 'Promenade suspendue au-dessus de la canopée.', 'en': 'Suspended walk above the canopy.', 'ar': 'نزهة معلقة فوق المظلة.'}),
          'imagepath': 'assets/images/88.jpg'
        },
        {
          'key': 'parc_monceau',
          'name': {'fr': '⛲ Parc Monceau', 'en': '⛲ Monceau Park', 'ar': '⛲ حديقة مونصو'}[_currentLang]!,
          'desc': _getLocalizedDesc('parc_monceau', {'fr': 'Havre de paix élégant au cœur de la ville.', 'en': 'Elegant haven of peace in the heart of the city.', 'ar': 'ملاذ هادئ وأنيق في قلب المدينة.'}),
          'imagepath': 'assets/images/597240-visuel-paris-parc-monceau.jpg'
        },
        {
          'key': 'buttes_chaumont',
          'name': {'fr': 'Parc Buttes-Chaumont', 'en': 'Buttes-Chaumont Park', 'ar': 'حديقة بوت شومون'}[_currentLang]!,
          'desc': _getLocalizedDesc('buttes_chaumont', {'fr': 'Parc vallonné aux vues panoramiques.', 'en': 'Hilly park with panoramic views.', 'ar': 'حديقة تلال ذات مناظر بانورامية.'}),
          'imagepath': 'assets/images/parc-des-Buttes-Chaumont-de-Paris.jpg'
        },
        {
          'key': 'foret_des_volcans_montagne_pelee',
          'name': {'fr': '🌋 Forêt des Volcans – Montagne Pelée', 'en': '🌋 Forest of Volcanoes – Mount Pelée', 'ar': '🌋 غابة البراكين – جبل بيليه'}[_currentLang]!,
          'desc': _getLocalizedDesc('foret_des_volcans_montagne_pelee', {'fr': 'Forêt tropicale luxuriante sur les flancs du volcan martiniquais.', 'en': 'Lush tropical forest on the slopes of Martinique’s volcano.', 'ar': 'غابة استوائية كثيفة على سفوح بركان مارتينيك.'}),
          'imagepath': 'assets/images/foret_des_volcans_montagne_pelee/1.webp'
        },
        {
          'key': 'foret_des_makes',
          'name': {'fr': '🌳 Forêt des Makes', 'en': '🌳 Makes Forest', 'ar': '🌳 غابة ماك'}[_currentLang]!,
          'desc': _getLocalizedDesc('foret_des_makes', {'fr': 'Forêt de hauteur avec vue plongeante sur le Piton de la Fournaise.', 'en': 'Highland forest overlooking the Piton de la Fournaise.', 'ar': 'غابة مرتفعة تطل على بيتون دو لا فورنيز.'}),
          'imagepath': 'assets/images/foret_des_makes/2.webp'
        },
        {
          'key': 'parc_grandes_fougeres_farino',
          'name': {'fr': '🌿 Parc des Grandes Fougères – Farino', 'en': '🌿 Grandes Fougères Park – Farino', 'ar': '🌿 حديقة غراند فوجير – فارينو'}[_currentLang]!,
          'desc': _getLocalizedDesc('parc_grandes_fougeres_farino', {'fr': 'Forêt humide calédonienne riche en espèces endémiques.', 'en': 'New Caledonian rainforest rich in endemic species.', 'ar': 'غابة مطيرة في كاليدونيا الجديدة غنية بالأنواع المحلية.'}),
          'imagepath': 'assets/images/parc_grandes_fougeres_farino/1.webp'
        },
      ],
    },
    {
      'categoryKey': 'catCuriosites',
      'items': [
        {
          'key': 'camargue',
          'name': {'fr': '🦩 Camargue', 'en': '🦩 Camargue', 'ar': '🦩 كامارغ'}[_currentLang]!,
          'desc': _getLocalizedDesc('camargue', {'fr': 'Delta sauvage aux flamants roses et chevaux blancs.', 'en': 'Wild delta with pink flamingos and white horses.', 'ar': 'دلتا برية بطيور الفلامنغو الوردية والخيول البيضاء.'}),
          'imagepath': 'assets/images/camargue/5.jpg'
        },
        {
          'key': 'reserve_de_scandola',
          'name': {'fr': '🪨 Réserve de Scandola', 'en': '🪨 Scandola Reserve', 'ar': '🪨 محمية سكاندولا'}[_currentLang]!,
          'desc': _getLocalizedDesc('reserve_de_scandola', {'fr': 'Falaises volcaniques classées UNESCO sur la côte corse.', 'en': 'UNESCO-listed volcanic cliffs on the Corsican coast.', 'ar': 'منحدرات بركانية مدرجة في اليونسكو على ساحل كورسيكا.'}),
          'imagepath': 'assets/images/reserve_de_scandola/1.jpg'
        },
        {
          'key': 'pont_d_arc',
          'name': {'fr': '🌉 Pont d’Arc', 'en': '🌉 Pont d’Arc', 'ar': '🌉 بون دارك'}[_currentLang]!,
          'desc': _getLocalizedDesc('pont_d_arc', {'fr': 'Arche naturelle emblématique des gorges de l’Ardèche.', 'en': 'Iconic natural arch in the Ardèche gorges.', 'ar': 'قوس طبيعي شهير في أخاديد أردش.'}),
          'imagepath': 'assets/images/pont_d_arc/1.webp'
        },
        {
          'key': 'gouffre_de_padirac',
          'name': {'fr': '🕳️ Le Gouffre de Padirac', 'en': '🕳️ Padirac Cave', 'ar': '🕳️ كهف باديراك'}[_currentLang]!,
          'desc': _getLocalizedDesc('gouffre_de_padirac', {'fr': 'Immense cavité souterraine et rivière mystérieuse.', 'en': 'Huge underground cavity and mysterious river.', 'ar': 'تجويف أرضي ضخم ونهر غامض.'}),
          'imagepath': 'assets/image/58.jpg'
        },
        {
          'key': 'puits_tournants_frechencourt',
          'name': {'fr': '🌀 Puits Tournants – Fréchencourt', 'en': '🌀 Spinning Wells – Fréchencourt', 'ar': '🌀 الآبار الدوارة – فريشنكور'}[_currentLang]!,
          'desc': _getLocalizedDesc('puits_tournants_frechencourt', {'fr': 'Curiosité géologique rare où l’eau semble tourner sur elle-même.', 'en': 'Rare geological curiosity where the water seems to spin.', 'ar': 'ظاهرة جيولوجية نادرة تبدو فيها المياه وكأنها تدور.'}),
          'imagepath': 'assets/images/puits_tournants_frechencourt/1.jpg'
        },
        {
          'key': 'hottee_du_diable_coincy',
          'name': {'fr': '🪨 La Hottée du Diable – Coincy', 'en': '🪨 The Devil’s Load – Coincy', 'ar': '🪨 حمولة الشيطان – كوانسي'}[_currentLang]!,
          'desc': _getLocalizedDesc('hottee_du_diable_coincy', {'fr': 'Chaos de blocs de grès légendaire perdu en forêt.', 'en': 'Legendary chaos of sandstone blocks lost in the forest.', 'ar': 'فوضى صخرية أسطورية وسط الغابة.'}),
          'imagepath': 'assets/images/hottee_du_diable_coincy/4.jpg'
        },
        {
          'key': 'trou_de_bone_mare',
          'name': {'fr': '🕳️ Trou de Bone – Maré', 'en': '🕳️ Trou de Bone – Maré', 'ar': '🕳️ ترو دو بون – ماري'}[_currentLang]!,
          'desc': _getLocalizedDesc('trou_de_bone_mare', {'fr': 'Piscine naturelle creusée dans le corail de l’île de Maré.', 'en': 'Natural pool carved into the coral of Maré Island.', 'ar': 'بركة طبيعية محفورة في شعاب جزيرة ماري.'}),
          'imagepath': 'assets/images/trou_de_bone_mare/2.jpg'
        },
      ],
    },
  ];

  /// Toutes les catégories, famille par famille.
  static const Map<String, String> _categoryFix = {
    'mont_blanc': 'catMontagnes', 'pic_du_canigou': 'catMontagnes',
    'montagne_sainte_victoire': 'catMontagnes', 'aiguilles_de_bavella': 'catMontagnes',
    'terrils_jumeaux_haillicourt': 'catMontagnes', 'roche_verre_bouteille_dos_dane': 'catMontagnes',
    'cirque_de_navacelles': 'catMontagnes', 'dentelles_de_montmirail': 'catMontagnes',
    'cote_de_granit_rose': 'catCalanques', 'massif_de_l_esterel': 'catCalanques',
    'ile_de_la_vierge': 'catGorges',
  };

  List<Map<String, dynamic>> _regroup(List<String> cats) {
    final all = [..._paysagesRaw, ..._sitesRaw];
    return [
      for (final cat in cats)
        {
          'categoryKey': cat,
          'items': <Map<String, String>>[
            for (final c in all)
              for (final it in c['items'] as List<Map<String, String>>)
                if ((_categoryFix[it['key']] ?? c['categoryKey']) == cat) it,
          ],
        },
    ];
  }

  List<Map<String, dynamic>> get _paysagesCategories =>
      _regroup(['catCanyons', 'catMontagnes', 'catPanoramas', 'catCalanques']);

  List<Map<String, dynamic>> get _sitesCategories =>
      _regroup(['catGorges', 'catParks', 'catCuriosites']);

  List<Map<String, dynamic>> get _allCategories => [
    ..._chateauxCategories,
    ..._monumentsCategories,
    ..._paysagesCategories,
    ..._sitesCategories,
  ];

  /// Catégories d'un onglet (l'accueil les affiche toutes, séparées par famille).
  List<Map<String, dynamic>> _categoriesOf(int tab) {
    switch (tab) {
      case 0:
        return _chateauxCategories;
      case 2:
        return _paysagesCategories;
      case 3:
        return _monumentsCategories;
      case 4:
        return _sitesCategories;
      default:
        return _allCategories;
    }
  }

  /// Ordre des familles sur l'accueil (numéros d'onglet).
  static const List<int> _families = [0, 3, 2, 4];

  static const Map<int, IconData> _familyIcons = {
    0: Icons.fort_rounded,
    2: Icons.terrain_rounded,
    3: Icons.account_balance_rounded,
    4: Icons.forest_rounded,
  };

  static const Map<int, Color> _familyColors = {
    0: Color(0xFFFFC857),
    2: Color(0xFFFF8A4C),
    3: Color(0xFFB794F6),
    4: Color(0xFF4ADE80),
  };

  static const Map<int, String> _familyTitles = {
    0: 'chateaux',
    2: 'paysages',
    3: 'monuments',
    4: 'sites',
  };

  static const Map<String, List<String>> _regionNames = {
    'ara': ['Auvergne-Rhône-Alpes', 'Auvergne-Rhône-Alpes', 'أوفيرني رون ألب'],
    'bfc': ['Bourgogne-Franche-Comté', 'Burgundy-Franche-Comté', 'بورغوني فرانش كونتيه'],
    'bre': ['Bretagne', 'Brittany', 'بريتاني'],
    'cvl': ['Centre-Val de Loire', 'Centre-Loire Valley', 'وادي اللوار'],
    'cor': ['Corse', 'Corsica', 'كورسيكا'],
    'ges': ['Grand Est', 'Grand Est', 'الشرق الكبير'],
    'hdf': ['Hauts-de-France', 'Hauts-de-France', 'أعالي فرنسا'],
    'idf': ['Île-de-France', 'Île-de-France', 'إيل دو فرانس'],
    'nor': ['Normandie', 'Normandy', 'نورماندي'],
    'pdl': ['Pays de la Loire', 'Pays de la Loire', 'بايي دو لا لوار'],
    'naq': ['Nouvelle-Aquitaine', 'Nouvelle-Aquitaine', 'أكيتين الجديدة'],
    'occ': ['Occitanie', 'Occitanie', 'أوكسيتاني'],
    'pac': ['Provence-Alpes-Côte d’Azur', 'Provence-Alpes-Côte d’Azur', 'بروفنس ألب كوت دازور'],
    'gua': ['Guadeloupe', 'Guadeloupe', 'غوادلوب'],
    'mtq': ['Martinique', 'Martinique', 'مارتينيك'],
    'reu': ['La Réunion', 'Réunion', 'لا ريونيون'],
    'ncl': ['Nouvelle-Calédonie', 'New Caledonia', 'كاليدونيا الجديدة'],
  };

  static const Map<String, String> _placeRegions = {
    'gorges_de_nouailles': 'bfc',
    'lac_bleu': 'occ',
    'lac_d_oo': 'occ',
    'marais_poitevin': 'naq',
    'cirque_de_navacelles': 'occ',
    'dentelles_de_montmirail': 'pac',
    'mont_blanc': 'ara',
    'chateau_de_menthon_saint_bernard': 'ara',
    'chateau_de_duingt': 'ara',
    'palais_ideal': 'ara',
    'puy_de_dome': 'ara',
    'gorges_du_fier': 'ara',
    'meandre_de_queuille': 'ara',
    'lac_d_annecy': 'ara',
    'pont_d_arc': 'ara',
    'cascades_des_tufs': 'bfc',
    'cascades_du_herisson': 'bfc',
    'region_des_4_lacs': 'bfc',
    'plateau_des_1000_etangs': 'bfc',
    'cote_de_granit_rose': 'bre',
    'ile_de_la_vierge': 'bre',
    'foret_de_broceliande': 'bre',
    'chateau_de_chambord': 'cvl',
    'chateau_de_marcilly': 'cvl',
    'aiguilles_de_bavella': 'cor',
    'calanques_de_piana': 'cor',
    'lac_de_capitello': 'cor',
    'reserve_de_scandola': 'cor',
    'chateau_du_haut_koenigsbourg': 'ges',
    'altschlossfelsen': 'ges',
    'chemin_des_cimes': 'ges',
    'chateau_de_chantilly': 'hdf',
    'chateau_de_pierrefonds': 'hdf',
    'terrils_jumeaux_haillicourt': 'hdf',
    'puits_tournants_frechencourt': 'hdf',
    'hottee_du_diable_coincy': 'hdf',
    'chateau_de_verseilles': 'idf',
    'chateau_de_vincennes': 'idf',
    'foret_fontainebleau': 'idf',
    'parc_monceau': 'idf',
    'buttes_chaumont': 'idf',
    'mont_saint_michel': 'nor',
    'etretat': 'nor',
    'eglise_saint_joseph_du_havre': 'nor',
    'dragon_des_marees': 'pdl',
    'dune_du_pilat': 'naq',
    'chateau_de_foix': 'occ',
    'pont_du_gard': 'occ',
    'orgues_d_ille': 'occ',
    'rougier_de_camares': 'occ',
    'marais_d_aigues_mortes': 'occ',
    'pic_du_canigou': 'occ',
    'gorges_du_tarn': 'occ',
    'gouffre_de_padirac': 'occ',
    'sentier_des_ocres': 'pac',
    'calanque_de_sugiton': 'pac',
    'calanques_de_cassis': 'pac',
    'massif_de_l_esterel': 'pac',
    'montagne_sainte_victoire': 'pac',
    'gorges_du_verdon': 'pac',
    'sillans_la_cascade': 'pac',
    'lac_d_allos': 'pac',
    'lac_de_lorceyrette': 'pac',
    'camargue': 'pac',
    'anse_castalia_anse_bertrand': 'gua',
    'anse_a_la_fontaine_capesterre': 'gua',
    'canyon_riviere_moustique_petit_bourg': 'gua',
    'foret_des_volcans_montagne_pelee': 'mtq',
    'roche_verre_bouteille_dos_dane': 'reu',
    'foret_des_makes': 'reu',
    'parc_grandes_fougeres_farino': 'ncl',
    'trou_de_bone_mare': 'ncl',
  };

  String _regionLabel(String code) =>
      _regionNames[code]?[_currentLang == 'en' ? 1 : (_currentLang == 'ar' ? 2 : 0)] ?? '';

  static const List<String> _regionOrder = [
    'nor', 'hdf', 'idf', 'ges', 'bre', 'pdl', 'cvl', 'bfc', 'naq', 'ara', 'occ', 'pac', 'cor', 'gua', 'mtq', 'reu', 'ncl',
  ];

  String _getLocalizedDesc(String key, Map<String, String> baseDescMap) {
    return baseDescMap[_currentLang] ?? baseDescMap['fr']!;
  }

  List<String> get _allItemKeys => [
    for (final c in _allCategories)
      for (final item in (c['items'] as List)) item['key'] as String,
  ];

  // ==========================================================================
  //  CYCLE DE VIE
  // ==========================================================================
  @override
  void initState() {
    super.initState();
    _currentLang = widget.languageCode;
    _userName = widget.userName;
    _selectedAvatar = widget.selectedAvatar;
    _themeColor = widget.themeColor;
    unawaited(_configureVoice());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!kIsWeb) unawaited(_speakVoice(_homeVoiceText()));
    });
    _loadFavorites();
    _entryAnimController.forward();
    _startHeroTimer();
    _monthlyRecommendationTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      final DateTime now = DateTime.now();
      final int month = now.year * 12 + now.month;
      if (month != _lastRecommendationMonth && mounted) {
        setState(() => _lastRecommendationMonth = month);
      }
    });
    _lab.addListener(_onLabChanged);
    _lab.load();
    _searchFocus.addListener(_onLabChanged);
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    _monthlyRecommendationTimer?.cancel();
    _heroController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocus.dispose();
    _lab.removeListener(_onLabChanged);
    _lab.dispose();
    unawaited(_voice.stop());
    _entryAnimController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(AccueilScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.languageCode != oldWidget.languageCode) {
      _currentLang = widget.languageCode;
    }
    if (widget.userName != oldWidget.userName) {
      _userName = widget.userName;
    }
    if (widget.selectedAvatar != oldWidget.selectedAvatar) {
      _selectedAvatar = widget.selectedAvatar;
    }
    if (widget.themeColor != oldWidget.themeColor) {
      _themeColor = widget.themeColor;
    }
  }

  // ==========================================================================
  //  DONNÉES UTILISATEUR / FAVORIS
  // ==========================================================================

  String get _voiceLocale =>
      _currentLang == 'en' ? 'en-US' : (_currentLang == 'ar' ? 'ar-SA' : 'fr-FR');

  Future<void> _configureVoice() async {
    try {
      await _voice.awaitSpeakCompletion(false);
      await _voice.setSpeechRate(kIsWeb ? 1.15 : 0.75);
      await _voice.setPitch(1.0);
      await _voice.setVolume(1.0);
      await _voice.setLanguage(_voiceLocale);
      final prefs = await SharedPreferences.getInstance();
      _selectedVoiceGender = prefs.getString('france_voice_gender') ?? 'female';
      _voiceRate = prefs.getDouble('france_voice_rate') ?? 1.0;
      _voiceVolume = prefs.getDouble('france_voice_volume') ?? 1.0;
      final savedName = prefs.getString('france_voice_name');
      if (savedName != null && savedName.isNotEmpty) {
        final voices = await _voice.getVoices;
        for (final item in (voices as List? ?? const [])) {
          if (item is Map) {
            final voice = item.map((key, value) =>
                MapEntry(key.toString(), value?.toString() ?? ''));
            final locale = (voice['locale'] ?? voice['language'] ?? '').toLowerCase();
            if ((voice['name'] ?? '') == savedName &&
                (locale.startsWith(_currentLang) ||
                 locale.startsWith(_voiceLocale.toLowerCase()))) {
              _selectedVoice = voice;
              await _voice.setVoice(voice);
              break;
            }
          }
        }
      }
    } catch (_) {}
  }

  String _voiceName(Map<String, String> voice) =>
      voice['name'] ?? voice['identifier'] ?? 'Voix disponible';

  String _voiceGender(Map<String, String> voice) {
    final raw = (voice['gender'] ?? voice['Gender'] ?? '').toLowerCase();
    if (raw.contains('female') || raw == 'f' || raw.contains('woman')) {
      return _tr('Femme', 'Female', 'أنثى');
    }
    if (raw.contains('male') || raw == 'm' || raw.contains('man')) {
      return _tr('Homme', 'Male', 'ذكر');
    }

    // Certains moteurs (notamment navigateur / Android) ne renvoient
    // aucun champ gender. On utilise alors les marqueurs connus des noms
    // de voix Google, Apple et Microsoft, sans deviner pour les autres.
    final name = _voiceName(voice).toLowerCase();
    if (RegExp(r'(female|woman|\bf\d+\b|#f[_-]|[_-]f[_-])').hasMatch(name)) {
      return _tr('Femme', 'Female', 'أنثى');
    }
    // Éviter de détecter "male" à l'intérieur de "female".
    if (RegExp(r'((^|[^a-z])male([^a-z]|$)|(^|[^a-z])man([^a-z]|$)|\bm\d+\b|#m[_-]|[_-]m[_-])').hasMatch(name)) {
      return _tr('Homme', 'Male', 'ذكر');
    }

    const femaleNames = {
      'amelie', 'amélie', 'audrey', 'marie', 'julie', 'lea', 'léa',
      'samantha', 'karen', 'moira', 'tessa', 'victoria', 'zira',
      'jenny', 'aria', 'sonia', 'libby', 'natasha', 'joanna',
      'ava', 'allison', 'sara', 'sarah', 'lisa', 'helena',
      'hoda', 'laila', 'salma', 'mariam', 'fatima',
    };
    const maleNames = {
      'thomas', 'daniel', 'paul', 'henri', 'nicolas', 'antoine',
      'david', 'alex', 'oliver', 'george', 'rishi', 'guy',
      'ryan', 'davis', 'mark', 'james', 'fred', 'arthur',
      'ahmed', 'hamza', 'omar', 'karim', 'tariq', 'hassan',
    };
    final normalized = name
        .replaceAll(RegExp(r'[^a-zà-ÿ0-9 ]'), ' ')
        .split(RegExp(r'\\s+'))
        .where((part) => part.isNotEmpty)
        .toSet();
    if (normalized.any(femaleNames.contains)) {
      return _tr('Femme', 'Female', 'أنثى');
    }
    if (normalized.any(maleNames.contains)) {
      return _tr('Homme', 'Male', 'ذكر');
    }
    return _tr('Genre non indiqué', 'Gender not specified', 'الجنس غير محدد');
  }

  Future<void> _showVoicePicker() async {
    try {
      final rawVoices = await _voice.getVoices;
      final all = <Map<String, String>>[];
      for (final item in (rawVoices as List? ?? const [])) {
        if (item is Map) {
          all.add(item.map((key, value) =>
              MapEntry(key.toString(), value?.toString() ?? '')));
        }
      }
      final lang = _currentLang.toLowerCase();
      final matching = all.where((voice) {
        final locale = (voice['locale'] ?? voice['language'] ?? '').toLowerCase();
        return locale.startsWith(lang) ||
            locale.startsWith(_voiceLocale.toLowerCase());
      }).toList()
        ..sort((a, b) => _voiceName(a).compareTo(_voiceName(b)));
      if (!mounted) return;
      setState(() => _availableVoices = matching);
      if (matching.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(_tr(
            'Aucune voix disponible pour cette langue sur cet appareil.',
            'No voice is available for this language on this device.',
            'لا يوجد صوت متاح لهذه اللغة على هذا الجهاز.',
          )),
        ));
        return;
      }
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, refreshDialog) => AlertDialog(
            backgroundColor: ModernTheme.surface,
            title: Text(_tr('Choisir une voix', 'Choose a voice', 'اختر صوتًا'),
                style: const TextStyle(color: Colors.white)),
            content: SizedBox(
              width: 440,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _tr('Type de voix', 'Voice type', 'نوع الصوت'),
                    style: const TextStyle(
                      color: ModernTheme.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: [
                      ChoiceChip(
                        label: Text(_tr('Femme', 'Female', 'أنثى')),
                        selected: _selectedVoiceGender == 'female',
                        onSelected: (_) async {
                          refreshDialog(() => _selectedVoiceGender = 'female');
                          await _voice.setPitch(1.18);
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString('france_voice_gender', 'female');
                        },
                      ),
                      ChoiceChip(
                        label: Text(_tr('Homme', 'Male', 'ذكر')),
                        selected: _selectedVoiceGender == 'male',
                        onSelected: (_) async {
                          refreshDialog(() => _selectedVoiceGender = 'male');
                          await _voice.setPitch(0.82);
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString('france_voice_gender', 'male');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(_tr('Vitesse de lecture', 'Speaking speed', 'سرعة القراءة'),
                        style: const TextStyle(color: ModernTheme.textMuted, fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: [
                      Text(_tr('Lente', 'Slow', 'بطيء'), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11)),
                      Expanded(
                        child: Slider(
                          min: 0.7,
                          max: 1.3,
                          divisions: 12,
                          value: _voiceRate.clamp(0.7, 1.3),
                          onChanged: (value) => refreshDialog(() => _voiceRate = value),
                          onChangeEnd: (value) async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setDouble('france_voice_rate', value);
                          },
                        ),
                      ),
                      Text(_tr('Rapide', 'Fast', 'سريع'), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11)),
                    ],
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(_tr('Volume', 'Volume', 'مستوى الصوت'),
                        style: const TextStyle(color: ModernTheme.textMuted, fontWeight: FontWeight.w600)),
                  ),
                  Slider(
                    min: 0.2,
                    max: 1.0,
                    divisions: 8,
                    value: _voiceVolume.clamp(0.2, 1.0),
                    onChanged: (value) => refreshDialog(() => _voiceVolume = value),
                    onChangeEnd: (value) async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setDouble('france_voice_volume', value);
                    },
                  ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _previewVoice,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(_tr('Tester la voix', 'Test voice', 'اختبار الصوت')),
                      ),
                      OutlinedButton.icon(
                        onPressed: _stopVoice,
                        icon: const Icon(Icons.stop_rounded),
                        label: Text(_tr('Arrêter', 'Stop', 'إيقاف')),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      _tr('Choisissez le nom de la voix', 'Choose a voice name', 'اختر اسم الصوت'),
                      style: const TextStyle(
                        color: ModernTheme.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: matching.length,
                      separatorBuilder: (_, __) =>
                          const Divider(color: ModernTheme.borderLight),
                      itemBuilder: (context, index) {
                        final voice = matching[index];
                        final selected = _selectedVoice?['name'] == voice['name'];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            _selectedVoiceGender == 'female'
                                ? Icons.female_rounded
                                : Icons.male_rounded,
                            color: _themeColor,
                          ),
                          title: Text(_voiceName(voice),
                              style: const TextStyle(color: Colors.white)),
                          subtitle: Text(
                            '${_voiceGender(voice)} · ${voice['locale'] ?? _voiceLocale}',
                            style: const TextStyle(color: ModernTheme.textMuted),
                          ),
                          trailing: selected
                              ? Icon(Icons.check_circle, color: _themeColor)
                              : null,
                          onTap: () async {
                            setState(() => _selectedVoice = voice);
                            await _voice.stop();
                            await _voice.setLanguage(_voiceLocale);
                            await _voice.setVoice(voice);
                            await _voice.setPitch(
                                _selectedVoiceGender == 'female' ? 1.18 : 0.82);
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setString('france_voice_name', _voiceName(voice));
                            await prefs.setString('france_voice_gender', _selectedVoiceGender);
                            if (dialogContext.mounted) Navigator.pop(dialogContext);
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      _tr(
                        'Le réglage Femme/Homme ajuste aussi la tonalité si le moteur ne fournit pas de voix genrée.',
                        'The Female/Male setting also adjusts pitch when the speech engine does not provide gendered voices.',
                        'يضبط خيار الأنثى/الذكر طبقة الصوت أيضًا إذا لم يوفر محرك النطق أصواتًا محددة الجنس.',
                      ),
                      style: const TextStyle(
                        color: ModernTheme.textMuted,
                        fontSize: 11,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(_tr('Fermer', 'Close', 'إغلاق')),
              ),
            ],
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(_tr(
          'Impossible de charger les voix disponibles.',
          'Could not load available voices.',
          'تعذر تحميل الأصوات المتاحة.',
        )),
      ));
    }
  }

  String _homeVoiceText() => _tr(
    'Bienvenue dans France Secrète. Partez à la découverte des trésors de la France et de ses territoires d’outre-mer. Explorez les châteaux, les monuments, les paysages, les montagnes, les lacs, les cascades, les forêts et les curiosités naturelles. Utilisez la recherche pour trouver un endroit, puis ouvrez sa fiche pour découvrir son histoire et ses particularités. Les cartes de France et d’outre-mer vous aident à repérer les destinations. Avec l’Atelier Voyage, préparez vos itinéraires, créez votre carnet de voyage, organisez votre valise et profitez des quiz et des autres activités. Ajoutez vos découvertes à vos favoris et personnalisez votre profil et vos paramètres. France Secrète vous accompagne pour explorer à votre rythme. Bonne découverte !',
    'Welcome to France Secrète. Set out to discover the treasures of France and its overseas territories. Explore castles, monuments, landscapes, mountains, lakes, waterfalls, forests and natural wonders. Use the search to find a place, then open its page to learn about its history and special features. The maps of France and the overseas territories help you locate destinations. With the Travel Lab, plan itineraries, create your travel journal, organize your luggage and enjoy quizzes and other activities. Save your discoveries to Favorites and personalize your profile and settings. France Secrète helps you explore at your own pace. Enjoy your journey!',
    'مرحبًا بك في فرنسا السرية. انطلق لاكتشاف كنوز فرنسا وأقاليمها وراء البحار. اكتشف القلاع والمعالم والمناظر الطبيعية والجبال والبحيرات والشلالات والغابات والعجائب الطبيعية. استخدم البحث للعثور على مكان، ثم افتح صفحته للتعرف على تاريخه وميزاته. تساعدك خرائط فرنسا والأقاليم وراء البحار على تحديد الوجهات. ومن خلال ورشة السفر، يمكنك إعداد المسارات وإنشاء دفتر رحلاتك وتنظيم أمتعتك والاستمتاع بالاختبارات والأنشطة الأخرى. أضف اكتشافاتك إلى المفضلة وخصص ملفك الشخصي والإعدادات. ترافقك فرنسا السرية لاكتشاف الأماكن على راحتك. رحلة ممتعة!',
  );

  Future<void> _speakVoice(String text) async {
    if (text.trim().isEmpty) return;
    try {
      _lastVoiceText = text;
      _voicePaused = false;
      await _voice.stop();
      await _voice.setLanguage(_voiceLocale);
      if (_selectedVoice != null) {
        final selectedLocale = (_selectedVoice!['locale'] ?? '').toLowerCase();
        if (selectedLocale.startsWith(_currentLang.toLowerCase())) {
          await _voice.setVoice(_selectedVoice!);
        }
      }
      await _voice.setPitch(_selectedVoiceGender == 'female' ? 1.18 : 0.82);
      await _voice.setSpeechRate(kIsWeb ? (_voiceRate * 1.15) : (_voiceRate * 0.75));
      await _voice.setVolume(_voiceVolume);
      await _voice.speak(text);
    } catch (_) {}
  }

  Future<void> _pauseVoice() async {
    try {
      await _voice.pause();
      if (mounted) setState(() => _voicePaused = true);
    } catch (_) {}
  }

  Future<void> _resumeVoice() async {
    try {
      await _voice.speak(_lastVoiceText);
      if (mounted) setState(() => _voicePaused = false);
    } catch (_) {}
  }

  Future<void> _stopVoice() async {
    try {
      await _voice.stop();
      if (mounted) setState(() => _voicePaused = false);
    } catch (_) {}
  }

  Future<void> _previewVoice() async {
    await _speakVoice(_tr(
      'Bonjour ! Voici un aperçu de la voix sélectionnée.',
      'Hello! This is a preview of the selected voice.',
      'مرحبًا! هذه معاينة للصوت المحدد.',
    ));
  }

  void _unlockWebVoice() {
    if (!kIsWeb || !_webVoicePending) return;
    _webVoicePending = false;
    // Le premier geste utilisateur autorise la synthèse vocale dans le navigateur.
    // Appliquer la vitesse avant de démarrer la narration.
    unawaited(() async {
      try {
        await _voice.stop();
        await _voice.setLanguage(_voiceLocale);
        await _voice.setSpeechRate(1.15);
        await _voice.speak(_homeVoiceText());
      } catch (_) {}
    }());
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _favoriteKeys = prefs.getStringList('user_favorites') ?? [];
    });
  }

  Future<void> _toggleFavorite(String key) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favoriteKeys.contains(key)) {
        _favoriteKeys.remove(key);
      } else {
        _favoriteKeys.add(key);
      }
    });
    await prefs.setStringList('user_favorites', _favoriteKeys);
  }

  Future<void> _toggleAllFavorites() async {
    final allKeys = _allItemKeys;
    final allAreFavs = allKeys.every((k) => _favoriteKeys.contains(k));
    setState(() {
      if (allAreFavs) {
        _favoriteKeys.clear();
      } else {
        _favoriteKeys = List.from(allKeys);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('user_favorites', _favoriteKeys);
  }

  Future<void> _refreshData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (!mounted) return;
    setState(() {
      _userName = prefs.getString('user_name') ?? widget.userName;
      _currentLang = prefs.getString('user_lang') ?? widget.languageCode;
      _selectedAvatar = prefs.getString('user_avatar') ?? widget.selectedAvatar;
      _favoriteKeys = prefs.getStringList('user_favorites') ?? [];
      final int? colorVal = prefs.getInt('user_theme_color');
      if (colorVal != null) {
        _themeColor = Color(colorVal);
      }
    });
  }

  Future<void> _changeLanguage(String? newLang) async {
    if (newLang != null) {
      setState(() {
        _currentLang = newLang;
      });
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_lang', newLang);
    }
  }

  /// Retrouve un lieu par sa clé parmi toutes les catégories (utilisé pour
  /// les nouveaux lieux qui n'ont pas encore de page dédiée sur mesure).
  Map<String, dynamic>? _findItemByKey(String key) {
    for (final c in _allCategories) {
      for (final it in (c['items'] as List)) {
        if (it['key'] == key) return it as Map<String, dynamic>;
      }
    }
    return null;
  }

  String _destinationVoiceText(String key, Map<String, dynamic> item) {
    final String name = luxClean(item['name'] as String);
    final String description = _currentLang == 'fr'
        ? (_kLongDescFr[key] ?? item['desc'] as String)
        : item['desc'] as String;
    final PlaceMeta meta = LabData.of(key);
    const List<List<String>> seasons = [
      ['printemps', 'spring', 'الربيع'],
      ['été', 'summer', 'الصيف'],
      ['automne', 'autumn', 'الخريف'],
      ['hiver', 'winter', 'الشتاء'],
    ];
    final String recommended = meta.seasons.map((i) => seasons[i][_currentLang == 'en' ? 1 : (_currentLang == 'ar' ? 2 : 0)]).join(', ');
    final String period = _tr(
      'Périodes conseillées selon les indications du guide : $recommended.',
      'Recommended periods according to the guide: $recommended.',
      'الفترات الموصى بها حسب الدليل: $recommended.',
    );
    final String avoid = _tr(
      'Périodes à éviter : aucune période précise n’est renseignée dans les données de ce lieu. Vérifiez la météo et les conditions d’accès avant votre visite.',
      'Periods to avoid: no specific period is listed in this place’s data. Check the weather and access conditions before visiting.',
      'الفترات التي يُفضّل تجنبها: لا توجد فترة محددة مسجلة لهذا المكان. تحقق من الطقس وظروف الوصول قبل الزيارة.',
    );
    return _tr(
      'Bienvenue à $name. $description. $period $avoid',
      'Welcome to $name. $description. $period $avoid',
      'مرحباً بكم في $name. $description. $period $avoid',
    );
  }

  Future<void> _navigateToPage(String key) async {
    Widget page;
    switch (key) {
      case 'chateau_de_verseilles':
        page = ChateauDeVersaillesPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'chateau_de_chambord':
        page = ChateauDeChambordPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'calanque_de_sugiton':
        page = sugiton.CalanqueDeSugitonPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'calanques_de_cassis':
        page = cassis.CalanquesDeCassisPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'calanques_de_piana':
        page = piana.CalanquesDePianaPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'altschlossfelsen':
        page = altschlossfelsen.AltschlossfelsenPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'orgues_d_ille':
        page = orgues_d_ille.OrguesIlleSurTetPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'dune_du_pilat':
        page = dune_du_pilat.DuneDuPilatPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'rougier_de_camares':
        page = rougier_de_camares.RougierCamaresPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'buttes_chaumont':
        page = buttes_chaumont.ButtesChaumontPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'palais_ideal':
        page = palais_ideal.PalaisIdealPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'foret_fontainebleau':
        page = foret_fontainebleau.ForetFontainebleauPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'chemin_des_cimes':
        page = chemin_des_cimes.CheminCimesAlsacePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'foret_de_broceliande':
        page = foret_de_broceliande.ForetDeBroceliandePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'parc_monceau':
        page = parc_monceau.ParcMonceauPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'gouffre_de_padirac':
        page = gouffre_de_padirac.LeGouffreDePadiracPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'mont_saint_michel':
        page = mont_saint_michel.MontSaintMichelPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'gorges_du_verdon':
        page = gorges_du_verdon.GorgesDuVerdonPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'ile_de_la_vierge':
        page = ile_de_la_vierge.IleDeLaViergePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'gorges_du_fier':
        page = gorges_du_fier.GorgesDuFierPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'cascades_des_tufs':
        page = cascades_des_tufs.CascadesDesTufsPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'meandre_de_queuille':
        page = meandre_de_queuille.MeandreQueuillePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_de_lorceyrette':
        page = lac_de_lorceyrette.LacOrceyrettePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_d_allos':
        page = lac_d_allos.LacDAllosPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'plateau_des_1000_etangs':
        page = plateau_des_1000_etangs.PlateauMilleEtangsPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'puy_de_dome':
        page = puy_de_dome.PuyDeDomePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'pont_du_gard':
        page = pont_du_gard.PontDuGardPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'marais_d_aigues_mortes':
        page = marais_d_aigues_mortes.MaraisSalantsAiguesMortesPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'etretat':
        page = etretat.EtretatPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'sentier_des_ocres':
        page = sentier_des_ocres.SentierDesOcresPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'eglise_saint_joseph_du_havre':
        page = havre.HavrePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'dragon_des_marees':
      case 'Le Dragon des Marées':
        page = dragons.DragonsPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_du_haut_koenigsbourg':
        page = haut.ChateauDuHautKoenigsbourgPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_chantilly':
      case 'Château de Chantilly: Art & Heritage':
        page = chabtilly.ChateauDeChantillyPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_pierrefonds':
      case 'Château de Pierrefonds : histoire et architecture':
        page = ChateauDePierrefondsPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_marcilly':
      case 'chateau de marcilly : Secret de Touraine':
        page = ChateauDeMarcillyPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_duingt':
      case 'Château de Duingt : Sentinelle du lac d’Annecy':
        page = ChateauDeDuingtPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_menthon_saint_bernard':
      case 'Château de Menthon-Saint-Bernard : Balcon du lac d’Annecy':
        page = ChateauDeMenthonSaintBernardPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_foix':
      case 'Château de Foix : Forteresse des comtes':
        page = ChateauDeFoixPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'chateau_de_vincennes':
      case 'Château de Vincennes : Résidence des rois':
        page = ChateauDeVincennesPage(
          languageCode: _currentLang,
          themeColor: _themeColor,
        );
        break;
      case 'aiguilles_de_bavella':
        page = aiguilles_de_bavella.AiguillesDeBavellaPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'cirque_de_navacelles':
        page = cirque_de_navacelles.CirqueDeNavacellesPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'cote_de_granit_rose':
        page = cote_de_granit_rose.CoteDeGranitRosePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'dentelles_de_montmirail':
        page = dentelles_de_montmirail.DentellesDeMontmirailPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'massif_de_l_esterel':
        page = massif_de_l_esterel.MassifDeLEsterelPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'mont_blanc':
        page = mont_blanc.MontBlancPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'montagne_sainte_victoire':
        page = montagne_sainte_victoire.MontagneSainteVictoirePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'pic_du_canigou':
        page = pic_du_canigou.PicDuCanigouPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'roche_verre_bouteille_dos_dane':
        page = roche_verre_bouteille_dos_dane.RocheVerreBouteilleDosDAnePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'terrils_jumeaux_haillicourt':
        page = terrils_jumeaux_haillicourt.TerrilsJumeauxHaillicourtPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'anse_castalia_anse_bertrand':
        page = anse_castalia_anse_bertrand.AnseCastaliaAnseBertrandPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'anse_a_la_fontaine_capesterre':
        page = anse_a_la_fontaine_capesterre.AnseALaFontaineCapesterrePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'cascades_du_herisson':
        page = cascades_du_herisson.CascadesDuHerissonPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'gorges_de_nouailles':
        page = gorges_de_nouailles.GorgesDeNouaillesPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'gorges_du_tarn':
        page = gorges_du_tarn.GorgesDuTarnPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_bleu':
        page = lac_bleu.LacBleuPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_d_annecy':
        page = lac_d_annecy.LacDAnnecyPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_d_oo':
        page = lac_d_oo.LacDOoPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'lac_de_capitello':
        page = lac_de_capitello.LacDeCapitelloPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'les_4_lacs':
        page = les_4_lacs.Les4LacsPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'marais_poitevin':
        page = marais_poitevin.MaraisPoitevinPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'pont_d_arc':
        page = pont_d_arc.PontDArcPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'sillans_la_cascade':
        page = sillans_la_cascade.SillansLaCascadePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'foret_des_volcans_montagne_pelee':
        page = foret_des_volcans_montagne_pelee.ForetDesVolcansMontagnePeleePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'foret_des_makes':
        page = foret_des_makes.ForetDesMakesPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'parc_grandes_fougeres_farino':
        page = parc_grandes_fougeres_farino.ParcGrandesFougeresFarinoPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'camargue':
        page = camargue.CamarguePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'reserve_de_scandola':
        page = reserve_de_scandola.ReserveDeScandolaPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'puits_tournants_frechencourt':
        page = puits_tournants_frechencourt.PuitsTournantsFrechencourtPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'hottee_du_diable_coincy':
        page = hottee_du_diable_coincy.HotteeDuDiableCoincyPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'trou_de_bone_mare':
        page = trou_de_bone_mare.TrouDeBoneMarePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'region_des_4_lacs':
        page = les_4_lacs.Les4LacsPage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      case 'canyon_riviere_moustique_petit_bourg':
        page = canyon_riviere_moustique_petit_bourg.CanyonRiviereMoustiquePage(languageCode: _currentLang, themeColor: _themeColor);
        break;
      default:
        final Map<String, dynamic>? item = _findItemByKey(key);
        if (item != null) {
          page = _GenericDestinationPage(
            name: item['name'] as String,
            desc: _currentLang == 'fr'
                ? (_kLongDescFr[key] ?? item['desc'] as String)
                : item['desc'] as String,
            image: item['imagepath'] as String,
            themeColor: _themeColor,
            languageCode: _currentLang,
          );
        } else {
          page = Scaffold(
            body: Center(
              child: LuxText(_currentLang == 'ar' ? 'الصفحة غير موجودة' : (_currentLang == 'en' ? 'Page not found' : 'Page introuvable')),
            ),
          );
        }
    }

    final Map<String, dynamic>? voiceItem = _findItemByKey(key);
    final String destinationNarration = voiceItem == null
        ? _tr('Présentation vocale indisponible pour ce lieu.', 'Voice presentation is unavailable for this place.', 'العرض الصوتي غير متاح لهذا المكان.')
        : _destinationVoiceText(key, voiceItem);

    await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => VoiceDestinationShell(
          child: page,
          languageCode: _currentLang,
          onListen: () => unawaited(_speakVoice(destinationNarration)),
          onStop: () => unawaited(_voice.stop()),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
    await _refreshData();
  }

  Future<void> _openFavoris() async {
    HapticFeedback.selectionClick();
    await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, anim, secAnim) =>
            FavorisPage(languageCode: _currentLang, themeColor: _themeColor),
        transitionsBuilder: (context, anim, secAnim, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
    await _refreshData();
  }

  // ==========================================================================
  //  LOGIQUE D'AFFICHAGE
  // ==========================================================================
  bool get _showHero =>
      _currentIndex == 1 && _feedFilter == 'all' && _query.trim().isEmpty && !_lab.zen;

  void _startHeroTimer() {
    _heroTimer?.cancel();
    _heroTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted || !_showHero || !_heroController.hasClients) return;
      final int n = _heroItems.length;
      if (n < 2) return;
      _heroController.animateToPage(
        (_heroPage + 1) % n,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _selectTab(int index) {
    if (index == _currentIndex) return;
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    setState(() {
      _currentIndex = index;
      _feedFilter = 'all';
      _tabHistory.add(index);
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    if (index == 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _heroController.hasClients) {
          _heroController.jumpToPage(_heroPage);
        }
      });
    }
  }

  // ==========================================================================
  //  FAÇON SITE WEB : progression de lecture, bandeau collant, retour en haut
  // ==========================================================================
  Future<void> _scrollToTop() async {
    if (!_scrollController.hasClients) return;
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  /// Clavier façon site web : Page↓/Page↑, Espace, flèches, Début, Fin.
  KeyEventResult _onSiteKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return KeyEventResult.ignored;
    if (_searchFocus.hasFocus || !_scrollController.hasClients) return KeyEventResult.ignored;
    final ScrollPosition pos = _scrollController.position;
    final double page = pos.viewportDimension * 0.9;
    final LogicalKeyboardKey k = event.logicalKey;
    final bool shift = HardwareKeyboard.instance.isShiftPressed;
    double? target;
    if (k == LogicalKeyboardKey.pageDown || (k == LogicalKeyboardKey.space && !shift)) {
      target = pos.pixels + page;
    } else if (k == LogicalKeyboardKey.pageUp || (k == LogicalKeyboardKey.space && shift)) {
      target = pos.pixels - page;
    } else if (k == LogicalKeyboardKey.arrowDown) {
      target = pos.pixels + 90;
    } else if (k == LogicalKeyboardKey.arrowUp) {
      target = pos.pixels - 90;
    } else if (k == LogicalKeyboardKey.home) {
      target = pos.minScrollExtent;
    } else if (k == LogicalKeyboardKey.end) {
      target = pos.maxScrollExtent;
    }
    if (target == null) return KeyEventResult.ignored;
    _scrollController.animateTo(
      target.clamp(pos.minScrollExtent, pos.maxScrollExtent).toDouble(),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
    return KeyEventResult.handled;
  }

  List<Widget> _buildSiteChrome(Map<String, String> t, MediaQueryData mq) {
    return [
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: AnimatedBuilder(
          animation: _scrollController,
          builder: (context, _) {
            final bool has = _scrollController.hasClients && _scrollController.position.haveDimensions;
            final double off = has ? _scrollController.offset : 0.0;
            final double maxExt = has ? _scrollController.position.maxScrollExtent : 0.0;
            final double progress = maxExt > 0 ? (off / maxExt).clamp(0.0, 1.0).toDouble() : 0.0;
            final bool show = off > 160;
            return Stack(
              children: [
                IgnorePointer(
                  ignoring: !show,
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    offset: show ? Offset.zero : const Offset(0, -1.1),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: show ? 1.0 : 0.0,
                      child: ClipRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
                          child: Container(
                            padding: EdgeInsets.fromLTRB(16, mq.padding.top + 8, 16, 10),
                            decoration: BoxDecoration(
                              color: ModernTheme.background.withOpacity(0.78),
                              border: Border(
                                bottom: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
                              ),
                            ),
                            child: Row(
                              children: [
                                LuxPress(
                                  onTap: _scrollToTop,
                                  child: Container(
                                    width: 36,
                                    height: 36,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: luxGradient(_themeColor),
                                    ),
                                    child: Text(_selectedAvatar, style: const TextStyle(fontSize: 18)),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: LuxPress(
                                    onTap: _scrollToTop,
                                    child: LuxText(
                                      t['explore'] ?? '',
                                      style: const TextStyle(
                                        color: ModernTheme.textLight,
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                LuxPress(
                                  onTap: () async {
                                    await _scrollToTop();
                                    if (mounted) _searchFocus.requestFocus();
                                  },
                                  child: const LuxGlass(
                                    radius: 20,
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    child: Icon(Icons.search_rounded, color: ModernTheme.textLight, size: 20),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                LuxPress(
                                  onTap: _openFavoris,
                                  child: LuxGlass(
                                    radius: 20,
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.favorite_rounded, color: ModernTheme.secondaryAccent, size: 17),
                                        const SizedBox(width: 6),
                                        Text(
                                          '${_favoriteKeys.length}',
                                          style: const TextStyle(
                                            color: ModernTheme.textLight,
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                LuxPress(
                                  onTap: _openSettingsSheet,
                                  child: const LuxGlass(
                                    radius: 20,
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    child: Icon(Icons.tune_rounded, color: ModernTheme.textLight, size: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: SizedBox(
                      height: 3,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FractionallySizedBox(
                          widthFactor: progress,
                          child: DecoratedBox(
                            decoration: BoxDecoration(gradient: luxGradient(_themeColor)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      PositionedDirectional(
        end: 22,
        bottom: mq.padding.bottom + 18,
        child: AnimatedBuilder(
          animation: _scrollController,
          builder: (context, _) {
            final bool show = _scrollController.hasClients && _scrollController.offset > 700;
            return IgnorePointer(
              ignoring: !show,
              child: AnimatedScale(
                scale: show ? 1.0 : 0.6,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: show ? 1.0 : 0.0,
                  child: LuxPress(
                    onTap: _scrollToTop,
                    child: const LuxGlass(
                      radius: 23,
                      width: 46,
                      height: 46,
                      blur: 12,
                      fillOpacity: 0.16,
                      alignment: Alignment.center,
                      child: Icon(Icons.keyboard_arrow_up_rounded, color: ModernTheme.textLight, size: 26),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ];
  }

  String _norm(String s) {
    const Map<String, String> m = {
      'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
      'à': 'a', 'â': 'a', 'ä': 'a',
      'î': 'i', 'ï': 'i',
      'ô': 'o', 'ö': 'o',
      'ù': 'u', 'û': 'u', 'ü': 'u',
      'ç': 'c', 'œ': 'oe', '’': "'",
    };
    final StringBuffer b = StringBuffer();
    for (final int r in s.toLowerCase().runes) {
      final String ch = String.fromCharCode(r);
      b.write(m[ch] ?? ch);
    }
    return b.toString();
  }

  String _displayName() {
    final String name = _userName.trim();
    if (name.isEmpty) return _currentLang == 'ar' ? 'كوكو' : 'Coco';
    return name.split(RegExp(r'\s+')).first;
  }

  /// Recommandations du mois : elles utilisent exactement les saisons de
  /// « Quand partir ? ». Un lieu n'est proposé que si sa fiche indique que
  /// la saison actuelle est une bonne période pour le visiter. Le choix
  /// tourne encore d'un mois à l'autre parmi les lieux compatibles.
  List<Map<String, String>> get _heroItems {
    final DateTime now = DateTime.now();
    final int monthIndex = now.year * 12 + now.month;
    final int currentSeason = labSeasonForMonth(now.month);
    final List<Map<String, String>> out = [];

    for (final Map<String, dynamic> category in _allCategories) {
      final List<Map<String, String>> items =
      category['items'] as List<Map<String, String>>;
      final List<Map<String, String>> inSeason = items.where((item) {
        final String? key = item['key'];
        return key != null && LabData.of(key).seasons.contains(currentSeason);
      }).toList();

      if (inSeason.isEmpty) continue;
      final Map<String, String> chosen = inSeason[monthIndex % inSeason.length];
      out.add({
        ...chosen,
        'categoryKey': category['categoryKey'] as String,
        'recommendedSeason': LabData.seasonKeys[currentSeason],
      });
    }
    return out;
  }

  /// Catégories visibles selon l'onglet et le filtre :
  /// les filtres saison / effort / durée et le tri choisi.
  List<Map<String, dynamic>> _visibleGroups() {
    final bool home = _currentIndex == 1;
    final List<Map<String, dynamic>> out = [];
    for (final int family in home ? _families : [_currentIndex]) {
      for (final c in _categoriesOf(family)) {
        final String key = c['categoryKey'] as String;
        List<Map<String, String>> items =
        (c['items'] as List<Map<String, String>>).where((it) {
          return labPassesFilters(_lab, it['key']!);
        }).toList();
        items = _sortItems(items);
        if (items.isNotEmpty) {
          out.add({'categoryKey': key, 'items': items, 'family': family});
        }
      }
    }
    return out;
  }

  /// Tri stable : par défaut · A→Z · Z→A · favoris d'abord · non visités d'abord.
  List<Map<String, String>> _sortItems(List<Map<String, String>> items) {
    if (_lab.sort == 'default' || items.length < 2) return items;
    final List<MapEntry<int, Map<String, String>>> idx = [
      for (int i = 0; i < items.length; i++) MapEntry<int, Map<String, String>>(i, items[i]),
    ];
    idx.sort((a, b) {
      int c = 0;
      switch (_lab.sort) {
        case 'az':
          c = _norm(luxClean(a.value['name']!)).compareTo(_norm(luxClean(b.value['name']!)));
          break;
        case 'za':
          c = _norm(luxClean(b.value['name']!)).compareTo(_norm(luxClean(a.value['name']!)));
          break;
        case 'fav':
          c = (_favoriteKeys.contains(a.value['key']) ? 0 : 1) -
              (_favoriteKeys.contains(b.value['key']) ? 0 : 1);
          break;
        case 'unvisited':
          c = (_lab.visited.contains(a.value['key']) ? 1 : 0) -
              (_lab.visited.contains(b.value['key']) ? 1 : 0);
          break;
      }
      return c != 0 ? c : a.key.compareTo(b.key);
    });
    return [for (final e in idx) e.value];
  }


  // ==========================================================================
  //  BUILD
  // ==========================================================================
  @override
  Widget build(BuildContext context) {
    final Map<String, String> t = _translations[_currentLang] ?? _translations['fr']!;
    final bool isRtl = _currentLang == 'ar';
    final MediaQueryData mq = MediaQuery.of(context);
    final bool keyboardOpen = mq.viewInsets.bottom > 0;
    final bool wide = mq.size.width >= 900; // tablette, ordinateur
    final TargetPlatform pf = Theme.of(context).platform;
    final bool desktopLike = pf == TargetPlatform.windows ||
        pf == TargetPlatform.linux ||
        pf == TargetPlatform.macOS;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: PopScope(
        canPop: _tabHistory.length <= 1,
        onPopInvokedWithResult: (didPop, result) {
          // Retour : on ferme d'abord la barre latérale si elle est ouverte.
          if (!didPop && (_scaffoldKey.currentState?.isDrawerOpen ?? false)) {
            _scaffoldKey.currentState?.closeDrawer();
            return;
          }
          if (!didPop && _tabHistory.length > 1) {
            setState(() {
              _tabHistory.removeLast();
              _currentIndex = _tabHistory.last;
              _feedFilter = 'all';
            });
          }
        },
        child: Listener(
          onPointerDown: (_) => _unlockWebVoice(),
          child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: ModernTheme.background,
          floatingActionButton: _currentIndex == 1
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FloatingActionButton.small(
                      heroTag: 'home_voice_picker',
                      backgroundColor: ModernTheme.surfaceCard,
                      foregroundColor: Colors.white,
                      tooltip: _tr('Choisir la voix', 'Choose voice', 'اختيار الصوت'),
                      onPressed: _showVoicePicker,
                      child: const Icon(Icons.record_voice_over_rounded),
                    ),
                    const SizedBox(width: 10),
                    FloatingActionButton.extended(
                      heroTag: 'home_voice_guide',
                      backgroundColor: _themeColor,
                      foregroundColor: Colors.white,
                      onPressed: () => unawaited(_speakVoice(_homeVoiceText())),
                      icon: const Icon(Icons.volume_up_rounded),
                      label: Text(_tr('Écouter la présentation', 'Listen to the presentation', 'استمع إلى العرض')),
                    ),
                  ],
                )
              : null,
          drawer: wide
              ? null
              : Drawer(
            width: math.min(300.0, mq.size.width * 0.82),
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: _buildSidebar(t, permanent: false),
          ),
          body: LuxBackdrop(
            color: _themeColor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (wide) SizedBox(width: 264, child: _buildSidebar(t, permanent: true)),
                Expanded(
                  child: Stack(
                    children: [
                      FadeTransition(opacity: _fadeAnimation, child: _buildStage(t, isRtl, mq)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  //  ÉCRAN PRINCIPAL : tient sur une page
  // ==========================================================================
  String _tr(String fr, String en, String ar) =>
      _currentLang == 'ar' ? ar : (_currentLang == 'en' ? en : fr);

  Widget _buildStage(Map<String, String> t, bool isRtl, MediaQueryData mq) {
    final bool home = _currentIndex == 1;
    final bool browsing = !home || _query.trim().isNotEmpty || _searchFocus.hasFocus;
    return Scrollbar(
      controller: _scrollController,
      thumbVisibility: false,
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, mq.padding.top + 10, 16, mq.padding.bottom + 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(t, mq.size.width >= 900),
            const SizedBox(height: 12),
            _buildSearchField(t),
            const SizedBox(height: 12),
            browsing ? _buildBrowser(t) : _buildHub(t),
          ],
        ),
      ),
    );
  }

  Widget _roundButton(IconData icon, VoidCallback onTap, [Color color = ModernTheme.textLight]) {
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(radius: 22, width: 44, height: 44, alignment: Alignment.center,
          child: Icon(icon, color: color, size: 21)),
    );
  }

  Widget _buildHeader(Map<String, String> t, bool wide) {
    final bool home = _currentIndex == 1;
    return Row(
      children: [
        if (!home || _query.isNotEmpty || _searchFocus.hasFocus) ...[
          _roundButton(Icons.arrow_back_rounded, () {
            _searchController.clear();
            _searchFocus.unfocus();
            setState(() => _query = '');
            _selectTab(1);
          }),
          const SizedBox(width: 8),
        ] else if (!wide) ...[
          _roundButton(Icons.menu_rounded, () {
            FocusScope.of(context).unfocus();
            _scaffoldKey.currentState?.openDrawer();
          }),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: LuxText(
            home ? '${t['welcome']!} ${_displayName()}' : t[_familyTitles[_currentIndex]]!,
            style: luxDisplay(22, rtl: _currentLang == 'ar'),
          ),
        ),
        _roundButton(Icons.favorite_rounded, _openFavoris, ModernTheme.secondaryAccent),
        const SizedBox(width: 8),
        _roundButton(Icons.tune_rounded, _openSettingsSheet),
      ],
    );
  }

  /// Accueil : à la une, puis « Les lieux », puis les cartes et l'Atelier.
  Widget _buildHub(Map<String, String> t) {
    final List<Map<String, String>> hero = _heroItems;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _hubTitle(_tr('Recommandés ce mois-ci', 'Recommended this month', 'توصيات هذا الشهر')),
        // Hauteur libre : la rangée suit la carte la plus haute.
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final Map<String, String> item in hero.take(4))
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: SizedBox(
                    width: 298,
                    child: _buildTileCore(item, item['categoryKey']!, height: double.infinity, big: true),
                  ),
                ),
            ],
          ),
        ),
        _hubTitle(_tr('Les lieux', 'Places', 'الأماكن')),
        for (int i = 0; i < _families.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _familyTile(t, _families[i])),
            const SizedBox(width: 8),
            Expanded(child: _familyTile(t, _families[i + 1])),
          ]),
        ],
        _hubTitle(_tr('Cartes et outils', 'Maps and tools', 'الخرائط والأدوات')),
        Row(children: [
          Expanded(child: _hubTile(Icons.map_rounded, const Color(0xFF2DD4BF), _lt('tool_map'), _openMapPage)),
          const SizedBox(width: 8),
          Expanded(child: _hubTile(Icons.public_rounded, const Color(0xFF38BDF8), _lt('tool_overseas'), _openOverseasMapPage)),
          const SizedBox(width: 8),
          Expanded(child: _hubTile(Icons.auto_awesome_rounded, ModernTheme.gold, _lt('labTitle'), () => _openLab('hub'))),
        ]),
      ],
    );
  }

  Widget _hubTitle(String text) => Padding(
    padding: const EdgeInsets.only(top: 14, bottom: 8),
    child: Text(text, style: const TextStyle(color: ModernTheme.textLight, fontSize: 15, fontWeight: FontWeight.w800)),
  );

  Widget _familyTile(Map<String, String> t, int f) {
    final int n = _categoriesOf(f).fold<int>(0, (a, c) => a + (c['items'] as List).length);
    return LuxPress(
      onTap: () => _selectTab(f),
      child: LuxGlass(
        radius: 18,
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(children: [
          Icon(_familyIcons[f], color: _familyColors[f], size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LuxText(t[_familyTitles[f]]!,
                    style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w700)),
                LuxText(luxPlaces(n, _currentLang),
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5)),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _hubTile(IconData icon, Color color, String label, VoidCallback onTap) {
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(
        radius: 18,
        height: 78,
        padding: const EdgeInsets.all(6),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          LuxText(label, textAlign: TextAlign.center,
              style: const TextStyle(color: ModernTheme.textLight, fontSize: 11.5, height: 1.15, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }

  /// Lieux en pages que l'on tourne (aucun défilement vertical).
  // ---- Résultats de recherche : tous les lieux, les plus pertinents -------
  static const Set<String> _skipWords = {
    'a', 'au', 'aux', 'd', 'de', 'des', 'du', 'en', 'l', 'la', 'le', 'les', 'of', 'sur', 'the',
  };

  /// Mots d'un texte, sans emoji, accents ni ponctuation.
  List<String> _words(String s) => _norm(luxClean(s))
      .split(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true))
      .where((w) => w.isNotEmpty)
      .toList();

  /// Faute de frappe acceptée : seulement à partir de 5 lettres.
  bool _isTypo(String q, String w) {
    if (q.length < 5) return false;
    final int tol = q.length >= 8 ? 2 : 1;
    if (labLevenshtein(q, w) <= tol) return true;
    return w.length > q.length && labLevenshtein(q, w.substring(0, q.length)) <= tol;
  }

  /// Cherche dans TOUS les lieux, quels que soient l'onglet et les filtres.
  /// Priorité : 1) le nom, 2) la région ou la catégorie, 3) les fautes de frappe.
  /// Un niveau n'est utilisé que si les précédents ne donnent rien.
  List<Map<String, String>> _searchPlaces(Map<String, String> t) {
    final List<String> all = _words(_query);
    final List<String> useful = all.where((w) => !_skipWords.contains(w)).toList();
    final List<String> terms = useful.isEmpty ? all : useful;

    final List<Map<String, String>> byName = [];
    final List<Map<String, String>> byPlace = [];
    final List<Map<String, String>> byTypo = [];

    for (final Map<String, dynamic> c in _allCategories) {
      final String catKey = c['categoryKey'] as String;
      final String category = luxClean(t[catKey] ?? '');
      for (final Map<String, String> it in c['items'] as List<Map<String, String>>) {
        final String? code = _placeRegions[it['key']];
        final String region = code == null ? '' : _regionLabel(code);
        final Map<String, String> result = {
          ...it,
          'cat': catKey,
          'info': region.isEmpty ? category : '$region · $category',
        };
        final List<String> name = _words(it['name']!);
        final List<String> wide = [...name, ..._words(region), ..._words(category)];

        if (terms.every((q) => name.any((w) => w.startsWith(q)))) {
          byName.add(result);
        } else if (terms.every((q) => wide.any((w) => w.startsWith(q)))) {
          byPlace.add(result);
        } else if (_lab.fuzzy &&
            terms.every((q) => wide.any((w) => w.startsWith(q) || _isTypo(q, w)))) {
          byTypo.add(result);
        }
      }
    }

    final List<Map<String, String>> out =
    byName.isNotEmpty ? byName : (byPlace.isNotEmpty ? byPlace : byTypo);

    // Les noms qui commencent par le mot tapé d'abord, puis de A à Z.
    int rank(Map<String, String> p) {
      final List<String> name = _words(p['name']!);
      return terms.isNotEmpty && name.isNotEmpty && name.first.startsWith(terms.first) ? 0 : 1;
    }

    out.sort((a, b) {
      final int r = rank(a) - rank(b);
      return r != 0 ? r : _norm(luxClean(a['name']!)).compareTo(_norm(luxClean(b['name']!)));
    });
    return out;
  }

  Widget _buildSearchResults(Map<String, String> t) {
    final List<Map<String, String>> items = _searchPlaces(t);
    if (items.isEmpty) return _buildEmpty(t);
    final int n = items.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: LuxText(
            _query.trim().isEmpty
                ? _tr('Tous les lieux ($n)', 'All places ($n)', 'كل الأماكن ($n)')
                : _tr(n == 1 ? '1 lieu trouvé' : '$n lieux trouvés',
                n == 1 ? '1 place found' : '$n places found', 'عدد النتائج\u00A0: $n'),
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        for (final Map<String, String> item in items)
          _buildCompactList([item], item['cat']!),
      ],
    );
  }

  Widget _buildBrowser(Map<String, String> t) {
    if (_searchFocus.hasFocus || _query.trim().isNotEmpty) return _buildSearchResults(t);
    final List<Map<String, String>> items = [
      for (final g in _visibleGroups())
        for (final it in g['items'] as List<Map<String, String>>)
          {...it, 'cat': g['categoryKey'] as String},
    ];
    final bool list = _lab.layout == 'list';

    Widget cards(List<Map<String, String>> part) {
      if (list) {
        return Column(children: [
          for (final item in part)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildCompactList([item], item['cat']!),
            ),
        ]);
      }
      return LayoutBuilder(builder: (context, constraints) {
        final int columns = constraints.maxWidth >= 900 ? 2 : 1;
        return Wrap(spacing: 18, runSpacing: 18, children: [
          for (final item in part)
            SizedBox(
              width: (constraints.maxWidth - 18 * (columns - 1)) / columns,
              child: _buildTile(item, item['cat']!, height: double.infinity, big: false),
            ),
        ]);
      });
    }

    Widget heading(String id, String text, double size, Color color) => Padding(
      key: _sectionKeys.putIfAbsent(id, () => GlobalKey()),
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Text(text, style: TextStyle(color: color, fontSize: size, fontWeight: FontWeight.w800)),
    );

    final bool byCategory = _currentIndex == 2 || _currentIndex == 4;
    final List<Widget> sections = [];
    void addRegions(List<Map<String, String>> pool, String prefix, double size) {
      for (final String r in _regionOrder) {
        final part = [for (final it in pool) if (_placeRegions[it['key']] == r) it];
        if (part.isEmpty) continue;
        sections.add(heading('$prefix$r', _regionLabel(r), size, ModernTheme.gold));
        sections.add(cards(part));
      }
      final rest = [for (final it in pool) if (!_regionOrder.contains(_placeRegions[it['key']])) it];
      if (rest.isNotEmpty) sections.add(cards(rest));
    }
    if (byCategory) {
      for (final c in _categoriesOf(_currentIndex)) {
        final String cat = c['categoryKey'] as String;
        final pool = [for (final it in items) if (it['cat'] == cat) it];
        if (pool.isEmpty) continue;
        sections.add(heading(cat, LuxCategory.shortLabel(cat, _currentLang), 24, LuxCategory.color(cat)));
        addRegions(pool, '$cat|', 16);
      }
    } else {
      addRegions(items, '$_currentIndex|', 20);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Center(child: Text(t['noResults']!, style: const TextStyle(color: ModernTheme.textMuted))),
          )
        else
          ...sections,
      ],
    );
  }

  // ---- Recherche -----------------------------------------------------------
  Widget _buildSearchField(Map<String, String> t) {
    final bool hasQuery = _query.isNotEmpty;
    final bool showHistory = _searchFocus.hasFocus && !hasQuery && _lab.history.isNotEmpty;

    final Widget field = LuxGlass(
      radius: 20,
      height: 54,
      fillOpacity: 0.06,
      borderOpacity: 0.12,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 22,
            color: hasQuery ? _themeColor : ModernTheme.textMuted,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocus,
              cursorColor: _themeColor,
              textInputAction: TextInputAction.search,
              onTapOutside: (_) {},
              onChanged: (v) => setState(() {
                _query = v;
                _heroPage = 0;
              }),
              onSubmitted: (v) {
                _lab.addHistory(v);
                _searchFocus.unfocus();
              },
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: t['searchHint'],
                hintMaxLines: 2,
                hintStyle: const TextStyle(
                  color: ModernTheme.textMuted,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          if (hasQuery)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                _searchController.clear();
                setState(() {
                  _query = '';
                  _heroPage = 0;
                });
              },
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
                child: const Icon(Icons.close_rounded, color: ModernTheme.textLight, size: 18),
              ),
            ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        field,
        if (showHistory) ...[
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.history_rounded, size: 16, color: _themeColor),
              const SizedBox(width: 6),
              Expanded(
                child: LuxText(
                  _lt('recent'),
                  style: const TextStyle(
                    color: ModernTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  _lab.clearHistory();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: LuxText(
                    _lt('clear'),
                    style: TextStyle(
                      color: _themeColor,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final String h in _lab.history.take(3))
                LabChip(
                  label: h,
                  selected: false,
                  color: _themeColor,
                  icon: Icons.north_west_rounded,
                  onTap: () {
                    _searchController.text = h;
                    _searchController.selection = TextSelection.collapsed(offset: h.length);
                    setState(() {
                      _query = h;
                      _heroPage = 0;
                    });
                    _lab.addHistory(h);
                    _searchFocus.unfocus();
                  },
                ),
            ],
          ),
        ],
      ],
    );
  }

  // ==========================================================================
  //  FILTRES PAR CATÉGORIE
  // ==========================================================================
  Widget _discoverButton(String key, {required Color color, double fontSize = 11}) {
    const Color gold = Color(0xFFB08A3E);
    final bool rtl = _currentLang == 'ar';
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: LuxPress(
          onTap: () {
            HapticFeedback.selectionClick();
            _navigateToPage(key);
          },
          child: Padding(
            // zone tactile confortable, sans alourdir le dessin
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Container(
              padding: const EdgeInsets.fromLTRB(2, 0, 2, 3),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: gold, width: 1)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    _lt('clickToDiscover'),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: color,
                      fontSize: fontSize * 1.2,
                      fontFamily: rtl ? null : 'Georgia',
                      fontFamilyFallback: rtl ? null : const <String>['Times New Roman', 'serif'],
                      fontStyle: rtl ? FontStyle.normal : FontStyle.italic,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: fontSize * 1.3, color: gold),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTile(Map<String, String> item, String catKey, {required double height, required bool big}) {
    return GestureDetector(
      onLongPress: () => _openQuickMenu(item['key']!),
      child: _buildTileCore(item, catKey, height: height, big: big),
    );
  }

  Widget _buildTileCore(Map<String, String> item, String catKey, {required double height, required bool big}) {
    final String key = item['key']!;
    final String cat = item['cat'] ?? catKey;
    final bool isFav = _favoriteKeys.contains(key);
    final Color catColor = LuxCategory.color(cat);
    final bool night = _lab.postcardTheme != 'day';
    final bool rtl = _currentLang == 'ar';
    final bool visited = _lab.visited.contains(key);
    final String name = luxClean(item['name']!);
    final String where = _placeRegions[key] == null
        ? LuxCategory.shortLabel(cat, _currentLang)
        : _regionLabel(_placeRegions[key]!);
    final String desc = _currentLang == 'fr'
        ? (_kLongDescFr[key] ?? item['desc'] ?? '')
        : (item['desc'] ?? '');
    final String? season = item['recommendedSeason'];

    // Palette : papier crème le jour, papier d'encre teinté par la catégorie la nuit.
    final Color paperTop = night
        ? Color.lerp(const Color(0xFF1B1E3B), catColor, 0.30)!
        : Color.lerp(ModernTheme.postcardPaper, catColor, 0.08)!;
    final Color paperBottom = night
        ? Color.lerp(const Color(0xFF0B0C1C), catColor, 0.12)!
        : ModernTheme.postcardPaperShade;
    final Color ink = night ? const Color(0xFFF4EBD6) : ModernTheme.postcardInk;
    final Color inkMuted = night ? const Color(0xFFF4EBD6).withOpacity(0.74) : ModernTheme.postcardInkMuted;
    final Color accent = night ? luxShade(catColor, -0.12) : luxShade(catColor, 0.10);

    return LuxPress(
      onTap: () => _navigateToPage(key),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints bc) {
          final double u = bc.maxWidth / 340;
          final double padSide = 13 * u;
          final double padBottom = 10 * u;
          final double gap = 7 * u;
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10 * u),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[paperTop, paperBottom],
              ),
              boxShadow: <BoxShadow>[
                if (night) BoxShadow(color: catColor.withOpacity(0.30), blurRadius: 26 * u, offset: Offset(0, 8 * u)),
                BoxShadow(color: Colors.black.withOpacity(night ? 0.55 : 0.30), blurRadius: 16 * u, offset: Offset(0, 8 * u)),
              ],
            ),
            foregroundDecoration: isFav
                ? BoxDecoration(
              borderRadius: BorderRadius.circular(10 * u),
              border: Border.all(color: _themeColor, width: 2),
            )
                : null,
            child: CustomPaint(
              foregroundPainter: _PcStripeFramePainter(
                width: 5 * u,
                radius: 10 * u,
                red: night ? const Color(0xFFD65A4F) : ModernTheme.postcardRed,
                blue: night ? const Color(0xFF5C84DA) : ModernTheme.postcardBlue,
                gap: night ? const Color(0xFF12142B) : ModernTheme.postcardPaper,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.fromLTRB(padSide, padSide, padSide, padBottom),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        // ---- recto : la photo, comme un tirage glissé dans la carte
                        AspectRatio(
                          aspectRatio: 1.6,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4 * u),
                            child: Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                Image.asset(
                                  item['imagepath']!,
                                  fit: BoxFit.cover,
                                  cacheWidth: big ? 1000 : 720,
                                  errorBuilder: (c, e, s) =>
                                  const Icon(Icons.image_not_supported_rounded, color: ModernTheme.textMuted),
                                ),
                                Positioned.fill(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: <Color>[catColor.withOpacity(night ? 0.22 : 0.10), Colors.transparent],
                                        stops: const <double>[0.0, 0.6],
                                      ),
                                    ),
                                  ),
                                ),
                                if (_lab.notes.containsKey(key))
                                  PositionedDirectional(top: 6, start: 6, child: _noteBadge()),
                                if (visited)
                                  PositionedDirectional(end: 7 * u, bottom: 7 * u, child: _visitedBadge()),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: gap),
                        // ---- titre et favori, sous l'image
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(
                                  rtl ? _pcBreak(name) : _pcBreak(name).toUpperCase(),
                                  style: TextStyle(
                                    fontFamily: rtl ? null : 'Georgia',
                                    fontSize: 20 * u,
                                    height: 1.15,
                                    color: ink,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8 * u),
                            _heartBadge(key, size: 34),
                          ],
                        ),
                        SizedBox(height: gap),
                        // ---- légende : lieu, saison et petit mot manuscrit
                        SizedBox(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(
                                height: 14 * u,
                                child: Row(
                                  children: <Widget>[
                                    Icon(LuxCategory.icon(cat), size: 12 * u, color: accent),
                                    SizedBox(width: 5 * u),
                                    Expanded(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: AlignmentDirectional.centerStart,
                                        child: Text(
                                          rtl ? where : where.toUpperCase(),
                                          style: TextStyle(
                                            color: accent,
                                            fontSize: 9.5 * u,
                                            fontWeight: FontWeight.w400,
                                            letterSpacing: rtl ? 0 : 1.4,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (season != null) ...<Widget>[
                                      SizedBox(width: 6 * u),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 7 * u),
                                        decoration: BoxDecoration(
                                          color: catColor.withOpacity(night ? 0.20 : 0.16),
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(color: catColor.withOpacity(0.5)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: <Widget>[
                                            Icon(Icons.calendar_month_rounded, size: 9 * u, color: ink),
                                            SizedBox(width: 3 * u),
                                            Text(
                                              labTpl(_lt('recommendedInSeason'), a: _lt(season)),
                                              style: TextStyle(color: ink, fontSize: 8.5 * u, fontWeight: FontWeight.w400),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              SizedBox(height: 3 * u),
                              LuxText(
                                desc,
                                style: TextStyle(
                                  fontFamily: rtl ? null : 'Georgia',
                                  fontFamilyFallback: rtl ? null : const <String>['Times New Roman', 'serif'],
                                  fontStyle: rtl ? FontStyle.normal : FontStyle.italic,
                                  color: inkMuted,
                                  fontSize: 12.5 * u,
                                  height: 1.4,
                                ),
                              ),
                              SizedBox(height: 5 * u),
                              _discoverButton(key, color: ink, fontSize: 10.5 * u),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // ---- léger reflet de papier glacé
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10 * u),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[
                              Colors.white.withOpacity(night ? 0.10 : 0.18),
                              Colors.white.withOpacity(0.0),
                              Colors.white.withOpacity(0.0),
                              Colors.white.withOpacity(0.05),
                            ],
                            stops: const <double>[0.0, 0.32, 0.72, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmpty(Map<String, String> t) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LuxGlass(
              radius: 36,
              width: 72,
              height: 72,
              alignment: Alignment.center,
              child: Icon(Icons.search_off_rounded, color: ModernTheme.textMuted, size: 32),
            ),
            const SizedBox(height: 18),
            LuxText(
              t['noResults']!,
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            LuxText(
              t['noResultsHint']!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heartBadge(String itemKey, {double size = 36}) {
    final bool isFav = _favoriteKeys.contains(itemKey);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        _toggleFavorite(itemKey);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isFav ? ModernTheme.secondaryAccent : Colors.black.withOpacity(0.38),
          border: Border.all(
            color: isFav ? Colors.white.withOpacity(0.5) : Colors.white.withOpacity(0.28),
            width: 1.2,
          ),
          boxShadow: isFav
              ? [BoxShadow(color: ModernTheme.secondaryAccent.withOpacity(0.55), blurRadius: 16)]
              : [],
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
          child: Icon(
            isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            key: ValueKey<bool>(isFav),
            color: Colors.white,
            size: size * 0.52,
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  //  BARRE LATÉRALE : fixe sur grand écran, coulissante sur téléphone
  // ==========================================================================
  Widget _buildSidebar(Map<String, String> t, {required bool permanent}) {
    final bool isRtl = _currentLang == 'ar';
    final MediaQueryData mq = MediaQuery.of(context);
    final BorderRadiusGeometry radius = const BorderRadiusDirectional.horizontal(end: Radius.circular(32));

    // Ferme d'abord le volet (téléphone), puis lance l'action.
    void go(VoidCallback action) {
      if (!permanent) _scaffoldKey.currentState?.closeDrawer();
      action();
    }

    return ClipRRect(
      borderRadius: radius.resolve(isRtl ? TextDirection.rtl : TextDirection.ltr),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.alphaBlend(_themeColor.withOpacity(0.20), ModernTheme.surfaceCard).withOpacity(0.94),
                ModernTheme.background.withOpacity(0.97),
              ],
            ),
            border: BorderDirectional(
              end: BorderSide(color: Colors.white.withOpacity(0.12), width: 1),
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(14, mq.padding.top + 12, 14, mq.padding.bottom + 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: LuxText((_currentLang == 'ar' ? 'القائمة' : 'Menu'), style: luxDisplay(36, rtl: isRtl, letterSpacing: -1)),
                    ),
                    if (!permanent)
                      LuxPress(
                        onTap: () => _scaffoldKey.currentState?.closeDrawer(),
                        child: const LuxGlass(
                          radius: 21,
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          child: Icon(Icons.close_rounded, color: ModernTheme.textLight, size: 20),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: luxGradient(_themeColor),
                        boxShadow: [BoxShadow(color: _themeColor.withOpacity(0.45), blurRadius: 18)],
                      ),
                      child: Text(_selectedAvatar, style: const TextStyle(fontSize: 26)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LuxText(_displayName(), style: luxDisplay(21, rtl: isRtl, letterSpacing: -0.4)),
                          const SizedBox(height: 3),
                          LuxText(
                            t['explore']!,
                            style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Padding(padding: const EdgeInsets.fromLTRB(10, 12, 10, 6), child: Text(_tr('Les lieux', 'Places', 'الأماكن'), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700))),
                _sidebarItem(
                  icon: Icons.explore_rounded,
                  color: _themeColor,
                  label: t['home']!,
                  selected: _currentIndex == 1,
                  onTap: () => go(() => _selectTab(1)),
                ),
                for (final int f in _families) ...[
                  Row(children: [
                    Expanded(
                      child: _sidebarItem(
                        icon: _familyIcons[f]!,
                        color: _familyColors[f]!,
                        label: t[_familyTitles[f]]!,
                        count: _categoriesOf(f).fold<int>(0, (n, c) => n + (c['items'] as List).length),
                        selected: _currentIndex == f,
                        onTap: () => go(() => _selectTab(f)),
                      ),
                    ),
                    IconButton(
                      icon: Icon(_openFamilies.contains(f) ? Icons.expand_less : Icons.expand_more,
                          color: ModernTheme.textMuted),
                      onPressed: () => setState(() {
                        if (!_openFamilies.remove(f)) _openFamilies.add(f);
                      }),
                    ),
                  ]),
                  if (_openFamilies.contains(f)) ..._subItems(f, go),
                ],
                Padding(padding: const EdgeInsets.fromLTRB(10, 12, 10, 6), child: Text(_tr('Les cartes', 'Maps', 'الخرائط'), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700))),
                _sidebarItem(
                  icon: Icons.map_rounded,
                  color: const Color(0xFF2DD4BF),
                  label: _lt('tool_map'),
                  onTap: () => go(_openMapPage),
                ),
                _sidebarItem(
                  icon: Icons.public_rounded,
                  color: const Color(0xFF38BDF8),
                  label: _lt('tool_overseas'),
                  onTap: () => go(_openOverseasMapPage),
                ),
                Padding(padding: const EdgeInsets.fromLTRB(10, 12, 10, 6), child: Text(_tr('Mon espace', 'My space', 'مساحتي'), style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700))),
                _sidebarItem(
                  icon: Icons.favorite_rounded,
                  color: ModernTheme.secondaryAccent,
                  label: t['favorisBtn']!,
                  count: _favoriteKeys.length,
                  onTap: () => go(_openFavoris),
                ),
                _sidebarItem(
                  icon: Icons.auto_awesome_rounded,
                  color: ModernTheme.gold,
                  label: _lt('labTitle'),
                  onTap: () => go(() => _openLab('hub')),
                ),
                _sidebarItem(
                  icon: Icons.tune_rounded,
                  color: _themeColor,
                  label: t['settings']!,
                  onTap: () => go(_openSettingsSheet),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openSection(int tab, String id) {
    _searchController.clear();
    _searchFocus.unfocus();
    setState(() => _query = '');
    _selectTab(tab);
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final BuildContext? target = _sectionKeys[id]?.currentContext;
      if (mounted && target != null) {
        Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 450));
      }
    });
  }

  List<Widget> _subItems(int f, void Function(VoidCallback) go) {
    final bool byCategory = f == 2 || f == 4;
    final Set<String?> used = {
      for (final c in _categoriesOf(f))
        for (final it in c['items'] as List<Map<String, String>>) _placeRegions[it['key']],
    };
    final List<MapEntry<String, String>> subs = byCategory
        ? [
      for (final c in _categoriesOf(f))
        MapEntry(c['categoryKey'] as String,
            LuxCategory.shortLabel(c['categoryKey'] as String, _currentLang)),
    ]
        : [
      for (final r in _regionOrder)
        if (used.contains(r)) MapEntry('$f|$r', _regionLabel(r)),
    ];
    return [
      for (final e in subs)
        LuxPress(
          onTap: () => go(() => _openSection(f, e.key)),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(56, 8, 8, 8),
            child: Text(e.value,
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, fontWeight: FontWeight.w600)),
          ),
        ),
    ];
  }

  Widget _sidebarItem({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
    bool selected = false,
    int? count,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: LuxPress(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: selected ? luxGradient(_themeColor) : null,
            boxShadow: selected
                ? [
              BoxShadow(
                color: _themeColor.withOpacity(0.45),
                blurRadius: 18,
                offset: const Offset(0, 5),
              ),
            ]
                : [],
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: selected ? Colors.white.withOpacity(0.2) : color.withOpacity(0.15),
                ),
                child: Icon(icon, size: 21, color: selected ? Colors.white : color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LuxText(
                  label,
                  style: TextStyle(
                    color: ModernTheme.textLight,
                    fontSize: 14.5,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ),
              if (count != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8, end: 6),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: selected ? Colors.white : ModernTheme.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  //  PANNEAU RÉGLAGES (langue, favoris, paramètres)
  // ==========================================================================
  void _openSettingsSheet() {
    HapticFeedback.selectionClick();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.6),
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            final Map<String, String> t = _translations[_currentLang] ?? _translations['fr']!;
            final bool isRtl = _currentLang == 'ar';
            final List<String> allKeys = _allItemKeys;
            final bool allAreFavs =
                allKeys.isNotEmpty && allKeys.every((k) => _favoriteKeys.contains(k));
            const List<List<String>> langs = [
              ['fr', '🇫🇷', 'Français'],
              ['en', '🇬🇧', 'English'],
              ['ar', '🇸🇦', 'العربية'],
            ];

            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          ModernTheme.surfaceCard.withOpacity(0.93),
                          ModernTheme.background.withOpacity(0.97),
                        ],
                      ),
                      border: Border(
                        top: BorderSide(color: Colors.white.withOpacity(0.14), width: 1),
                      ),
                    ),
                    padding: EdgeInsets.fromLTRB(22, 12, 22, 24 + MediaQuery.of(ctx).padding.bottom),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                              width: 44,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.22),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              Container(
                                width: 58,
                                height: 58,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: luxGradient(_themeColor),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _themeColor.withOpacity(0.45),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: LuxText(_selectedAvatar, style: const TextStyle(fontSize: 29)),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    LuxText(
                                      _displayName(),
                                      style: luxDisplay(22, rtl: isRtl, letterSpacing: -0.4),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.favorite_rounded,
                                          color: ModernTheme.secondaryAccent,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 5),
                                        LuxText(
                                          luxPlaces(_favoriteKeys.length, _currentLang),
                                          style: const TextStyle(
                                            color: ModernTheme.textMuted,
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          _sheetLabel(Icons.translate_rounded, t['changeLangLabel']!),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              for (int i = 0; i < langs.length; i++) ...[
                                if (i > 0) const SizedBox(width: 8),
                                Expanded(
                                  child: _sheetLangTile(
                                    selected: _currentLang == langs[i][0],
                                    flag: langs[i][1],
                                    label: langs[i][2],
                                    onTap: () async {
                                      HapticFeedback.selectionClick();
                                      await _changeLanguage(langs[i][0]);
                                      setSheet(() {});
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 26),
                          _sheetAction(
                            icon: allAreFavs
                                ? Icons.heart_broken_rounded
                                : Icons.playlist_add_check_rounded,
                            color: ModernTheme.secondaryAccent,
                            label: allAreFavs ? t['removeAllFavs']! : t['selectAllFavs']!,
                            onTap: () async {
                              HapticFeedback.mediumImpact();
                              await _toggleAllFavorites();
                              setSheet(() {});
                            },
                          ),
                          const SizedBox(height: 10),
                          _sheetAction(
                            icon: Icons.auto_awesome_rounded,
                            color: ModernTheme.gold,
                            label: _lt('labTitle'),
                            onTap: () {
                              Navigator.pop(sheetContext);
                              _openLab('hub');
                            },
                          ),
                          const SizedBox(height: 10),
                          _sheetAction(
                            icon: Icons.settings_rounded,
                            color: _themeColor,
                            label: t['settings']!,
                            onTap: () async {
                              Navigator.pop(sheetContext);
                              await Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, anim, secAnim) =>
                                      ParametresScreen(languageCode: _currentLang),
                                  transitionsBuilder: (context, anim, secAnim, child) =>
                                      FadeTransition(opacity: anim, child: child),
                                ),
                              );
                              await _refreshData();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================================================
  //  ATELIER VOYAGE : branchement des 20 fonctionnalités
  // ==========================================================================
  String _lt(String key) => LabText.t(_currentLang, key);

  void _onLabChanged() {
    if (mounted) setState(() {});
  }

  List<LabPlace> get _labPlaces {
    final List<LabPlace> out = [];
    for (final c in _allCategories) {
      final String cat = c['categoryKey'] as String;
      for (final it in (c['items'] as List<Map<String, String>>)) {
        out.add(LabPlace(
          key: it['key']!,
          name: luxClean(it['name']!),
          desc: it['desc']!,
          image: it['imagepath']!,
          cat: cat,
        ));
      }
    }
    return out;
  }

  LabEnv _labEnv() => LabEnv(
    lang: _currentLang,
    color: _themeColor,
    places: _labPlaces,
    favorites: List<String>.from(_favoriteKeys),
    store: _lab,
    onOpen: _navigateToPage,
  );

  void _openLab(String tool) {
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    labOpenTool(context, _labEnv(), tool);
  }

  /// Navbar → page plein écran « Carte de France » avec tous les lieux.
  void _openMapPage({bool showTrip = false}) {
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 240),
        pageBuilder: (ctx, anim, secAnim) => _LabMapPage(
          env: _labEnv(),
          showTrip: showTrip,
        ),
        transitionsBuilder: (ctx, anim, secAnim, child) => FadeTransition(
          opacity: CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
                .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
  }

  /// Navbar → page plein écran « Carte d'Outre-mer » (Guadeloupe, Martinique,
  /// La Réunion, Nouvelle-Calédonie).
  void _openOverseasMapPage() {
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 240),
        pageBuilder: (ctx, anim, secAnim) => _LabMapPage(env: _labEnv(), overseas: true),
        transitionsBuilder: (ctx, anim, secAnim, child) => FadeTransition(
          opacity: CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
                .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
  }

  void _openQuickMenu(String key) {
    final LabEnv env = _labEnv();
    final LabPlace? p = env.place(key);
    if (p == null) return;
    HapticFeedback.mediumImpact();
    labShowQuickMenu(context, env, p);
  }

  String _countdownChip() {
    final DateTime? d = _lab.tripDate;
    if (d == null) return '';
    final int n = labDaysLeft(d);
    if (n < 0) return '';
    if (n == 0) return _lt('cdTodayShort');
    if (_currentLang == 'ar') return '$n ${_lt('daysShort')}';
    return _currentLang == 'en' ? 'D-$n' : 'J-$n';
  }

  Widget _visitedBadge() {
    // Cachet de la poste : la carte postale a déjà été « envoyée » (lieu visité).
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.94),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.28), blurRadius: 10)],
      ),
      child: Transform.rotate(
        angle: -0.2,
        child: CustomPaint(
          painter: const _PostmarkPainter(color: ModernTheme.postcardRed),
          child: const Center(
            child: Icon(Icons.check_rounded, color: ModernTheme.postcardRed, size: 17),
          ),
        ),
      ),
    );
  }

  Widget _noteBadge() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.42),
        border: Border.all(color: Colors.white.withOpacity(0.28), width: 1.2),
      ),
      child: const Icon(Icons.edit_note_rounded, color: ModernTheme.gold, size: 18),
    );
  }

  Widget _labStatusChip(IconData icon, Color color, String text, VoidCallback onTap) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: LuxGlass(
        radius: 16,
        fillOpacity: 0.06,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 7),
            LuxText(
              text,
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Rail horizontal des outils + pastilles (série, départ, passeport).
  Widget _buildLabRail(Map<String, String> t) {
    final LabEnv env = _labEnv();
    final bool isRtl = _currentLang == 'ar';
    final String cd = _countdownChip();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LuxText(
                      _lt('labTitle'),
                      style: luxDisplay(26, rtl: isRtl, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 4),
                    LuxText(
                      _lt('labSub'),
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              LuxPress(
                onTap: () => _openLab('hub'),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  child: LuxText(
                    _lt('seeAll'),
                    style: TextStyle(
                      color: _themeColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (_lab.streak > 0)
                _labStatusChip(
                  Icons.local_fire_department_rounded,
                  const Color(0xFFFF6B3D),
                  _lab.streak == 1
                      ? (_currentLang == 'ar' ? 'يوم واحد' : (_currentLang == 'en' ? '1 day in a row' : '1 jour de suite'))
                      : '${_lab.streak} ${_lt('streakDays')}',
                      () => _openLab('streak'),
                ),
              if (cd.isNotEmpty)
                _labStatusChip(Icons.flight_takeoff_rounded, _themeColor, cd, () => _openLab('countdown')),
              if (_lab.visited.isNotEmpty)
                _labStatusChip(
                  Icons.workspace_premium_rounded,
                  ModernTheme.gold,
                  '${_lab.visited.length}/${env.places.length}',
                      () => _openLab('passport'),
                ),
              if (_lab.trip.isNotEmpty)
                _labStatusChip(
                  Icons.route_rounded,
                  const Color(0xFFFF9F1C),
                  _currentLang == 'en'
                      ? 'My trip (${_lab.trip.length})'
                      : (_currentLang == 'ar'
                      ? 'رحلتي (${_lab.trip.length})'
                      : 'Mon voyage (${_lab.trip.length})'),
                      () => _openMapPage(showTrip: true),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: LayoutBuilder(
            builder: (context, c) => Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final LabToolDef d in kLabTools.take(4))
                  SizedBox(
                    width: (c.maxWidth - 10) / 2,
                    height: 136,
                    child: LabToolCard(env: env, def: d, compact: true, onTap: () => _openLab(d.id)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Disposition « liste » : vignette + titre + description.
  Widget _buildCompactList(List<Map<String, String>> items, String catKey) {
    final Color c = LuxCategory.color(catKey);
    final bool isRtl = _currentLang == 'ar';
    return Column(
      children: [
        for (final Map<String, String> it in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onLongPress: () => _openQuickMenu(it['key']!),
              child: LuxPress(
                onTap: () => _navigateToPage(it['key']!),
                child: LuxGlass(
                  radius: 22,
                  fillOpacity: 0.05,
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          it['imagepath']!,
                          width: 68,
                          height: 68,
                          fit: BoxFit.cover,
                          cacheWidth: 260,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 68,
                            height: 68,
                            color: ModernTheme.surface,
                            child: const Icon(Icons.image_not_supported_rounded, color: ModernTheme.textMuted),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LuxText(
                              luxClean(it['name']!),
                              style: TextStyle(
                                color: ModernTheme.textLight,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                letterSpacing: isRtl ? 0 : -0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            LuxText(
                              it['info'] ?? it['desc']!,
                              style: const TextStyle(
                                color: ModernTheme.textMuted,
                                fontSize: 12,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 4),
                            _discoverButton(it['key']!, color: _themeColor, fontSize: 10.5),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_lab.visited.contains(it['key']))
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 6),
                          child: Icon(Icons.check_circle_rounded, color: c, size: 22),
                        ),
                      _heartBadge(it['key']!, size: 34),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _sheetLabel(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: _themeColor, size: 19),
        const SizedBox(width: 9),
        Expanded(
          child: LuxText(
            text,
            style: const TextStyle(
              color: ModernTheme.textLight,
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sheetLangTile({
    required bool selected,
    required String flag,
    required String label,
    required VoidCallback onTap,
  }) {
    return LuxPress(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: selected ? _themeColor.withOpacity(0.18) : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: selected ? _themeColor : Colors.white.withOpacity(0.1),
            width: selected ? 1.6 : 1,
          ),
          boxShadow: selected
              ? [BoxShadow(color: _themeColor.withOpacity(0.3), blurRadius: 14)]
              : [],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LuxText(flag, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            LuxText(
              label,
              style: TextStyle(
                color: selected ? Colors.white : ModernTheme.textMuted,
                fontSize: 12.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sheetAction({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(
        radius: 22,
        fillOpacity: 0.05,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: color.withOpacity(0.16),
                border: Border.all(color: color.withOpacity(0.4), width: 1),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: LuxText(
                label,
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ===========================================================================
//  ATELIER VOYAGE — 44 FONCTIONNALITÉS (20 + 10 + 10 inédites + 3 + 1, voir les blocs 21→30, 31→40, 41→43 et 44 en bas)
//
//   1  Recherche tolérante aux fautes        11  Humeur du jour
//   2  Historique de recherche               12  Quiz « Devine le lieu »
//   3  Tri intelligent (5 modes)             13  Passeport & tampons
//   4  Filtre « saison idéale »              14  Carnet de voyage (notes)
//   5  Filtre niveau d’effort                15  Itinéraire réordonnable
//   6  Filtre durée de visite                16  Comparateur de 2 lieux
//   7  Mode Zen                              17  Compte à rebours du voyage
//   8  Mosaïque / liste / grille             18  Valise intelligente
//   9  Lieux « visités » (badge)             19  Série quotidienne + lieu du jour
//  10  Roulette « Surprends-moi »            20  Partage du voyage en texte
//
//  Tout est stocké localement (SharedPreferences) : aucun nouveau package.
//  Les données par lieu (saison, effort, durée, ambiance, matériel) sont
//  regroupées dans LabData.meta : modifie-les à ta guise.
// ===========================================================================

// Explications longues affichées sur la page de chaque lieu (français).
const Map<String, String> _kLongDescFr = {
  'gorges_de_nouailles':
  "Au-dessus de Mouthier-Haute-Pierre, dans le Doubs, les gorges de Nouailles mènent vers la source de la Loue. Le sentier traverse la forêt entre falaises calcaires, cascades et belvédères. Certains passages sont raides et la rive gauche a été signalée comme interdite : vérifiez l’accès avant de partir et suivez le balisage.",
  'lac_bleu':
  "Au fond de la vallée de Lesponne, près de Bagnères-de-Bigorre, le lac Bleu se mérite au terme d’une longue montée à pied. Entouré de pentes rocheuses, il offre une eau profonde aux reflets intenses. Partez tôt, bien chaussé, et surveillez la météo en montagne.",
  'lac_d_oo':
  "Près de Bagnères-de-Luchon, le lac d’Oô s’atteint à pied depuis les granges d’Astau. Une haute cascade se jette dans ses eaux, au milieu d’un cirque de montagnes. La montée est régulière et très appréciée en été.",
  'marais_poitevin':
  "Entre Niort et l’océan, le Marais poitevin déploie un réseau de canaux bordés de frênes et de peupliers. Dans la partie surnommée la Venise Verte, on glisse en barque sous les arbres depuis des villages comme Coulon ou Arçais. Le vélo est aussi un bon moyen de le découvrir.",
  'cirque_de_navacelles':
  "Entre Hérault et Gard, la rivière Vis a creusé dans le causse un vaste amphithéâtre autour d’un ancien méandre. Depuis les belvédères, on domine le hameau de Navacelles, niché tout au fond. Des sentiers permettent d’y descendre, avec une remontée à prévoir.",
  'dentelles_de_montmirail':
  "Près de Gigondas et de Beaumes-de-Venise, les Dentelles de Montmirail dressent leurs crêtes calcaires au-dessus des vignes. Les sentiers offrent de beaux points de vue vers le mont Ventoux et la vallée du Rhône. Le site est aussi apprécié des grimpeurs.",
  'mont_blanc':
  "Le mont Blanc domine la vallée de Chamonix et les Alpes. On peut l’admirer sans être alpiniste, par exemple depuis le téléphérique de l’aiguille du Midi ou les sentiers du Brévent. Son ascension est en revanche une vraie course d’alpinisme, à préparer avec un guide.",
  'chateau_de_verseilles':
  "Ancienne résidence des rois de France, Versailles déploie un palais immense autour de la cour de Marbre. La galerie des Glaces, les Grands Appartements et la chapelle royale racontent le faste de la cour. Dehors, les jardins dessinés par Le Nôtre alignent bassins, bosquets et statues jusqu’au Grand Canal. Plus loin, les Trianons et le hameau de la Reine offrent une atmosphère plus intime. Prévoyez une journée entière et de bonnes chaussures.",
  'chateau_de_chambord':
  "Au milieu d’une vaste forêt close, Chambord est le rêve de pierre de François Ier. Son célèbre escalier à double révolution permet à deux personnes de monter sans se croiser, et son dessin est souvent rapproché des idées de Léonard de Vinci. Sur les terrasses, cheminées, lucarnes et tourelles composent une ville miniature. Le parc se découvre à pied, à vélo ou en barque, avec parfois des cerfs au crépuscule.",
  'sentier_des_ocres':
  "À Roussillon, dans le Luberon, le Sentier des ocres serpente entre falaises jaunes, orangées et rouges. Ces couleurs viennent d’anciens sables marins transformés au fil du temps, puis exploités par les hommes pour fabriquer des pigments. Deux boucles faciles permettent de découvrir aiguilles, vallons et pins verts qui font ressortir les teintes. La poussière d’ocre tache : évitez les vêtements clairs. Le village, lui aussi coloré, prolonge la visite.",
  'orgues_d_ille':
  "Près d’Ille-sur-Têt, face au Canigou, les Orgues forment un étonnant amphithéâtre de cheminées de fées. La pluie et le ruissellement ont sculpté ces colonnes claires de sable et d’argile, parfois coiffées d’une couche plus dure. Un court sentier mène au cœur du décor, qui évoque des tuyaux d’orgue ou les murailles d’une cité. La lumière de fin de journée réchauffe les reliefs. En été, la chaleur y est forte : prenez de l’eau.",
  'rougier_de_camares':
  "Dans le sud de l’Aveyron, le Rougier de Camarès étale ses terres d’un rouge intense, dues à l’oxyde de fer. La pluie y creuse des ravines et des collines arrondies qui donnent au paysage un air lunaire. Champs verts, haies et fermes de pierre accentuent le contraste. On l’explore par de petites routes et des sentiers, autour de Camarès et du château de Montaigut. Après la pluie, l’argile devient très glissante.",
  'altschlossfelsen':
  "À la frontière, côté allemand, près de Roppeviller en Moselle, les Altschlossfelsen dressent une longue barrière de grès rouge au cœur de la forêt. Le vent, l’eau et le gel ont creusé la roche en alvéoles, arches et surplombs aux motifs fascinants. Un sentier longe ces parois, qui prennent des teintes flamboyantes quand le soleil est bas. L’endroit est paisible et mystérieux. Le grès étant fragile, évitez de grimper dessus ou de le graver.",
  'dune_du_pilat':
  "À l’entrée du bassin d’Arcachon, la dune du Pilat, la plus haute d’Europe, sépare l’océan de la grande forêt des Landes. Sa hauteur change au gré du vent, autour d’une centaine de mètres. Au sommet, la vue embrasse le banc d’Arguin, le Cap Ferret et la mer de pins. La montée se fait dans le sable ou par un escalier installé en saison. Le coucher du soleil y est magnifique ; emportez de l’eau.",
  'gorges_du_verdon':
  "Entre Castellane et le lac de Sainte-Croix, le Verdon a taillé des gorges spectaculaires, avec des falaises de plusieurs centaines de mètres. La rivière aux reflets émeraude se découvre en canoë ou depuis la route des Crêtes. Les marcheurs expérimentés suivent le sentier Blanc-Martel, au fond du canyon. Des vautours fauves planent souvent au-dessus des belvédères. Le niveau de l’eau pouvant varier brusquement, respectez les consignes locales.",
  'ile_de_la_vierge':
  "Sur la presqu’île de Crozon, l’île Vierge est un rocher couvert de verdure, entouré d’une eau turquoise et de falaises claires bordées de pins. Ce paysage évoque des rivages lointains, tout en restant profondément breton. La descente vers la crique est interdite à cause de l’érosion : on l’admire depuis le sentier côtier, au départ de Saint-Hernot. Restez sur les chemins balisés, à distance du bord, et profitez des panoramas.",
  'gorges_du_fier':
  "Près d’Annecy, à Lovagny, le Fier a creusé un défilé étroit et profond dans la roche calcaire. Une passerelle accrochée à la paroi permet d’avancer à plusieurs dizaines de mètres au-dessus de l’eau, entre marmites de géants et végétation suspendue. La visite se termine près de la « Mer des Rochers », un chaos sculpté par le courant. Fraîche et facile, la promenade plaît aux familles, hors périodes de crue.",
  'cascades_des_tufs':
  "Aux Planches-près-Arbois, dans le Jura, la Cascade des Tufs glisse sur des gradins arrondis couverts de mousse. Le calcaire dissous dans l’eau se dépose peu à peu et construit ces roches appelées tufs. L’ensemble se niche au fond d’une reculée, grand cirque de falaises typique de la région, près de la source de la Cuisance. Le lieu est fragile : admirez-le sans marcher sur les vasques ni les concrétions.",
  'meandre_de_queuille':
  "Dans les Combrailles, en Auvergne, la Sioule décrit une large boucle autour d’une presqu’île boisée. Depuis le belvédère du Paradis, à Queuille, ce ruban d’eau sombre enlaçant la forêt évoque les grands paysages canadiens. La scène change avec les saisons : verts profonds en été, ors et roux en automne, nappes de brume au petit matin. Des sentiers descendent vers la rivière ; la remontée demande un peu d’effort.",
  'lac_de_lorceyrette':
  "Au-dessus de Villar-Saint-Pancrace, près de Briançon, le lac de l’Orceyrette repose dans un vallon entouré de mélèzes et de sommets. Ses eaux calmes reflètent les pentes, et les prairies invitent à la pause. Le site sert de point de départ à plusieurs randonnées, et une promenade facile permet d’en faire le tour. En automne, les mélèzes deviennent dorés. La route d’accès est étroite et peut être fermée quand la neige arrive.",
  'lac_d_allos':
  "Dans le parc national du Mercantour, le lac d’Allos est réputé comme le plus grand lac naturel d’altitude d’Europe. Installé à plus de deux mille mètres, il occupe un cirque dominé par de hauts sommets. Ses eaux bleues changent avec le ciel, et les marmottes se montrent souvent dans les prairies. Depuis le parking du Laus, un sentier accessible mène à la rive. La baignade et les chiens y sont interdits.",
  'plateau_des_1000_etangs':
  "Au sud des Vosges, en Haute-Saône, le plateau des Mille Étangs est une mosaïque d’eaux, de tourbières, de prairies et de forêts. Les glaciers ont laissé des creux que les habitants ont aménagés au fil des générations. Brumes matinales, reflets et nénuphars lui donnent un air de petite Finlande. On le parcourt à pied, à vélo ou par la route. Beaucoup d’étangs sont privés : restez sur les itinéraires balisés.",
  'buttes_chaumont':
  "Dans l’est de Paris, le parc des Buttes-Chaumont a transformé d’anciennes carrières en paysage romantique. Un lac entoure une île rocheuse surmontée du temple de la Sibylle, d’où la vue porte vers Montmartre. Grotte, cascade, passerelle suspendue et grandes pelouses en pente multiplient les découvertes. Les arbres remarquables et les allées sinueuses font oublier la ville. C’est un lieu très apprécié pour pique-niquer, courir ou contempler le soir.",
  'palais_ideal':
  "À Hauterives, dans la Drôme, le facteur Ferdinand Cheval a bâti seul un monument sorti de ses rêves, à partir de pierres ramassées pendant ses tournées. Géants, animaux, temples, coquillages et inscriptions couvrent les façades, mêlant des influences venues du monde entier. Longtemps jugée folle, son œuvre est aujourd’hui classée monument historique et a fasciné les surréalistes. Chaque recoin révèle un détail nouveau : prenez le temps d’en faire plusieurs fois le tour.",
  'parc_monceau':
  "Au cœur d’un quartier élégant de Paris, le parc Monceau mêle pelouses, allées courbes et fantaisies d’architecture. On y découvre une colonnade au bord d’un bassin, une petite pyramide, un pont d’inspiration italienne et la rotonde qui marque l’une des entrées. Grands arbres, massifs fleuris et statues d’écrivains et de musiciens invitent à la flânerie. Entouré de beaux hôtels particuliers, ce jardin offre une parenthèse calme, idéale pour lire.",
  'foret_fontainebleau':
  "Vaste massif au sud-est de Paris, la forêt de Fontainebleau alterne chênes, hêtres, pins, landes et étonnants chaos de grès sur du sable blanc. Les grimpeurs viennent du monde entier pour ses blocs, tandis que les marcheurs suivent les sentiers balisés des gorges de Franchard ou d’Apremont. Les peintres de Barbizon y ont trouvé une grande source d’inspiration. Le château de Fontainebleau, tout proche, complète agréablement la journée.",
  'chemin_des_cimes':
  "En Alsace, dans les Vosges du Nord, le Chemin des Cimes propose une promenade sur passerelle à hauteur de la canopée. La montée douce permet d’observer les arbres sous un angle inhabituel, avec des stations pédagogiques et des passages ludiques. Au bout, une haute tour offre un vaste panorama sur la forêt et, par temps clair, sur la plaine du Rhin. Le parcours convient aux familles ; vérifiez les horaires avant de venir.",
  'mont_saint_michel':
  "Entre Normandie et Bretagne, le Mont Saint-Michel surgit d’une baie immense, couronné par son abbaye dédiée à l’archange. Remparts, ruelles en pente et escaliers mènent au cloître suspendu et à l’église abbatiale. La baie connaît des marées parmi les plus fortes d’Europe, qui transforment sans cesse le paysage. La traversée à pied doit se faire avec un guide, à cause des sables mouvants. Venez tôt ou en soirée.",
  'foret_de_broceliande':
  "Associée à la forêt de Paimpont, en Bretagne, Brocéliande est le royaume des légendes arthuriennes. On y cherche le tombeau de Merlin, la fontaine de Barenton et le Val sans Retour, domaine de la fée Morgane. L’Arbre d’or, les landes violettes, les étangs et les vieux chênes entretiennent le mystère. Une partie du massif est privée : suivez les sentiers autorisés ou laissez un conteur vous guider.",
  'gouffre_de_padirac':
  "Dans le Lot, le gouffre de Padirac ouvre un immense puits dans le causse. Ascenseurs et escaliers conduisent sous terre jusqu’à une rivière, que l’on parcourt en barque avec un batelier. La visite continue à pied parmi les lacs suspendus, la Grande Pendeloque et la salle du Grand Dôme, à la voûte vertigineuse. La température reste fraîche toute l’année : prévoyez un vêtement chaud et pensez à réserver en haute saison.",
  'puy_de_dome':
  "Point culminant de la chaîne des Puys, le puy de Dôme veille sur Clermont-Ferrand. Ce volcan endormi fait partie d’un alignement inscrit au patrimoine mondial de l’UNESCO. On atteint son sommet à pied par le chemin des Muletiers ou à bord du train à crémaillère. Là-haut se trouvent les vestiges du temple de Mercure et un panorama sur les cratères voisins. Le vent peut surprendre, même en été.",
  'pont_du_gard':
  "Dans le Gard, ce pont-aqueduc romain enjambe le Gardon avec trois étages d’arches. Il faisait partie de l’ouvrage qui conduisait l’eau de la région d’Uzès jusqu’à Nîmes, grâce à une pente extraordinairement faible et précise. Ses énormes blocs de pierre blonde témoignent du savoir-faire des bâtisseurs. Un musée, des sentiers dans la garrigue et les berges de la rivière permettent d’y passer la journée, surtout aux beaux jours.",
  'marais_d_aigues_mortes':
  "Au pied des remparts d’Aigues-Mortes, en Camargue gardoise, les salins dessinent de grands bassins géométriques. Certains prennent une étonnante couleur rose, due à une microalgue et à de petits organismes qui aiment l’eau très salée. Des montagnes de sel blanc contrastent avec ces miroirs, fréquentés par les flamants. La visite se fait à pied, à vélo ou en petit train. Les couleurs sont souvent les plus vives en été.",
  'etretat':
  "Sur la côte d’Albâtre, en Normandie, Étretat est célèbre pour ses falaises de craie blanche percées d’arches. La porte d’Aval, l’Aiguille et la porte d’Amont encadrent une plage de galets. Des sentiers grimpent de chaque côté vers des points de vue qui ont inspiré les peintres, dont Monet. Les falaises s’effondrent parfois : restez éloigné du bord, surveillez la marée et laissez les galets sur place.",
  'calanque_de_sugiton':
  "Au sud de Marseille, près du campus de Luminy, la calanque de Sugiton abrite une eau turquoise au pied de hautes falaises blanches, face au rocher du Torpilleur. La descente traverse les pins et la roche calcaire, puis la remontée réclame de l’énergie. En été, l’accès peut nécessiter une réservation et le massif fermer en cas de risque d’incendie. Emportez beaucoup d’eau, de bonnes chaussures et remportez vos déchets.",
  'calanques_de_cassis':
  "Depuis le port coloré de Cassis, les calanques de Port-Miou, Port-Pin et En-Vau entaillent le calcaire blanc. La première accueille des bateaux, la deuxième une petite plage ombragée de pins, la troisième un décor grandiose de parois plongeant dans une eau claire. On les découvre à pied, en bateau ou en kayak. Les sentiers sont caillouteux et parfois raides ; renseignez-vous sur les fermetures estivales avant de partir.",
  'calanques_de_piana':
  "Sur la côte ouest de la Corse, entre Piana et Porto, les Calanche dressent des rochers de granit rouge aux formes fantastiques au-dessus du golfe. Têtes, animaux et arches se devinent au fil de la route sinueuse, dont le célèbre rocher en forme de cœur. Plusieurs sentiers offrent des points de vue, comme celui du Château Fort. Au coucher du soleil, la pierre s’embrase et contraste avec le bleu profond de la mer.",
  'dragon_des_marees':
  "Sur la plage de Mindin, à Saint-Brevin-les-Pins, là où l’estuaire de la Loire rejoint l’océan, un immense squelette semble surgir des flots. Cette sculpture en aluminium de l’artiste Huang Yong Ping, appelée « Serpent d’océan », déroule ses vertèbres sur plus de cent vingt mètres, jusqu’à une gueule grande ouverte. Son ondulation répond à la courbe du pont de Saint-Nazaire, visible en face. À marée haute, seuls la tête et le haut du dos émergent. À marée basse, la créature se découvre et l’on peut l’approcher à pied. Lumière, vase et coquillages la transforment sans cesse.",
  'chateau_du_haut_koenigsbourg':
  "Perché sur un éperon rocheux des Vosges, le Haut-Kœnigsbourg domine la plaine d’Alsace. Cette forteresse de grès rose surveillait les routes du vin, du blé et du sel. Longtemps restée en ruine, elle a été relevée à la demande de l’empereur Guillaume II par l’architecte Bodo Ebhardt. Pont-levis, cour intérieure, salles meublées, collection d’armes et grand bastion font revivre la vie d’une place forte. Par temps clair, la vue porte jusqu’à la Forêt-Noire et parfois jusqu’aux Alpes.",
  'chateau_de_chantilly':
  "Entouré de ses douves et posé sur l’eau, le domaine de Chantilly doit beaucoup au duc d’Aumale, grand collectionneur, qui l’a légué à l’Institut de France. Son musée Condé conserve une remarquable collection de peintures anciennes, avec des œuvres de Raphaël, ainsi qu’une bibliothèque précieuse. Le parc associe les jardins à la française dessinés par Le Nôtre, un jardin anglais et un hameau champêtre. Les Grandes Écuries, majestueuses, abritent le musée du Cheval et accueillent des spectacles équestres.",
  'chateau_de_pierrefonds':
  "En lisière de la forêt de Compiègne, Pierrefonds dresse ses tours, ses mâchicoulis et ses toitures au-dessus du village. La forteresse, démantelée et tombée en ruine, a été reconstruite par Viollet-le-Duc à la demande de Napoléon III. L’architecte y a mêlé rigueur médiévale et imagination : cour d’honneur ornée, salle des Preuses, bestiaire sculpté et chemin de ronde. Son allure de château de légende en fait un décor apprécié des tournages et des familles.",
  'chateau_de_marcilly':
  "Le château de Marcilly est une demeure élégante, au cœur d’un paysage de campagne paisible. Ses façades, ses toitures et son environnement de verdure composent un tableau harmonieux, loin de l’agitation des grands sites. C’est une halte pour les amateurs de vieilles pierres, de calme et de photographie. Avant de vous y rendre, renseignez-vous sur les conditions d’accès, car les demeures de ce type ne sont pas toujours ouvertes au public.",
  'chateau_de_menthon_saint_bernard':
  "Dressé sur une hauteur au-dessus du lac d’Annecy, le château de Menthon-Saint-Bernard semble sorti d’un conte avec ses tourelles et ses toits pointus. La même famille l’occupe depuis de très nombreuses générations, et la tradition y fait naître saint Bernard, fondateur des hospices des cols alpins. La visite conduit à travers des salons meublés, une riche bibliothèque et de vieilles cuisines. Depuis les terrasses, la vue sur le lac et les montagnes est superbe.",
  'chateau_de_duingt':
  "Installé sur une petite presqu’île boisée qui s’avance dans le lac d’Annecy, le château de Duingt, aussi appelé Châteauvieux, forme l’une des images les plus romantiques de la région. Sa tour et ses murs clairs se reflètent dans une eau aux teintes turquoise, face aux montagnes. Propriété privée, il s’admire depuis l’extérieur : depuis les rives, le village de Duingt, la voie verte ou un bateau. La lumière du matin et du soir le met particulièrement en valeur.",
  'chateau_de_foix':
  "Posé sur un rocher qui domine la ville, le château de Foix se reconnaît à ses trois tours, deux carrées et une ronde. Résidence des puissants comtes de Foix, dont le célèbre Gaston Fébus, il a ensuite servi de garnison puis de prison. Aujourd’hui, des salles reconstituées, des animations et des démonstrations d’armes anciennes racontent la vie de cette époque. La montée est un peu raide, mais le panorama sur les toits, l’Ariège et les Pyrénées récompense l’effort.",
  'chateau_de_vincennes':
  "Aux portes de Paris, le château de Vincennes est une véritable cité fortifiée, ancienne résidence des rois de France. Son donjon, haut d’une cinquantaine de mètres, compte parmi les plus élevés d’Europe. Le roi Charles V a fait de l’ensemble un lieu de pouvoir entouré d’une vaste enceinte. La Sainte-Chapelle, aux voûtes élancées et aux beaux vitraux, fait face au donjon. Devenu ensuite prison puis site militaire, le monument raconte plusieurs vies, à quelques pas du bois de Vincennes.",
  'eglise_saint_joseph_du_havre':
  "Au cœur du Havre reconstruit après les destructions de la guerre, l’église Saint-Joseph s’élève comme un phare de béton. Imaginée par Auguste Perret et son atelier, elle est surmontée d’une tour-lanterne octogonale d’environ cent sept mètres, visible depuis la mer. À l’intérieur, des milliers de verres colorés composés par Marguerite Huré transforment la lumière au fil des heures. L’autel, placé au centre sous la tour, invite à lever les yeux vers ce puits de couleurs.",
  'pic_du_canigou':
  "Montagne emblématique du pays catalan, le Canigou domine les Pyrénées-Orientales et se voit de très loin, depuis la plaine du Roussillon jusqu’à la mer. À la Saint-Jean, une flamme venue de son sommet sert à allumer les feux des villages. On l’approche par des pistes et des sentiers, notamment depuis le refuge des Cortalets ou celui de Mariailles. L’ascension demande de bonnes chaussures, une météo favorable et de l’endurance, mais offre un panorama immense.",
  'cote_de_granit_rose':
  "Autour de Perros-Guirec, Ploumanac’h et Trégastel, la côte bretonne se couvre d’énormes blocs de granit rose. La mer, le vent et la pluie les ont arrondis, fendus et empilés en formes étonnantes, auxquelles l’imagination donne des noms d’animaux ou d’objets. Le sentier des douaniers serpente entre criques, landes et chaos rocheux jusqu’au phare de Ploumanac’h. Au coucher du soleil, la pierre prend des tons chauds qui contrastent avec le bleu de l’eau.",
  'massif_de_l_esterel':
  "Entre Saint-Raphaël et Mandelieu, le massif de l’Estérel plonge ses roches rouges d’origine volcanique dans le bleu de la Méditerranée. La route de la corniche d’Or enchaîne calanques, pointes et petites plages. Dans l’intérieur, les sentiers traversent le maquis, les chênes-lièges et les pins, vers le pic de l’Ours ou le mont Vinaigre. En période de chaleur et de vent, l’accès peut être limité à cause du risque d’incendie : renseignez-vous avant de partir.",
  'montagne_sainte_victoire':
  "Longue muraille de calcaire clair à l’est d’Aix-en-Provence, la Sainte-Victoire a inspiré à Cézanne une série de tableaux célèbres. Sa silhouette change de couleur selon l’heure, passant du blanc éclatant au rose et au bleuté. Les randonneurs montent vers la Croix de Provence et le prieuré, ou font le tour par le barrage de Bimont. Les sentiers sont rocailleux et exposés : prévoyez eau, chaussures solides et vérifiez les restrictions estivales liées aux incendies.",
  'aiguilles_de_bavella':
  "En Corse-du-Sud, au col de Bavella, de grandes pointes de granit se dressent au-dessus des pins laricio tordus par le vent. Leurs teintes passent du gris à l’orangé selon la lumière. Près du col, la statue de Notre-Dame-des-Neiges veille sur les visiteurs. Plusieurs itinéraires partent de là, comme la balade vers le Trou de la Bombe ou la variante alpine du GR20, réservée aux marcheurs aguerris. Les vasques des environs complètent la découverte.",
  'terrils_jumeaux_haillicourt':
  "À Haillicourt, deux cônes sombres rappellent le passé minier du Nord et du Pas-de-Calais. Formés par les roches remontées avec le charbon, ces terrils font partie du paysage du bassin minier inscrit au patrimoine mondial de l’UNESCO. La nature y a repris ses droits, et l’un des versants accueille même une vigne qui donne un vin blanc surnommé « Charbonnay ». La montée offre une large vue sur les villes, les champs et les autres terrils des alentours.",
  'roche_verre_bouteille_dos_dane':
  "Depuis le hameau de Dos-d’Âne, sur les hauteurs de La Possession, un sentier mène à la Roche Verre Bouteille, balcon naturel sur le cirque de Mafate. Face à vous se découpent des remparts immenses, des ravines profondes, la rivière des Galets et les îlets isolés, sans accès par la route. La vue est généralement plus dégagée tôt le matin, avant l’arrivée des nuages. Le parcours comporte des passages raides et proches du vide : soyez prudent.",
  'anse_castalia_anse_bertrand':
  "Au nord de la Grande-Terre, sur la commune d’Anse-Bertrand, l’anse Castalia se cache entre des falaises calcaires et une végétation sèche battue par les alizés. Son sable clair et son eau lumineuse composent un décor sauvage, loin des grandes plages aménagées. C’est un lieu agréable pour contempler la mer, pique-niquer et photographier la côte. La houle et les courants peuvent être forts : observez la mer avant toute baignade et n’oubliez pas l’eau potable.",
  'anse_a_la_fontaine_capesterre':
  "Sur la côte au vent de la Basse-Terre, à Capesterre-Belle-Eau, l’anse à la Fontaine offre une atmosphère discrète, entre cocotiers, végétation généreuse et océan Atlantique. On y vient pour le calme, l’ombre et le bruit des vagues plus que pour les grandes installations. La commune, réputée pour ses bananeraies, ses rivières et ses chutes, permet de prolonger la sortie. Renseignez-vous sur les conditions de baignade, car la mer peut être agitée.",
  'gorges_du_tarn':
  "Entre les causses Méjean et de Sauveterre, le Tarn a creusé un long canyon bordé de hautes falaises calcaires. La route relie des villages de caractère comme Sainte-Énimie et La Malène, tandis que les canoës glissent entre plages de galets et passages resserrés comme les Détroits. Depuis le Point Sublime, on embrasse les méandres de la rivière. Vautours dans le ciel, hameaux de pierre et sentiers en balcon font de ce site un grand terrain de découverte.",
  'canyon_riviere_moustique_petit_bourg':
  "Dans la forêt humide de Petit-Bourg, la rivière Moustique dévale entre rochers, fougères et grands arbres. Son lit forme des toboggans naturels, des petits sauts et des bassins d’eau fraîche, appréciés pour le canyoning. L’ambiance est verte et intense, avec le chant des oiseaux et des grenouilles. Il est fortement conseillé de partir avec un guide qualifié : après la pluie, même tombée en amont, le niveau de l’eau peut monter très vite.",
  'sillans_la_cascade':
  "Dans le Haut-Var, près du village provençal de Sillans, la Bresque se jette d’une falaise de tuf d’une quarantaine de mètres dans un bassin aux reflets turquoise. Un sentier ombragé conduit du village jusqu’au belvédère, entre végétation et vieilles restanques. Le site est fragile et des risques d’éboulement existent : la baignade et l’accès au pied de la chute sont réglementés, il faut donc respecter la signalisation. Les ruelles du village prolongent joliment la promenade.",
  'cascades_du_herisson':
  "Au cœur du Jura, la rivière du Hérisson descend en une succession de chutes, de gradins de calcaire et de vasques aux tons turquoise. Un sentier les relie, avec notamment l’Éventail, en larges marches d’eau, et le Grand Saut, qui tombe d’un seul jet. La Maison des Cascades aide à comprendre la formation du site. Le spectacle est plus puissant après des pluies ; en été sec, le débit peut être très faible. Les passages humides sont glissants.",
  'lac_d_annecy':
  "Entouré de montagnes, le lac d’Annecy est réputé pour la clarté de son eau, fruit d’un important effort de protection. On en fait le tour à vélo sur la voie verte et la route, on s’y baigne, on y navigue ou l’on survole ses rives en parapente depuis le col de la Forclaz. La vieille ville d’Annecy, avec ses canaux et le palais de l’Isle, et les villages de Talloires et Duingt offrent de belles étapes.",
  'region_des_4_lacs':
  "Dans le Jura, le belvédère des Quatre Lacs réunit dans un même regard les lacs d’Ilay, de Narlay, du Petit Maclu et du Grand Maclu. Nichés entre forêts, prairies et barres rocheuses, ils changent de couleur avec le ciel et les saisons. Des sentiers parcourent les environs, vers le pic de l’Aigle ou les cascades du Hérisson toutes proches. L’automne, avec ses feuillages dorés, et les matins de brume sont particulièrement photogéniques.",
  'lac_de_capitello':
  "Au fond de la vallée de la Restonica, près de Corte, le lac de Capitello repose dans un cirque de granit creusé par d’anciens glaciers. Son eau sombre et bleutée contraste avec les parois abruptes et les névés qui persistent parfois tard dans la saison. On l’atteint par une randonnée depuis les bergeries de Grotelle, en passant par le lac de Melo. Le sentier comporte des passages rocheux équipés : prévoyez de bonnes chaussures et surveillez la météo.",
  'foret_des_volcans_montagne_pelee':
  "Sur les flancs de la montagne Pelée, au nord de la Martinique, une forêt tropicale dense s’élève vers un sommet souvent coiffé de nuages. Fougères arborescentes, mousses, lianes et orchidées profitent de l’humidité, puis la végétation devient plus basse en altitude. Le volcan, dont l’éruption a détruit la ville de Saint-Pierre, reste surveillé. Les sentiers, comme celui de l’Aileron, peuvent être boueux et ventés : partez tôt, bien équipé et informez-vous sur les accès.",
  'foret_des_makes':
  "Sur les hauteurs de Saint-Louis, à La Réunion, la forêt des Makes offre fraîcheur, grands arbres et sentiers paisibles. La route sinueuse mène au belvédère de la Fenêtre des Makes, qui s’ouvre sur le cirque de Cilaos et ses remparts, avec le piton des Neiges en toile de fond. L’aire forestière se prête au pique-nique, très apprécié des familles. Le ciel nocturne, peu pollué par les lumières, attire aussi les amateurs d’étoiles à l’observatoire voisin.",
  'parc_grandes_fougeres_farino':
  "À Farino, dans la chaîne centrale de la Grande Terre, le parc des Grandes Fougères protège une forêt humide où les fougères arborescentes déploient leurs larges couronnes. Des sentiers balisés de différentes longueurs traversent cet univers vert, entre ruisseaux, palmiers et grands arbres. Avec un peu de patience et de discrétion, on peut entendre ou apercevoir le notou, grand pigeon calédonien, et parfois le cagou. Des chaussures adaptées à la boue sont recommandées.",
  'camargue':
  "Entre les bras du Rhône et la Méditerranée, la Camargue étend ses étangs, ses marais, ses rizières et ses salins. Les flamants roses y côtoient de nombreux oiseaux, les chevaux blancs et les taureaux élevés par les manadiers et leurs gardians. Le parc ornithologique du Pont-de-Gau, les Saintes-Maries-de-la-Mer et la digue à la mer sont de belles portes d’entrée. À pied, à vélo ou à cheval, on découvre des horizons immenses et une nature fragile.",
  'reserve_de_scandola':
  "Sur la côte ouest de la Corse, la réserve de Scandola dresse ses falaises volcaniques rouges au-dessus d’une eau très claire. Grottes, orgues rocheuses, aiguilles et îlots abritent une faune précieuse, dont le balbuzard pêcheur, et des fonds marins riches. Le site, inscrit à l’UNESCO avec le golfe de Porto, se découvre uniquement depuis la mer, en bateau, souvent au départ de Porto, Calvi ou Galéria. Les règles de protection y sont strictes.",
  'pont_d_arc':
  "À l’entrée des gorges de l’Ardèche, le Pont d’Arc forme une arche naturelle monumentale, large d’une soixantaine de mètres, sous laquelle passe la rivière. L’eau a percé peu à peu la paroi calcaire pour abandonner son ancien méandre. En canoë, à la nage aux beaux jours ou depuis le belvédère routier, le spectacle reste saisissant. Tout près, la grotte Chauvet 2 restitue les remarquables peintures préhistoriques d’une cavité voisine.",
  'puits_tournants_frechencourt':
  "À Fréchencourt, dans la vallée de l’Hallue, en Picardie, les Puits Tournants sont une curiosité liée à l’eau. Dans un cadre humide et verdoyant, des sources alimentent des bassins où la surface paraît animée de mouvements circulaires, ce qui a nourri la curiosité et les récits locaux. La visite est une promenade tranquille, à faire avec attention : les berges peuvent être meubles et les milieux humides sont sensibles. Restez sur les accès autorisés.",
  'hottee_du_diable_coincy':
  "Près de Coincy, dans l’Aisne, la Hottée du Diable rassemble d’étranges blocs de grès posés sur une lande sableuse. L’érosion leur a donné des formes d’animaux ou de géants. La légende raconte que le diable aurait renversé là le contenu de sa hotte. Ce décor a marqué Camille et Paul Claudel, qui ont grandi dans la région. Les sentiers permettent de flâner entre pins, bruyères et rochers, dans une ambiance mystérieuse, surtout par temps de brume.",
  'trou_de_bone_mare':
  "Sur l’île de Maré, aux Loyauté, le Trou de Bone est une cavité naturelle ouverte dans l’ancien récif de corail. Au fond, une eau limpide dessine un bassin aux nuances bleues et vertes, entouré de parois rocheuses et de végétation. Le lieu illustre la façon dont l’eau creuse ce calcaire. Les terres de l’île relèvent souvent du droit coutumier : demandez l’autorisation sur place, suivez les indications des habitants et respectez le site.",
};

// ===========================================================================
//  PAGE DE DESTINATION GÉNÉRIQUE
//  Utilisée pour tout lieu qui n'a pas (encore) sa propre page sur mesure :
//  affiche l'image, le nom et la description du lieu dans le même langage
//  visuel que le reste de l'application.
// ===========================================================================
class _GenericDestinationPage extends StatelessWidget {
  final String name;
  final String desc;
  final String image;
  final Color themeColor;
  final String languageCode;

  const _GenericDestinationPage({
    required this.name,
    required this.desc,
    required this.image,
    required this.themeColor,
    required this.languageCode,
  });

  @override
  Widget build(BuildContext context) {
    final bool rtl = languageCode == 'ar';
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: ModernTheme.background,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 320,
              pinned: false,
              backgroundColor: ModernTheme.background,
              iconTheme: const IconThemeData(color: ModernTheme.textLight),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: ModernTheme.surfaceCard,
                        child: const Icon(
                          Icons.image_not_supported_rounded,
                          size: 56,
                          color: ModernTheme.textMuted,
                        ),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            ModernTheme.background.withOpacity(0.95),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LuxText(
                      luxClean(name),
                      style: luxDisplay(28, color: ModernTheme.textLight, rtl: rtl),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: ModernTheme.surfaceCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: themeColor.withOpacity(0.35)),
                      ),
                      child: LuxText(
                        desc,
                        style: TextStyle(
                          color: ModernTheme.textMuted,
                          fontSize: 15.5,
                          height: 1.5,
                        ),
                        textAlign: rtl ? TextAlign.right : TextAlign.left,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  TEXTES (FR / EN / AR)
// ---------------------------------------------------------------------------
class LabText {
  LabText._();

  static String t(String lang, String key) {
    final List<String>? v = _s[key];
    if (v == null) return key;
    final int i = lang == 'en' ? 1 : (lang == 'ar' ? 2 : 0);
    return v[i];
  }

  static const Map<String, List<String>> _s = {
    // Hub
    'kmUnit': ['km', 'km', 'كم'],
    'labTitle': ['Atelier Voyage', 'Travel Lab', 'ورشة السفر'],
    'labSub': ['44 fonctionnalités pour explorer autrement', '44 features to explore differently', '44 ميزة لاستكشاف مختلف'],
    'seeAll': ['Tout voir', 'See all', 'عرض الكل'],
    'close': ['Fermer', 'Close', 'إغلاق'],
    'tool_roulette': ['Surprends-moi', 'Surprise me', 'فاجئني'],
    'tool_roulette_d': ['Laisse le hasard choisir ton prochain lieu.', 'Let chance pick your next place.', 'دع الحظ يختار وجهتك القادمة.'],
    'tool_mood': ['Humeur du jour', 'Mood match', 'مزاج اليوم'],
    'tool_mood_d': ['Dis comment tu te sens, on trouve le lieu idéal.', 'Tell us how you feel, we find the right place.', 'أخبرنا بمزاجك وسنجد المكان المناسب.'],
    'tool_quiz': ['Devine le lieu', 'Guess the place', 'خمّن المكان'],
    'tool_quiz_d': ['Retrouve le lieu à partir de sa description.', 'Find the place from its description.', 'اعرف المكان من وصفه.'],
    'tool_passport': ['Passeport & tampons', 'Passport & stamps', 'جواز السفر والأختام'],
    'tool_passport_d': ['Un tampon pour chaque lieu visité.', 'A stamp for every place you visit.', 'ختم لكل مكان تزوره.'],
    'tool_notes': ['Carnet de voyage', 'Travel notebook', 'دفتر الرحلة'],
    'tool_notes_d': ['Tes notes personnelles, lieu par lieu.', 'Your personal notes, place by place.', 'ملاحظاتك الشخصية لكل مكان.'],
    'tool_planner': ['Itinéraire', 'Trip planner', 'مخطط الرحلة'],
    'tool_planner_d': ['Ordonne tes étapes et estime la durée.', 'Order your stops and estimate the duration.', 'رتّب محطاتك وقدّر المدة.'],
    'tool_compare': ['Comparateur', 'Compare', 'مقارنة'],
    'tool_compare_d': ['Deux lieux face à face.', 'Two places side by side.', 'مكانان وجهًا لوجه.'],
    'tool_countdown': ['Compte à rebours', 'Countdown', 'العد التنازلي'],
    'tool_countdown_d': ['Combien de jours avant le départ ?', 'How many days until you leave ?', 'كم يوم تبقّى للمغادرة ؟'],
    'tool_packing': ['Valise intelligente', 'Smart packing', 'حقيبة ذكية'],
    'tool_packing_d': ['Une checklist adaptée à tes lieux.', 'A checklist tailored to your places.', 'قائمة مناسبة لأماكنك.'],
    'tool_streak': ['Série & lieu du jour', 'Streak & daily pick', 'السلسلة ومكان اليوم'],
    'tool_streak_d': ['Ta série de jours et une idée par jour.', 'Your daily streak and one idea a day.', 'سلسلة أيامك وفكرة كل يوم.'],
    'tool_export': ['Partager mon voyage', 'Share my trip', 'شارك رحلتي'],
    'tool_export_d': ['Un texte prêt à envoyer à tes proches.', 'A ready-to-send text for your friends.', 'نص جاهز للإرسال لأحبائك.'],
    // Recherche
    'recent': ['Recherches récentes', 'Recent searches', 'عمليات البحث الأخيرة'],
    'clear': ['Effacer', 'Clear', 'مسح'],

    // Affichage, recherche et filtres — toutes les options sont traduites.
    'zen': ['Mode Zen', 'Zen mode', 'الوضع الهادئ'],
    'zenDesc': ['Masque les éléments secondaires pour une exploration plus calme.', 'Hide secondary elements for a calmer browsing experience.', 'إخفاء العناصر الثانوية لتجربة تصفح أكثر هدوءًا.'],
    'fuzzy': ['Recherche tolérante', 'Fuzzy search', 'بحث مرن'],
    'fuzzyDesc': ['Retrouve un lieu même si le nom est écrit approximativement.', 'Find a place even when its name is typed approximately.', 'اعثر على المكان حتى عند كتابة اسمه بشكل تقريبي.'],
    'sortLabel': ['Trier les lieux', 'Sort places', 'ترتيب الأماكن'],
    'layoutLabel': ['Présentation', 'Display layout', 'طريقة العرض'],
    'layoutBento': ['Mosaïque', 'Bento layout', 'عرض فسيفسائي'],
    'layoutList': ['Liste', 'List', 'قائمة'],
    'layoutGrid': ['Grille', 'Grid', 'شبكة'],
    'seasonLabel': ['Période de visite', 'Best season', 'موسم الزيارة'],
    'filterAny': ['Toutes', 'Any', 'الكل'],
    'nowSeason': ['En ce moment', 'Current season', 'الموسم الحالي'],
    'effortLabel': ['Niveau d’effort', 'Effort level', 'مستوى الجهد'],
    'effort1': ['Facile', 'Easy', 'سهل'],
    'effort2': ['Modéré', 'Moderate', 'متوسط'],
    'effort3': ['Sportif', 'Strenuous', 'شاق'],
    'durationLabel': ['Durée de visite', 'Visit duration', 'مدة الزيارة'],
    'dur1': ['Jusqu’à 2 h', 'Up to 2 hours', 'حتى ساعتين'],
    'dur2': ['De 2 à 4 h', '2 to 4 hours', 'من ساعتين إلى 4 ساعات'],
    'dur3': ['Plus de 4 h', 'More than 4 hours', 'أكثر من 4 ساعات'],
    'resetFilters': ['Réinitialiser les filtres', 'Reset filters', 'إعادة ضبط عوامل التصفية'],

    // Menu rapide
    'visited': ['Visité', 'Visited', 'تمت الزيارة'],
    'markVisited': ['Marquer comme visité', 'Mark as visited', 'تحديد كمزار'],
    'unmarkVisited': ['Retirer « visité »', 'Remove “visited”', 'إلغاء «تمت الزيارة»'],
    'qOpen': ['Ouvrir la fiche', 'Open the page', 'فتح الصفحة'],
    'addToTrip': ['Ajouter à l’itinéraire', 'Add to itinerary', 'إضافة إلى المسار'],
    'removeFromTrip': ['Retirer de l’itinéraire', 'Remove from itinerary', 'إزالة من المسار'],
    'addNote': ['Ajouter une note', 'Add a note', 'إضافة ملاحظة'],
    'editNote': ['Modifier la note', 'Edit the note', 'تعديل الملاحظة'],

    // Roulette / humeur
    'spin': ['Lancer la roulette', 'Spin the wheel', 'شغّل العجلة'],
    'spinAgain': ['Relancer', 'Spin again', 'أعد التدوير'],
    'discoverPlace': ['Découvrir ce lieu', 'Discover this place', 'اكتشف هذا المكان'],
    'clickToDiscover': ['Cliquez pour découvrir', 'Tap to discover', 'اضغط لاكتشاف المكان'],
    'moodQ': ['Comment te sens-tu aujourd’hui ?', 'How do you feel today ?', 'كيف تشعر اليوم ؟'],
    'moodFor': ['Pour toi', 'For you', 'مقترحات لك'],
    'mood_calm': ['Zen', 'Calm', 'هادئ'],
    'mood_adventure': ['Aventure', 'Adventure', 'مغامرة'],
    'mood_romance': ['Romantique', 'Romantic', 'رومانسي'],
    'mood_mystery': ['Mystère', 'Mystery', 'غموض'],
    'mood_family': ['En famille', 'Family', 'عائلي'],

    // Quiz
    'quizQ': ['De quel lieu parle-t-on ?', 'Which place is this ?', 'عن أي مكان نتحدث ؟'],
    'quizQuestion': ['Question', 'Question', 'سؤال'],
    'quizScore': ['Score', 'Score', 'النتيجة'],
    'quizBest': ['Meilleur score', 'Best score', 'أفضل نتيجة'],
    'quizDone': ['Terminé !', 'Finished !', 'انتهى !'],
    'quizReplay': ['Rejouer', 'Play again', 'العب مجددًا'],
    'next': ['Suivant', 'Next', 'التالي'],
    'finish': ['Terminer', 'Finish', 'إنهاء'],

    // Passeport
    'passportHint': ['Touche un tampon pour marquer un lieu comme visité.', 'Tap a stamp to mark a place as visited.', 'المس الختم لتحديد المكان كمزار.'],
    'rank0': ['Voyageur curieux', 'Curious traveler', 'مسافر فضولي'],
    'rank1': ['Explorateur', 'Explorer', 'مستكشف'],
    'rank2': ['Globe-trotter', 'Globe-trotter', 'جوّاب آفاق'],
    'rank3': ['Légende de France', 'Legend of France', 'أسطورة فرنسا'],

    // Notes
    'notesEmpty': ['Aucune note pour l’instant. Appui long sur un lieu pour en ajouter une.', 'No notes yet. Long-press a place to add one.', 'لا توجد ملاحظات بعد. اضغط مطولًا على مكان لإضافة واحدة.'],
    'noteHint': ['Écris tes impressions, conseils, horaires', 'Write your impressions, tips, opening hours', 'اكتب انطباعاتك ونصائحك ومواعيدك'],
    'addNoteBtn': ['Nouvelle note', 'New note', 'ملاحظة جديدة'],
    'save': ['Enregistrer', 'Save', 'حفظ'],
    'cancel': ['Annuler', 'Cancel', 'إلغاء'],
    'delete': ['Supprimer', 'Delete', 'حذف'],

    // Itinéraire
    'plannerEmpty': ['Ajoute des lieux avec un appui long ou avec les boutons ci-dessous.', 'Add places with a long press or with the buttons below.', 'أضف أماكن بالضغط المطوّل أو بالأزرار أدناه.'],
    'addPlace': ['Ajouter un lieu', 'Add a place', 'إضافة مكان'],
    'addFavs': ['Ajouter mes favoris', 'Add my favorites', 'إضافة مفضلتي'],
    'clearAll': ['Vider', 'Clear all', 'إفراغ'],
    'totalTime': ['de visite', 'of visiting', 'من الزيارة'],
    'daysAdvised': ['jour(s) conseillé(s)', 'day(s) suggested', 'يوم موصى به'],
    'pick': ['Choisir un lieu', 'Choose a place', 'اختر مكانًا'],

    // Comparateur
    'cmpPick': ['Choisir', 'Choose', 'اختيار'],
    'cmpChange': ['Changer', 'Change', 'تغيير'],
    'cmpCategory': ['Catégorie', 'Category', 'الفئة'],
    'cmpEffort': ['Effort', 'Effort', 'الجهد'],
    'cmpDuration': ['Durée', 'Duration', 'المدة'],
    'cmpSeasons': ['Saisons', 'Seasons', 'المواسم'],
    'cmpMood': ['Ambiance', 'Mood', 'الأجواء'],
    'cmpVisited': ['Visité', 'Visited', 'تمت الزيارة'],
    'cmpFav': ['Favori', 'Favorite', 'مفضل'],
    'yes': ['Oui', 'Yes', 'نعم'],
    'no': ['Non', 'No', 'لا'],

    // Compte à rebours
    'cdPick': ['Choisir la date du départ', 'Pick the departure date', 'اختر تاريخ المغادرة'],
    'cdLeft': ['jours avant le départ', 'days until departure', 'يوم حتى المغادرة'],
    'cdToday': ['C’est aujourd’hui !', 'It’s today !', 'إنه اليوم !'],
    'cdPast': ['Voyage passé', 'Trip is over', 'انتهت الرحلة'],
    'cdRemove': ['Retirer la date', 'Remove the date', 'إزالة التاريخ'],
    'cdNone': ['Aucun voyage planifié.', 'No trip planned.', 'لا توجد رحلة مخططة.'],
    'daysShort': ['j', 'd', 'يوم'],
    'cdTodayShort': ['Départ !', 'Go !', 'انطلاق !'],

    // Valise
    'packEmpty': ['Ajoute des lieux à ton itinéraire (ou en favoris) pour générer ta valise.', 'Add places to your itinerary (or favorites) to generate your packing list.', 'أضف أماكن إلى مسارك أو مفضلتك لإنشاء قائمة الحقيبة.'],
    'packReady': ['prêt', 'packed', 'جاهز'],
    'packReset': ['Tout décocher', 'Uncheck all', 'إلغاء التحديد'],
    'gear_base': ['Essentiels', 'Essentials', 'الأساسيات'],
    'gear_water': ['Eau', 'Water', 'الماء'],
    'gear_sun': ['Soleil', 'Sun', 'الشمس'],
    'gear_hike': ['Randonnée', 'Hiking', 'المشي'],
    'gear_warm': ['Fraîcheur', 'Cool places', 'الأماكن الباردة'],
    'gear_rain': ['Pluie', 'Rain', 'المطر'],
    'gear_culture': ['Culture', 'Culture', 'الثقافة'],
    'gear_photo': ['Photo', 'Photo', 'التصوير'],
    'pk_docs': ['Papiers d’identité', 'ID documents', 'وثائق الهوية'],
    'pk_charger': ['Chargeur & batterie externe', 'Charger & power bank', 'شاحن وبطارية خارجية'],
    'pk_bottle': ['Gourde', 'Water bottle', 'قارورة ماء'],
    'pk_swimsuit': ['Maillot de bain', 'Swimsuit', 'ملابس السباحة'],
    'pk_towel': ['Serviette', 'Towel', 'منشفة'],
    'pk_sunscreen': ['Crème solaire', 'Sunscreen', 'واقي الشمس'],
    'pk_hat': ['Chapeau & lunettes', 'Hat & sunglasses', 'قبعة ونظارات'],
    'pk_boots': ['Chaussures de randonnée', 'Hiking shoes', 'حذاء المشي'],
    'pk_daypack': ['Petit sac à dos', 'Daypack', 'حقيبة ظهر خفيفة'],
    'pk_jacket': ['Veste chaude', 'Warm jacket', 'سترة دافئة'],
    'pk_tickets': ['Billets réservés', 'Booked tickets', 'تذاكر محجوزة'],
    'pk_camera': ['Appareil photo & batterie', 'Camera & battery', 'كاميرا وبطارية'],
    'pk_raincoat': ['Coupe-vent imperméable', 'Waterproof jacket', 'معطف واقٍ من المطر'],

    // Série & lieu du jour
    'streakDays': ['jours de suite', 'days in a row', 'أيام متتالية'],
    'streakBest': ['Record', 'Best', 'الرقم القياسي'],
    'dailyPlace': ['Lieu du jour', 'Place of the day', 'مكان اليوم'],
    'dailyNote': ['Une nouvelle idée chaque jour.', 'A new idea every day.', 'فكرة جديدة كل يوم.'],

    // Partage
    'exportHeader': ['Mon voyage en France', 'My trip in France', 'رحلتي في فرنسا'],
    'exportTrip': ['Itinéraire', 'Itinerary', 'المسار'],
    'exportFavs': ['Favoris', 'Favorites', 'المفضلة'],
    'exportNotes': ['Notes', 'Notes', 'الملاحظات'],
    'exportEmpty': ['Rien à partager pour l’instant. Ajoute des lieux à ton itinéraire ou en favoris.', 'Nothing to share yet. Add places to your itinerary or favorites.', 'لا شيء للمشاركة بعد. أضف أماكن إلى مسارك أو مفضلتك.'],
    'exportCopy': ['Copier le texte', 'Copy text', 'نسخ النص'],
    'exportCopied': ['Copié ✓', 'Copied ✓', 'تم النسخ ✓'],

    // ===== 10 fonctionnalités inédites (21 → 30) =====
    'newBadge': ['Nouveau', 'New', 'جديد'],

    // ===== 3 fonctionnalités de plus (41 → 43) =====
    'tool_roadtrip': ['Road-trip malin', 'Smart road trip', 'رحلة ذكية'],
    'tool_roadtrip_d': ['Le meilleur ordre de visite, calculé pour toi.', 'The best visiting order, computed for you.', 'أفضل ترتيب للزيارة محسوب لأجلك.'],
    'tool_golden': ['Heure dorée', 'Golden hour', 'الساعة الذهبية'],
    'tool_golden_d': ['Lever, coucher du soleil et meilleure lumière photo.', 'Sunrise, sunset and the best photo light.', 'الشروق والغروب وأفضل إضاءة للتصوير.'],
    'tool_stars': ['Constellation de France', 'France constellation', 'كوكبة فرنسا'],
    'tool_stars_d': ['Chaque favori devient une étoile, le road-trip les relie.', 'Each favorite becomes a star, the road trip links them.', 'كل مفضلة تصبح نجمة ويربطها مسار الرحلة.'],
    'rtSource': ['Lieux à relier', 'Places to link', 'الأماكن المراد ربطها'],
    'rtFavs': ['Favoris', 'Favorites', 'المفضلة'],
    'rtTrip': ['Itinéraire', 'Itinerary', 'المسار'],
    'rtAll': ['Tous les lieux', 'All places', 'كل الأماكن'],
    'rtLoop': ['Boucle : retour au départ', 'Loop\u00A0: back to the start', 'حلقة\u00A0: العودة إلى البداية'],
    'rtNeed': ['Choisis au moins 2 lieux sur le continent pour tracer un road-trip.', 'Pick at least 2 mainland places to plan a road trip.', 'اختر مكانين على الأقل في البر الرئيسي لرسم رحلة.'],
    'rtIsland': ['Hors continent, exclu du tracé :', 'Off the mainland, left out of the route\u00A0:', 'خارج البر الرئيسي، مستبعد من المسار\u00A0:'],
    'rtTotal': ['Distance', 'Distance', 'المسافة'],
    'rtDrive': ['Route', 'Driving', 'القيادة'],
    'rtVisit': ['Visites', 'Visits', 'الزيارات'],
    'rtDaysHint': ['{n} jour(s) conseillé(s), 8 h maximum par jour (route + visites).', '{n} day(s) suggested, 8 h maximum per day (road + visits).', '{n} يوم مقترح، 8 ساعات كحد أقصى يومياً (طريق + زيارات).'],
    'rtSaved': ['{n} km économisés par rapport à l’ordre de ta liste.', '{n} km saved compared with the order of your list.', 'وفّرت {n} كم مقارنة بترتيب قائمتك.'],
    'rtDay': ['Jour', 'Day', 'اليوم'],
    'rtStart': ['Départ', 'Start', 'البداية'],
    'rtBack': ['Retour au départ', 'Back to the start', 'العودة إلى نقطة البداية'],
    'rtApply': ['Envoyer dans mon itinéraire', 'Send to my itinerary', 'أرسل إلى مساري'],
    'rtApplied': ['Itinéraire mis à jour', 'Itinerary updated', 'تم تحديث المسار'],
    'rtCopy': ['Copier le road-trip', 'Copy the road trip', 'انسخ الرحلة'],
    'rtCopied': ['Copié', 'Copied', 'تم النسخ'],
    'ghIntro': ['La meilleure lumière pour photographier, calculée sur place sans connexion.', 'The best light for photos, computed on the spot without a connection.', 'أفضل إضاءة للتصوير، محسوبة في المكان دون اتصال.'],
    'ghChange': ['Changer de lieu', 'Change place', 'غيّر المكان'],
    'ghToday': ['Aujourd’hui', 'Today', 'اليوم'],
    'ghBack': ['Revenir à aujourd’hui', 'Back to today', 'العودة إلى اليوم'],
    'ghSunrise': ['Lever du soleil', 'Sunrise', 'شروق الشمس'],
    'ghSunset': ['Coucher du soleil', 'Sunset', 'غروب الشمس'],
    'ghGoldAm': ['Heure dorée du matin', 'Morning golden hour', 'الساعة الذهبية صباحاً'],
    'ghGoldPm': ['Heure dorée du soir', 'Evening golden hour', 'الساعة الذهبية مساءً'],
    'ghBlueAm': ['Heure bleue du matin', 'Morning blue hour', 'الساعة الزرقاء صباحاً'],
    'ghBluePm': ['Heure bleue du soir', 'Evening blue hour', 'الساعة الزرقاء مساءً'],
    'ghLength': ['Durée du jour', 'Day length', 'طول النهار'],
    'ghNowIn': ['C’est l’heure dorée en ce moment. Sors l’appareil photo !', 'It is golden hour right now. Grab your camera !', 'إنها الساعة الذهبية الآن. أخرج الكاميرا !'],
    'ghNext': ['Prochaine heure dorée à {a}, dans {b}.', 'Next golden hour at {a}, in {b}.', 'الساعة الذهبية القادمة عند {a}، بعد {b}.'],
    'ghGone': ['La lumière du jour est passée. Rendez-vous demain vers {a}.', 'Today’s light is gone. See you tomorrow around {a}.', 'انتهى ضوء اليوم. موعدنا غداً حوالي {a}.'],
    'ghTip': ['Arrive 20 minutes avant l’heure dorée pour être prêt quand la lumière devient magique.', 'Arrive 20 minutes before golden hour to be ready when the light turns magical.', 'احضر قبل الساعة الذهبية بـ 20 دقيقة لتكون جاهزاً عندما يصبح الضوء ساحراً.'],
    'ghNoSun': ['Le soleil ne suit pas un cycle normal ce jour-là à cet endroit.', 'The sun does not follow a normal cycle that day at this place.', 'لا تتبع الشمس دورة عادية في ذلك اليوم في هذا المكان.'],
    'stIntro': ['Tes favoris deviennent des étoiles. Celles que tu as visitées brillent, et ton road-trip les relie.', 'Your favorites become stars. The ones you visited shine, and your road trip links them.', 'تتحول مفضلتك إلى نجوم. التي زرتها تلمع، ويربط مسار رحلتك بينها.'],
    'stLit': ['{n} allumées', '{n} lit', '{n} مضيئة'],
    'stDim': ['{n} à allumer', '{n} to light up', '{n} لتضيء'],
    'stTap': ['Touche une étoile pour voir le lieu.', 'Tap a star to see the place.', 'المس نجمة لرؤية المكان.'],
    'stOn': ['Étoile allumée : lieu visité', 'Star lit\u00A0: place visited', 'نجمة مضيئة\u00A0: مكان تمت زيارته'],
    'stOff': ['Étoile éteinte : pas encore visité', 'Star unlit\u00A0: not visited yet', 'نجمة مطفأة\u00A0: لم تتم زيارته بعد'],
    'stReplay': ['Rejouer le tracé', 'Replay the drawing', 'أعد الرسم'],
    'stEmpty': ['Ajoute des favoris pour allumer ta constellation.', 'Add favorites to light up your constellation.', 'أضف مفضلات لتضيء كوكبتك.'],

    // ===== Carte de France (44) =====
    'tool_overseas': ['Carte d’Outre-mer', 'Overseas map', 'خريطة ما وراء البحار'],
    'tool_overseas_d': ['Guadeloupe, Martinique, La Réunion, Nouvelle-Calédonie.', 'Guadeloupe, Martinique, Réunion, New Caledonia.', 'غوادلوب ومارتينيك ولا ريونيون وكاليدونيا الجديدة.'],
    'mpIntroOm': ['Tes lieux d’Outre-mer. Touche un repère pour le découvrir, zoome pour mieux voir.', 'Your overseas places. Tap a pin to discover it, zoom in for a closer look.', 'أماكنك فيما وراء البحار. المس علامة لاكتشافها، وقرّب لرؤية أفضل.'],
    'tool_map': ['Carte de France', 'Map of France', 'خريطة فرنسا'],
    'tool_map_d': ['Tous tes lieux placés sur la carte.', 'All your places pinned on the map.', 'كل أماكنك على الخريطة.'],
    'mpIntro': ['Tous les lieux de l’appli sur la carte de France. Touche un repère pour le découvrir, zoome pour séparer les lieux voisins.', 'Every place in the app on the map of France. Tap a pin to discover it, zoom in to separate nearby places.', 'كل أماكن التطبيق على خريطة فرنسا. المس علامة لاكتشافها، وقرّب لفصل الأماكن المتقاربة.'],
    'mpAll': ['Tous', 'All', 'الكل'],
    'mpVisited': ['{n} visités', '{n} visited', '{n} مزارة'],
    'mpFav': ['{n} favoris', '{n} favorites', '{n} مفضلة'],
    'mpTap': ['Touche un repère pour voir le lieu.', 'Tap a pin to see the place.', 'المس علامة لرؤية المكان.'],
    'mpOn': ['Lieu visité', 'Place visited', 'مكان تمت زيارته'],
    'mpOff': ['Pas encore visité', 'Not visited yet', 'لم تتم زيارته بعد'],
    'mpLegVisited': ['Visité', 'Visited', 'تمت زيارته'],
    'mpLegTodo': ['À découvrir', 'To discover', 'للاكتشاف'],
    'mpLegFav': ['Favori', 'Favorite', 'مفضلة'],
    'mpList': ['Tous les lieux ({n})', 'All places ({n})', 'كل الأماكن ({n})'],
    'mpEmpty': ['Aucun lieu à afficher.', 'No place to show.', 'لا توجد أماكن للعرض.'],

    'tool_dna': ['ADN du voyageur', 'Traveler DNA', 'الحمض النووي للمسافر'],
    'tool_dna_d': ['Ton profil de voyage dessiné à partir de tes choix.', 'Your travel profile drawn from your choices.', 'ملفك السفري مرسوم من اختياراتك.'],
    'tool_twin': ['Lieux jumeaux', 'Twin places', 'أماكن توأم'],
    'tool_twin_d': ['Choisis un lieu, trouve ses trois sosies.', 'Pick a place, find its three look-alikes.', 'اختر مكانًا واعثر على ثلاثة أماكن تشبهه.'],
    'tool_escape': ['Escapade express', 'Express getaway', 'رحلة خاطفة'],
    'tool_escape_d': ['Un programme équilibré généré en un geste.', 'A balanced plan generated in one tap.', 'برنامج متوازن بلمسة واحدة.'],
    'tool_month': ['Quand partir ?', 'When to go ?', 'متى نسافر ؟'],
    'tool_month_d': ['Les destinations idéales selon le mois et la saison.', 'Ideal destinations for the current month and season.', 'الوجهات المثالية حسب الشهر والموسم.'],
    'tool_capsule': ['Capsule temporelle', 'Time capsule', 'كبسولة الزمن'],
    'tool_capsule_d': ['Une lettre à ton futur toi, scellée jusqu’à la date choisie.', 'A letter to your future self, sealed until the date you choose.', 'رسالة إلى نفسك المستقبلية، مختومة حتى التاريخ الذي تختاره.'],
    'tool_photoq': ['Défi photo du jour', 'Daily photo quest', 'تحدي صورة اليوم'],
    'tool_photoq_d': ['Une façon neuve de regarder, chaque jour.', 'A fresh way of seeing, every day.', 'طريقة جديدة للنظر، كل يوم.'],
    'tool_palette': ['Palette du lieu', 'Place palette', 'ألوان المكان'],
    'tool_palette_d': ['Les couleurs dominantes extraites de la photo.', 'The dominant colors pulled from the photo.', 'الألوان السائدة مستخرجة من الصورة.'],
    'tool_trophy': ['Trophées', 'Trophies', 'الكؤوس'],
    'tool_trophy_d': ['Débloque des succès en explorant.', 'Unlock achievements as you explore.', 'افتح الإنجازات أثناء الاستكشاف.'],
    'tool_oracle': ['Carte du jour', 'Card of the day', 'بطاقة اليوم'],
    'tool_oracle_d': ['Une carte symbolique, un lieu, une mission.', 'A symbolic card, a place, a mission.', 'بطاقة رمزية ومكان ومهمة.'],
    'tool_duo': ['Duo : un lieu pour deux', 'Duo match', 'ثنائي\u00A0: مكان لكما'],
    'tool_duo_d': ['Deux envies, un lieu qui plaît aux deux.', 'Two wishes, one place you both enjoy.', 'رغبتان ومكان يعجب الاثنين.'],

    // ADN du voyageur
    'dnaEmpty': ['Ajoute des favoris, marque des lieux « visités » ou compose un itinéraire : ton ADN apparaîtra ici.', 'Add favorites, mark places as visited or build an itinerary\u00A0: your DNA will appear here.', 'أضف مفضلات أو علّم أماكن كمزارة أو ابنِ مسارًا\u00A0: سيظهر حمضك النووي هنا.'],
    'dnaYou': ['Tu es plutôt', 'You are mostly', 'أنت أقرب إلى'],
    'dnaT_calm': ['Contemplatif', 'Contemplative', 'متأمل'],
    'dnaT_adventure': ['Aventurier', 'Adventurer', 'مغامر'],
    'dnaT_romance': ['Romantique', 'Romantic', 'رومانسي'],
    'dnaT_mystery': ['Chasseur de mystères', 'Mystery hunter', 'صائد الألغاز'],
    'dnaT_family': ['Voyageur en tribu', 'Family traveler', 'مسافر عائلي'],
    'dnaT_sport': ['Sportif des paysages', 'Landscape athlete', 'رياضي المناظر'],
    'dnaBasedOn': ['Calculé à partir de {n} lieux', 'Computed from {n} places', 'محسوب من {n} أماكن'],

    // Lieux jumeaux
    'twinMatch': ['de ressemblance', 'match', 'تشابه'],
    'twinFor': ['Ses trois jumeaux', 'Its three twins', 'توائمه الثلاثة'],

    // Escapade express
    'escDays': ['Nombre de jours', 'Number of days', 'عدد الأيام'],
    'escNow': ['Seulement la saison actuelle', 'Current season only', 'الموسم الحالي فقط'],
    'escGo': ['Générer mon escapade', 'Generate my getaway', 'أنشئ رحلتي'],
    'escDay': ['Jour', 'Day', 'اليوم'],
    'escAdd': ['Ajouter à mon itinéraire', 'Add to my itinerary', 'أضف إلى مساري'],
    'escAdded': ['Ajouté ✓', 'Added ✓', 'تمت الإضافة ✓'],
    'escNone': ['Aucun lieu ne correspond. Essaie une autre ambiance.', 'No place matches. Try another mood.', 'لا يوجد مكان مناسب. جرّب أجواء أخرى.'],
    'escBalanced': ['Journées équilibrées : 8 h maximum et un seul lieu sportif par jour.', 'Balanced days\u00A0: 8 h at most and only one sporty place a day.', 'أيام متوازنة\u00A0: ٨ ساعات كحد أقصى ومكان رياضي واحد يوميًا.'],

    // Quand partir ? — toutes les saisons sont traduites dans le même ordre FR / EN / AR.
    'spring': ['Printemps', 'Spring', 'الربيع'],
    'summer': ['Été', 'Summer', 'الصيف'],
    'autumn': ['Automne', 'Autumn', 'الخريف'],
    'winter': ['Hiver', 'Winter', 'الشتاء'],
    'recommendedInSeason': ['Idéal en {a}', 'Ideal in {a}', 'مثالي في {a}'],
    'monthCurrentLabel': ['Mois actuel', 'Current month', 'الشهر الحالي'],
    'monthBest': ['Saison actuelle', 'Current season', 'الموسم الحالي'],
    'monthCover': ['{a} lieux sur {b} sont idéaux', '{a} of {b} places are ideal', '{a} من {b} أماكن مثالية'],
    'monthMissed': ['À remplacer ou à éviter à cette saison', 'Places to replace or avoid this season', 'أماكن يُفضّل استبدالها أو تجنّبها هذا الموسم'],
    'monthMissedDesc': [
      'Ces lieux ne sont pas dans leur saison idéale en ce moment. Les saisons indiquées sous chaque lieu te montrent quand il vaut mieux les visiter.',
      'These places are not in their ideal season right now. The seasons shown under each place tell you when it is better to visit.',
      'هذه الأماكن ليست في موسمها المثالي حاليًا. تُوضّح المواسم المكتوبة أسفل كل مكان الوقت الأفضل لزيارته.',
    ],
    'monthRecommendedSeason': ['Périodes conseillées', 'Best seasons to visit', 'أفضل مواسم الزيارة'],
    'monthSeasonPlaces': ['Destinations idéales par saison', 'Ideal destinations by season', 'الوجهات المثالية حسب الموسم'],
    'monthNoSeasonPlaces': ['Aucune destination indiquée pour cette saison.', 'No destinations listed for this season.', 'لا توجد وجهات مسجلة لهذا الموسم.'],
    'monthBasis': ['D’après ton itinéraire et tes favoris', 'Based on your itinerary and favorites', 'استنادًا إلى مسارك ومفضلتك'],
    'monthBasisAll': ['D’après tous les lieux de l’application', 'Based on every place in the app', 'استنادًا إلى كل أماكن التطبيق'],
    'monthNow': ['en ce moment', 'right now', 'الآن'],
    'mon0': ['mars – mai', 'March – May', 'مارس – مايو'],
    'mon1': ['juin – août', 'June – August', 'يونيو – أغسطس'],
    'mon2': ['septembre – novembre', 'September – November', 'سبتمبر – نوفمبر'],
    'mon3': ['décembre – février', 'December – February', 'ديسمبر – فبراير'],
    'monthInfoTitle': ['Comment ça marche ?', 'How does this work ?', 'كيف يعمل هذا ؟'],
    'monthInfoBody': [
      'Chaque saison regroupe 3 mois. On compte les lieux de l’application indiqués comme adaptés à chaque saison, puis on met en avant les destinations idéales pour la saison en cours.',
      'Each season covers 3 months. We count the places in the app marked as suitable for each season, then highlight destinations ideal for the current season.',
      'يضم كل موسم 3 أشهر. نحصي الأماكن في التطبيق المحددة على أنها مناسبة لكل موسم، ثم نعرض الوجهات المثالية للموسم الحالي.',
    ],

    // Capsule temporelle
    'capWrite': ['Écris à ton futur toi', 'Write to your future self', 'اكتب إلى نفسك المستقبلية'],
    'capHint': ['Ce que tu espères vivre, ressentir, retrouver', 'What you hope to live, feel, find again', 'ما تأمل أن تعيشه أو تشعر به أو تجده من جديد'],
    'capDate': ['Choisir la date d’ouverture', 'Pick the opening date', 'اختر تاريخ الفتح'],
    'capSeal': ['Sceller la capsule', 'Seal the capsule', 'اختم الكبسولة'],
    'capLocked': ['Capsule scellée', 'Capsule sealed', 'الكبسولة مختومة'],
    'capIn': ['Elle s’ouvre dans {n} jours.', 'It opens in {n} days.', 'ستُفتح بعد {n} يومًا.'],
    'capReady': ['Elle est prête à être ouverte.', 'It is ready to be opened.', 'إنها جاهزة للفتح.'],
    'capOpen': ['Ouvrir la capsule', 'Open the capsule', 'افتح الكبسولة'],
    'capDelete': ['Supprimer la capsule', 'Delete the capsule', 'احذف الكبسولة'],
    'capSealedOn': ['Scellée le', 'Sealed on', 'خُتمت في'],
    'capOpensOn': ['Ouverture le', 'Opens on', 'تُفتح في'],
    'capNeedText': ['Écris quelques mots avant de sceller.', 'Write a few words before sealing.', 'اكتب بعض الكلمات قبل الختم.'],

    // Défi photo
    'pqToday': ['Défi du jour', 'Today’s challenge', 'تحدي اليوم'],
    'pqDone': ['Défi relevé ✓', 'Challenge done ✓', 'تم التحدي ✓'],
    'pqMark': ['J’ai relevé le défi', 'I did it', 'أنجزت التحدي'],
    'pqStreak': ['jours de défis d’affilée', 'challenge days in a row', 'أيام تحدٍّ متتالية'],
    'pqTotal': ['défis relevés', 'challenges done', 'تحديات منجزة'],
    'pqWhere': ['Un lieu idéal pour ça', 'A great place for it', 'مكان رائع لذلك'],
    'pq_0': ['Capture un reflet : eau, vitre, flaque ou pierre polie.', 'Capture a reflection\u00A0: water, glass, a puddle or polished stone.', 'التقط انعكاسًا\u00A0: ماء أو زجاج أو بركة أو حجرًا مصقولًا.'],
    'pq_1': ['Photographie une ombre plus belle que son objet.', 'Photograph a shadow more beautiful than its object.', 'صوّر ظلًّا أجمل من الشيء نفسه.'],
    'pq_2': ['Approche-toi d’une texture : pierre, écorce, sable ou mousse.', 'Get close to a texture\u00A0: stone, bark, sand or moss.', 'اقترب من ملمس\u00A0: حجر أو لحاء أو رمل أو طحلب.'],
    'pq_3': ['Trouve un détail minuscule que personne ne remarque.', 'Find a tiny detail nobody notices.', 'اعثر على تفصيل صغير لا ينتبه له أحد.'],
    'pq_4': ['Prends le plus grand paysage possible, avec un premier plan.', 'Shoot the widest landscape you can, with a foreground.', 'صوّر أوسع منظر ممكن مع عنصر في المقدمة.'],
    'pq_5': ['Fais une silhouette à contre-jour.', 'Make a backlit silhouette.', 'التقط ظلًّا بالإضاءة الخلفية.'],
    'pq_6': ['Cherche une symétrie parfaite.', 'Look for a perfect symmetry.', 'ابحث عن تناظر مثالي.'],
    'pq_7': ['Isole une seule couleur vive dans la scène.', 'Isolate a single vivid color in the scene.', 'اعزل لونًا زاهيًا واحدًا في المشهد.'],

    // Palette du lieu
    'palTap': ['Touche une couleur pour copier son code.', 'Tap a color to copy its code.', 'المس لونًا لنسخ رمزه.'],
    'palCopied': ['Copié', 'Copied', 'تم النسخ'],
    'palFail': ['Impossible de lire la photo de ce lieu.', 'Couldn’t read this place’s photo.', 'تعذّرت قراءة صورة هذا المكان.'],
    'palReading': ['Analyse de la photo', 'Analysing the photo', 'جارٍ تحليل الصورة'],

    // Trophées
    'trSummary': ['{a} sur {b} débloqués', '{a} of {b} unlocked', '{a} من {b} مفتوحة'],
    'trN_first': ['Premier tampon', 'First stamp', 'الختم الأول'],
    'trN_explorer': ['Explorateur confirmé', 'Seasoned explorer', 'مستكشف متمرس'],
    'trN_legend': ['Légende vivante', 'Living legend', 'أسطورة حية'],
    'trN_fan': ['Cœur de collectionneur', 'Collector’s heart', 'قلب هاوٍ'],
    'trN_plan': ['Chef d’itinéraire', 'Route master', 'سيد المسارات'],
    'trN_writer': ['Plume du carnet', 'Notebook writer', 'كاتب الدفتر'],
    'trN_streak': ['Fidèle au rendez-vous', 'Loyal visitor', 'زائر وفي'],
    'trN_cats': ['Tour de tous les décors', 'Every scenery', 'كل أنواع المناظر'],
    'trN_photo': ['Œil de photographe', 'Photographer’s eye', 'عين المصوّر'],
    'trN_quiz': ['Sans-faute au quiz', 'Perfect quiz', 'اختبار بلا أخطاء'],
    'trD_visited': ['Visiter {n} lieux', 'Visit {n} places', 'زر {n} أماكن'],
    'trD_favs': ['Mettre {n} lieux en favoris', 'Favorite {n} places', 'أضف {n} أماكن إلى المفضلة'],
    'trD_trip': ['Avoir {n} lieux dans ton itinéraire', 'Have {n} places in your itinerary', 'ضع {n} أماكن في مسارك'],
    'trD_notes': ['Écrire {n} notes', 'Write {n} notes', 'اكتب {n} ملاحظات'],
    'trD_streak': ['Ouvrir l’application {n} jours de suite', 'Open the app {n} days in a row', 'افتح التطبيق {n} أيام متتالية'],
    'trD_cats': ['Visiter un lieu dans chacune des {n} catégories', 'Visit a place in each of the {n} categories', 'زر مكانًا في كل فئة من الفئات الـ {n}'],
    'trD_photo': ['Relever {n} défis photo', 'Complete {n} photo challenges', 'أنجز {n} تحديات تصوير'],
    'trD_quiz': ['Obtenir {n}/5 au quiz', 'Score {n}/5 on the quiz', 'احصل على {n}/5 في الاختبار'],

    // Carte du jour
    'orTitle': ['Ta carte du jour', 'Your card of the day', 'بطاقتك اليوم'],
    'orDraw': ['Tirer ma carte', 'Draw my card', 'اسحب بطاقتي'],
    'orIntro': ['Une seule carte par jour. Respire, puis tire.', 'One card a day. Breathe, then draw.', 'بطاقة واحدة في اليوم. تنفّس ثم اسحب.'],
    'orBack': ['Reviens demain pour une nouvelle carte.', 'Come back tomorrow for a new card.', 'عد غدًا لبطاقة جديدة.'],
    'orMission': ['Ta mission', 'Your mission', 'مهمتك'],
    'orPlace': ['Le lieu qui lui répond', 'The place that answers it', 'المكان الذي يجيبها'],
    'or_water': ['L’Eau', 'Water', 'الماء'],
    'or_water_d': ['Aujourd’hui, laisse-toi guider par l’eau : trouve un lieu où elle te parle.', 'Today, let water guide you\u00A0: find a place where it speaks to you.', 'اليوم دع الماء يرشدك\u00A0: ابحث عن مكان يحدّثك فيه.'],
    'or_height': ['La Hauteur', 'Height', 'العلو'],
    'or_height_d': ['Prends de la hauteur : une vue vaut mille détours.', 'Rise above\u00A0: one view is worth a thousand detours.', 'ارتفع قليلًا\u00A0: منظر واحد يغني عن ألف طريق.'],
    'or_stone': ['La Pierre', 'Stone', 'الحجر'],
    'or_stone_d': ['Touche l’histoire : choisis un lieu que le temps a sculpté.', 'Touch history\u00A0: pick a place sculpted by time.', 'المس التاريخ\u00A0: اختر مكانًا نحتَه الزمن.'],
    'or_forest': ['La Forêt', 'The Forest', 'الغابة'],
    'or_forest_d': ['Ralentis sous les arbres et écoute ce qui bruisse.', 'Slow down under the trees and listen to what rustles.', 'أبطئ تحت الأشجار واستمع إلى ما يهمس.'],
    'or_light': ['La Lumière', 'Light', 'الضوء'],
    'or_light_d': ['Poursuis la lumière : cherche le lieu le plus photogénique.', 'Chase the light\u00A0: look for the most photogenic place.', 'طارد الضوء\u00A0: ابحث عن أكثر الأماكن جمالًا للتصوير.'],
    'or_slow': ['La Lenteur', 'Slowness', 'التمهّل'],
    'or_slow_d': ['Rien ne presse : un lieu doux, sans montre.', 'No rush\u00A0: a gentle place, no watch.', 'لا استعجال\u00A0: مكان لطيف بلا ساعة.'],
    'or_wild': ['Le Sauvage', 'The Wild', 'البريّة'],
    'or_wild_d': ['Ose un peu de sauvage : un lieu qui demande de bonnes chaussures.', 'Dare a little wild\u00A0: a place that asks for good shoes.', 'اجرؤ على بعض البراري\u00A0: مكان يحتاج حذاءً جيدًا.'],
    'or_love': ['L’Amour', 'Love', 'الحب'],
    'or_love_d': ['Partage un instant : un lieu fait pour être vu à deux.', 'Share a moment\u00A0: a place made to be seen together.', 'شارك لحظة\u00A0: مكان صُنع ليُرى معًا.'],

    // Duo
    'duoYou': ['Toi', 'You', 'أنت'],
    'duoPartner': ['Ton partenaire de voyage', 'Your travel partner', 'رفيق سفرك'],
    'duoPick': ['Choisis jusqu’à deux ambiances', 'Pick up to two moods', 'اختر حتى اثنتين من الأجواء'],
    'duoEffort': ['Effort maximum', 'Maximum effort', 'أقصى جهد'],
    'duoResult': ['Vos lieux en commun', 'Your shared places', 'أماكنكما المشتركة'],
    'duoMatch': ['de compatibilité', 'compatible', 'توافق'],
    'duoHint': ['Choisissez chacun vos envies : vos lieux en commun apparaîtront ici.', 'Each of you pick your wishes\u00A0: your shared places will appear here.', 'اختر كلٌّ منكما رغباته\u00A0: ستظهر أماكنكما المشتركة هنا.'],

    // ===== 10 fonctionnalités de plus (31 → 40) =====
    'tool_fund': ['Cagnotte voyage', 'Trip fund', 'صندوق الرحلة'],
    'tool_fund_d': ['Combien mettre de côté chaque jour avant le départ.', 'How much to set aside each day before departure.', 'كم تدّخر كل يوم قبل المغادرة.'],
    'tool_bingo': ['Bingo des lieux', 'Place bingo', 'بنغو الأماكن'],
    'tool_bingo_d': ['Une grille de 9 lieux à cocher, nouvelle chaque semaine.', 'A 9-place grid to tick off, new every week.', 'شبكة من 9 أماكن لتعليمها، جديدة كل أسبوع.'],
    'tool_day': ['Journée type', 'Ideal day', 'يوم نموذجي'],
    'tool_day_d': ['Un déroulé heure par heure pour un lieu.', 'An hour-by-hour plan for one place.', 'جدول ساعة بساعة لمكان واحد.'],
    'tool_duel': ['Duel de lieux', 'Place duel', 'مبارزة الأماكن'],
    'tool_duel_d': ['Un tournoi à 8 pour couronner ton lieu préféré.', 'An 8-place tournament to crown your favorite.', 'بطولة من 8 أماكن لتتويج مكانك المفضل.'],
    'tool_postcard': ['Carte postale', 'Postcard', 'بطاقة بريدية'],
    'tool_postcard_d': ['Compose une carte avec la photo du lieu.', 'Compose a card with the place photo.', 'ألّف بطاقة بصورة المكان.'],
    'tool_memory': ['Paires de lieux', 'Place pairs', 'أزواج الأماكن'],
    'tool_memory_d': ['Retrouve les paires de photos en un minimum de coups.', 'Match the photo pairs in as few moves as you can.', 'اعثر على أزواج الصور بأقل عدد من الحركات.'],
    'tool_calm': ['Pause contemplation', 'Contemplation break', 'استراحة تأمل'],
    'tool_calm_d': ['Respire au rythme d’un paysage, de 1 à 5 minutes.', 'Breathe with a landscape, for 1 to 5 minutes.', 'تنفّس مع منظر طبيعي من دقيقة إلى 5 دقائق.'],
    'tool_wrapped': ['Bilan du voyage', 'Trip recap', 'حصيلة الرحلة'],
    'tool_wrapped_d': ['Tes chiffres clés, façon récap de fin d’année.', 'Your key numbers, year-in-review style.', 'أرقامك الرئيسية على طريقة ملخص نهاية العام.'],
    'tool_moodlog': ['Journal d’humeur', 'Mood journal', 'يوميات المزاج'],
    'tool_moodlog_d': ['Un emoji par jour, 14 jours d’un coup d’œil.', 'One emoji a day, 14 days at a glance.', 'رمز تعبيري كل يوم، 14 يومًا بنظرة واحدة.'],
    'tool_rating': ['Mes notes & podium', 'My ratings & podium', 'تقييماتي والمنصة'],
    'tool_rating_d': ['Note tes lieux visités et vois ton top 3.', 'Rate your visited places and see your top 3.', 'قيّم أماكنك المزارة وشاهد أفضل ثلاثة.'],

    // Cagnotte
    'fundGoal': ['Objectif (€)', 'Goal (€)', 'الهدف (€)'],
    'fundSaved': ['Déjà économisé', 'Saved so far', 'المدّخر حتى الآن'],
    'fundPerDay': ['à mettre de côté par jour', 'to set aside per day', 'للادخار يوميًا'],
    'fundNoDate': ['Choisis une date de départ dans « Compte à rebours » pour calculer la somme par jour.', 'Pick a departure date in “Countdown” to compute the daily amount.', 'اختر تاريخ المغادرة في «العد التنازلي» لحساب المبلغ اليومي.'],
    'fundDone': ['Objectif atteint !', 'Goal reached !', 'تم بلوغ الهدف !'],
    'fundLeft': ['Il reste {n} € à économiser.', '{n} € left to save.', 'تبقّى {n} € للادخار.'],
    'fundPct': ['{n} % atteint', '{n} % reached', '{n} % مكتمل'],
    'fundOf': ['sur {n} €', 'of {n} €', 'من {n} €'],
    'fundDaysLeft': ['{n} jours avant le départ', '{n} days until departure', 'باقي {n} يومًا على المغادرة'],
    'fundDayS': ['par jour', 'per day', 'يوميًا'],
    'fundWeekS': ['par semaine', 'per week', 'أسبوعيًا'],
    'fundMonthS': ['par mois', 'per month', 'شهريًا'],
    'fundTip': ['Astuce : vire cette somme dès que tu es payé, avant la première dépense.', 'Tip\u00A0: transfer this amount as soon as you get paid, before any spending.', 'نصيحة\u00A0: حوّل هذا المبلغ فور استلام راتبك، قبل أي إنفاق.'],
    'fundReset': ['Remettre à zéro', 'Reset to zero', 'إعادة الضبط إلى صفر'],
    'fundResetAsk': ['Remettre ton épargne à zéro ? Ton objectif et ta date de départ sont conservés.', 'Reset your savings to zero ? Your goal and departure date are kept.', 'هل تعيد مدخراتك إلى الصفر ؟ سيبقى هدفك وتاريخ مغادرتك.'],
    'fundResetOk': ['Oui, remettre à zéro', 'Yes, reset', 'نعم، إعادة الضبط'],
    'fundCancel': ['Annuler', 'Cancel', 'إلغاء'],
    'resetAllT': ['Remettre l’atelier à zéro', 'Reset the Travel Lab', 'إعادة ورشة السفر إلى الصفر'],
    'resetAllD': ['Efface les données de l’Atelier Voyage : visites, notes, itinéraire, historique, valise, capsule, défis, scores, cagnotte et réglages. Tes favoris et paramètres de l’application sont conservés. Action irréversible.', 'Clears Travel Lab data\u00A0: visits, notes, itinerary, history, packing list, time capsule, challenges, scores, trip fund and Lab settings. Your favorites and app settings are kept. Cannot be undone.', 'يمسح بيانات ورشة السفر\u00A0: الزيارات والملاحظات والمسار والسجل والحقيبة والكبسولة والتحديات والنتائج والميزانية والإعدادات. تبقى المفضلة وإعدادات التطبيق محفوظة. لا يمكن التراجع.'],
    'resetAllOk': ['Oui, tout effacer', 'Yes, erase everything', 'نعم، امسح كل شيء'],

    // Bingo
    'bingoLines': ['lignes complètes', 'complete lines', 'خطوط مكتملة'],
    'bingoHint': ['Touche une case pour la cocher comme visitée. Nouvelle grille chaque semaine.', 'Tap a cell to mark it visited. New grid every week.', 'المس خانة لتعليمها كمزارة. شبكة جديدة كل أسبوع.'],
    'bingoFull': ['Grille complète, bravo !', 'Full grid, well done !', 'الشبكة مكتملة، أحسنت !'],

    // Journée type
    'dayStart': ['Heure d’arrivée', 'Arrival time', 'وقت الوصول'],
    'dayArrive': ['Arrivée et premiers pas', 'Arrival and first steps', 'الوصول وأولى الخطوات'],
    'dayVisit': ['Visite principale', 'Main visit', 'الزيارة الرئيسية'],
    'dayLunch': ['Pause déjeuner', 'Lunch break', 'استراحة الغداء'],
    'dayPhoto': ['Dernières photos', 'Last photos', 'آخر الصور'],
    'dayLeave': ['Départ', 'Departure', 'المغادرة'],

    // Duel
    'duelStart': ['Lancer le tournoi', 'Start the tournament', 'ابدأ البطولة'],
    'duelQ': ['Quarts de finale', 'Quarter-finals', 'ربع النهائي'],
    'duelS': ['Demi-finales', 'Semi-finals', 'نصف النهائي'],
    'duelF': ['Finale', 'Final', 'النهائي'],
    'duelWin': ['Ton lieu préféré', 'Your favorite place', 'مكانك المفضل'],
    'duelAgain': ['Rejouer', 'Play again', 'العب مجددًا'],
    'duelLast': ['Dernier champion', 'Last champion', 'البطل السابق'],

    // Carte postale
    'pcHint': ['Écris un petit mot', 'Write a short note', 'اكتب كلمة قصيرة'],
    'pcCopy': ['Copier la carte', 'Copy the card', 'انسخ البطاقة'],
    'pcCopied': ['Copié ✓', 'Copied ✓', 'تم النسخ ✓'],
    'pcTitle': ['Carte postale de {a}', 'Postcard from {a}', 'بطاقة بريدية من {a}'],
    'pcFrom': ['Souvenir de', 'Greetings from', 'تحية من'],
    'pcModeLabel': ['Cartes postales', 'Postcards', 'البطاقات البريدية'],
    'pcModeNight': ['Nuit', 'Night', 'ليل'],
    'pcModeDay': ['Jour', 'Day', 'نهار'],
    'pcFlip': ['Retourner', 'Flip', 'اقلب'],
    'pcTapHint': ['Touche la carte pour la retourner', 'Tap the card to flip it', 'المس البطاقة لقلبها'],
    'pcCountry': ['France', 'France', 'فرنسا'],
    'pcStyleClassic': ['Classique', 'Classic', 'كلاسيكي'],
    'pcStyleVintage': ['Rétro', 'Vintage', 'عتيق'],
    'pcStyleModern': ['Chic', 'Chic', 'أنيق'],

    // Paires
    'memMoves': ['coups', 'moves', 'حركات'],
    'memBest': ['Meilleur score', 'Best score', 'أفضل نتيجة'],
    'memWin': ['Bravo, toutes les paires !', 'Well done, all pairs found !', 'أحسنت، وجدت كل الأزواج !'],
    'memNew': ['Nouvelle partie', 'New game', 'لعبة جديدة'],

    // Contemplation
    'calmStart': ['Commencer', 'Start', 'ابدأ'],
    'calmStop': ['Arrêter', 'Stop', 'إيقاف'],
    'calmIn': ['Inspire', 'Breathe in', 'شهيق'],
    'calmOut': ['Expire', 'Breathe out', 'زفير'],
    'calmDone': ['Pause terminée. Bien joué !', 'Break finished. Well done !', 'انتهت الاستراحة. أحسنت !'],
    'calmTotal': ['minutes de calme au total', 'minutes of calm in total', 'دقائق هدوء إجمالًا'],
    'calmMin': ['min', 'min', 'د'],

    // Bilan
    'wrVisited': ['lieux visités', 'places visited', 'أماكن مزارة'],
    'wrHours': ['heures de visite', 'hours of visiting', 'ساعات زيارة'],
    'wrCat': ['Décor préféré', 'Favorite scenery', 'المنظر المفضل'],
    'wrStreak': ['record de jours de suite', 'best day streak', 'أطول سلسلة أيام'],
    'wrNotes': ['notes écrites', 'notes written', 'ملاحظات مكتوبة'],
    'wrCalm': ['minutes de calme', 'minutes of calm', 'دقائق هدوء'],
    'wrPhoto': ['défis photo', 'photo challenges', 'تحديات تصوير'],
    'wrTop': ['Ton lieu n°1', 'Your #1 place', 'مكانك الأول'],
    'wrEmpty': ['Visite quelques lieux : ton bilan se remplira.', 'Visit a few places\u00A0: your recap will fill in.', 'زر بعض الأماكن\u00A0: ستمتلئ حصيلتك.'],

    // Journal d'humeur
    'mlQ': ['Comment était ta journée ?', 'How was your day ?', 'كيف كان يومك ؟'],
    'ml_joy': ['Joie', 'Joy', 'فرح'],
    'ml_calm': ['Sérénité', 'Serenity', 'سكينة'],
    'ml_wow': ['Émerveillement', 'Wonder', 'دهشة'],
    'ml_tired': ['Fatigue', 'Tiredness', 'تعب'],
    'ml_meh': ['Bof', 'Meh', 'عادي'],
    'mlLast': ['14 derniers jours', 'Last 14 days', 'آخر 14 يومًا'],

    // Notes & podium
    'rateEmpty': ['Marque des lieux comme « visités » pour pouvoir les noter.', 'Mark places as visited to rate them.', 'علّم أماكن كمزارة لتتمكن من تقييمها.'],
    'ratePodium': ['Ton podium', 'Your podium', 'منصتك'],
    'rateAll': ['Tes lieux visités', 'Your visited places', 'أماكنك المزارة'],
  };
}

// ---------------------------------------------------------------------------
//  DONNÉES PAR LIEU (saison, effort, durée, ambiance, matériel)
//  seasons : 0 printemps · 1 été · 2 automne · 3 hiver
//  effort  : 1 facile · 2 modéré · 3 sportif
//  Valeurs indicatives : ajuste-les librement.
// ---------------------------------------------------------------------------
class PlaceMeta {
  final List<int> seasons;
  final int effort;
  final double hours;
  final List<String> moods;
  final List<String> gear;
  const PlaceMeta(this.seasons, this.effort, this.hours, this.moods, this.gear);
}

class LabData {
  LabData._();

  static const PlaceMeta _fallback = PlaceMeta([0, 1, 2], 1, 2, ['calm'], ['photo']);

  static PlaceMeta of(String key) => meta[key] ?? _fallback;

  static const List<String> seasonKeys = ['spring', 'summer', 'autumn', 'winter'];

  static const Map<String, List<String>> gearItems = {
    'base': ['docs', 'charger', 'bottle'],
    'water': ['swimsuit', 'towel'],
    'sun': ['sunscreen', 'hat'],
    'hike': ['boots', 'daypack'],
    'warm': ['jacket'],
    'rain': ['raincoat'],
    'culture': ['tickets'],
    'photo': ['camera'],
  };

  static const List<String> gearOrder = ['base', 'water', 'sun', 'hike', 'warm', 'rain', 'culture', 'photo'];

  static const Map<String, PlaceMeta> meta = {
    'gorges_de_nouailles': PlaceMeta([0, 1, 2], 2, 4, ['adventure', 'calm'], ['hike', 'water']),
    'lac_bleu': PlaceMeta([1, 2], 3, 6, ['adventure', 'calm'], ['hike', 'warm', 'water']),
    'lac_d_oo': PlaceMeta([1, 2], 2, 4, ['adventure', 'family'], ['hike', 'sun', 'warm']),
    'marais_poitevin': PlaceMeta([0, 1, 2], 1, 4, ['calm', 'family'], ['sun', 'photo']),
    'cirque_de_navacelles': PlaceMeta([0, 1, 2], 2, 4, ['adventure', 'calm'], ['hike', 'sun', 'photo']),
    'dentelles_de_montmirail': PlaceMeta([0, 1, 2], 2, 5, ['adventure', 'calm'], ['hike', 'sun', 'photo']),
    'mont_blanc': PlaceMeta([0, 1, 2, 3], 1, 4, ['adventure', 'romance'], ['warm', 'sun', 'photo']),
    'chateau_de_verseilles': PlaceMeta([0, 1, 2], 1, 6, ['romance', 'family'], ['culture', 'photo']),
    'chateau_de_chambord': PlaceMeta([0, 1, 2], 1, 4, ['romance', 'family'], ['culture', 'photo']),
    'sentier_des_ocres': PlaceMeta([0, 1, 2], 1, 2, ['family', 'calm'], ['sun', 'photo']),
    'orgues_d_ille': PlaceMeta([0, 2, 3], 1, 2, ['mystery', 'family'], ['sun', 'photo']),
    'rougier_de_camares': PlaceMeta([0, 2], 2, 3, ['adventure', 'mystery'], ['hike', 'sun']),
    'altschlossfelsen': PlaceMeta([0, 1, 2], 2, 3, ['adventure', 'mystery'], ['hike', 'rain']),
    'dune_du_pilat': PlaceMeta([0, 1, 2], 2, 3, ['adventure', 'family'], ['sun', 'water']),
    'gorges_du_verdon': PlaceMeta([0, 1, 2], 2, 8, ['adventure', 'family'], ['water', 'hike', 'sun']),
    'ile_de_la_vierge': PlaceMeta([0, 1], 2, 3, ['calm', 'romance'], ['water', 'sun', 'photo']),
    'gorges_du_fier': PlaceMeta([0, 1, 2], 1, 2, ['mystery', 'family'], ['rain', 'photo']),
    'cascades_des_tufs': PlaceMeta([0, 1, 2], 1, 2, ['calm', 'family'], ['rain', 'photo']),
    'meandre_de_queuille': PlaceMeta([0, 1, 2], 2, 3, ['calm', 'adventure'], ['hike', 'photo']),
    'lac_de_lorceyrette': PlaceMeta([1, 2], 2, 3, ['calm', 'romance'], ['hike', 'warm', 'photo']),
    'lac_d_allos': PlaceMeta([1, 2], 2, 5, ['adventure', 'calm'], ['hike', 'warm', 'sun']),
    'plateau_des_1000_etangs': PlaceMeta([0, 1, 2], 2, 4, ['calm', 'adventure'], ['hike', 'rain']),
    'buttes_chaumont': PlaceMeta([0, 1, 2, 3], 1, 2, ['calm', 'romance', 'family'], ['photo']),
    'palais_ideal': PlaceMeta([0, 1, 2], 1, 2, ['mystery', 'family'], ['culture', 'photo']),
    'parc_monceau': PlaceMeta([0, 1, 2, 3], 1, 1.5, ['calm', 'romance'], ['photo']),
    'foret_fontainebleau': PlaceMeta([0, 1, 2], 2, 5, ['adventure', 'calm'], ['hike']),
    'chemin_des_cimes': PlaceMeta([0, 1, 2], 1, 3, ['family', 'adventure'], ['photo', 'hike']),
    'mont_saint_michel': PlaceMeta([0, 1, 2, 3], 1, 5, ['mystery', 'romance', 'family'], ['culture', 'photo', 'rain']),
    'foret_de_broceliande': PlaceMeta([0, 1, 2], 2, 4, ['mystery', 'calm'], ['hike', 'rain']),
    'gouffre_de_padirac': PlaceMeta([0, 1, 2], 1, 3, ['mystery', 'family', 'adventure'], ['warm', 'culture']),
    'puy_de_dome': PlaceMeta([0, 1, 2], 2, 4, ['adventure', 'calm'], ['hike', 'warm', 'photo']),
    'pont_du_gard': PlaceMeta([0, 1, 2, 3], 1, 3, ['family', 'calm'], ['sun', 'water', 'culture']),
    'marais_d_aigues_mortes': PlaceMeta([0, 1, 2], 1, 3, ['calm', 'romance'], ['sun', 'photo']),
    'etretat': PlaceMeta([0, 1, 2, 3], 2, 3, ['romance', 'calm'], ['hike', 'rain', 'photo']),
    'calanque_de_sugiton': PlaceMeta([0, 1, 2], 2, 4, ['adventure', 'calm'], ['hike', 'water', 'sun']),
    'calanques_de_cassis': PlaceMeta([0, 1, 2], 1, 4, ['romance', 'family'], ['water', 'sun', 'photo']),
    'calanques_de_piana': PlaceMeta([0, 1, 2], 2, 4, ['adventure', 'romance'], ['hike', 'water', 'sun', 'photo']),
    // --- Lieux ajoutés (valeurs indicatives, à ajuster) ---
    'chateau_du_haut_koenigsbourg': PlaceMeta([0, 1, 2, 3], 1, 3, ['family', 'mystery'], ['culture', 'photo']),
    'chateau_de_chantilly': PlaceMeta([0, 1, 2], 1, 4, ['romance', 'family'], ['culture', 'photo']),
    'chateau_de_pierrefonds': PlaceMeta([0, 1, 2, 3], 1, 2, ['mystery', 'family'], ['culture', 'photo']),
    'chateau_de_marcilly': PlaceMeta([0, 1, 2], 1, 2, ['calm', 'romance'], ['culture', 'photo']),
    'chateau_de_menthon_saint_bernard': PlaceMeta([0, 1, 2], 1, 2, ['romance', 'family'], ['culture', 'photo']),
    'chateau_de_duingt': PlaceMeta([0, 1, 2], 1, 1, ['romance', 'calm'], ['photo']),
    'chateau_de_foix': PlaceMeta([0, 1, 2, 3], 2, 2, ['adventure', 'family'], ['culture', 'hike']),
    'chateau_de_vincennes': PlaceMeta([0, 1, 2, 3], 1, 2, ['family', 'mystery'], ['culture', 'photo']),
    'pic_du_canigou': PlaceMeta([1, 2], 3, 8, ['adventure'], ['hike', 'warm', 'sun']),
    'gorges_du_tarn': PlaceMeta([0, 1, 2], 2, 6, ['adventure', 'family'], ['water', 'sun', 'hike']),
    'camargue': PlaceMeta([0, 1, 2], 1, 5, ['calm', 'family'], ['sun', 'photo']),
    'cote_de_granit_rose': PlaceMeta([0, 1, 2], 1, 4, ['calm', 'romance'], ['hike', 'rain', 'photo']),
    'lac_de_capitello': PlaceMeta([1, 2], 3, 6, ['adventure'], ['hike', 'warm', 'sun']),
    'lac_d_annecy': PlaceMeta([0, 1, 2], 1, 5, ['romance', 'family', 'calm'], ['water', 'sun', 'photo']),
    'region_des_4_lacs': PlaceMeta([0, 1, 2], 2, 3, ['calm'], ['hike', 'photo']),
    'massif_de_l_esterel': PlaceMeta([0, 2, 3], 2, 4, ['adventure', 'romance'], ['hike', 'sun', 'photo']),
    'montagne_sainte_victoire': PlaceMeta([0, 2], 3, 6, ['adventure'], ['hike', 'sun']),
    'pont_d_arc': PlaceMeta([0, 1, 2], 1, 2, ['family', 'adventure'], ['water', 'sun', 'photo']),
    'sillans_la_cascade': PlaceMeta([0, 1], 1, 2, ['calm', 'family'], ['hike', 'photo']),
    'reserve_de_scandola': PlaceMeta([0, 1, 2], 1, 4, ['adventure', 'romance'], ['sun', 'photo']),
    'aiguilles_de_bavella': PlaceMeta([0, 1, 2], 3, 5, ['adventure'], ['hike', 'sun', 'warm']),
    'cascades_du_herisson': PlaceMeta([0, 1, 2], 2, 3, ['calm', 'family'], ['hike', 'rain', 'photo']),
    'dragon_des_marees': PlaceMeta([0, 1, 2, 3], 1, 1, ['mystery', 'family'], ['photo', 'rain']),
    'eglise_saint_joseph_du_havre': PlaceMeta([0, 1, 2, 3], 1, 1, ['calm', 'mystery'], ['culture', 'photo']),
    'terrils_jumeaux_haillicourt': PlaceMeta([0, 1, 2, 3], 2, 2, ['adventure', 'family'], ['hike', 'photo']),
    'puits_tournants_frechencourt': PlaceMeta([0, 1, 2], 1, 1, ['mystery', 'calm'], ['rain', 'photo']),
    'hottee_du_diable_coincy': PlaceMeta([0, 1, 2, 3], 1, 2, ['mystery', 'family'], ['hike', 'photo']),
    'anse_castalia_anse_bertrand': PlaceMeta([0, 1, 2, 3], 1, 2, ['calm', 'romance'], ['water', 'sun']),
    'canyon_riviere_moustique_petit_bourg': PlaceMeta([0, 3], 3, 4, ['adventure'], ['water', 'hike', 'rain']),
    'anse_a_la_fontaine_capesterre': PlaceMeta([0, 1, 2, 3], 1, 2, ['calm', 'romance'], ['water', 'sun']),
    'foret_des_volcans_montagne_pelee': PlaceMeta([0, 3], 3, 5, ['adventure', 'mystery'], ['hike', 'rain']),
    'roche_verre_bouteille_dos_dane': PlaceMeta([1, 2], 2, 3, ['adventure'], ['hike', 'warm', 'photo']),
    'foret_des_makes': PlaceMeta([1, 2], 1, 3, ['calm', 'mystery'], ['hike', 'warm']),
    'trou_de_bone_mare': PlaceMeta([0, 1, 2, 3], 1, 2, ['calm', 'adventure'], ['water', 'sun', 'photo']),
    'parc_grandes_fougeres_farino': PlaceMeta([1, 2, 3], 2, 3, ['calm', 'family'], ['hike', 'rain']),
  };
}

// ---------------------------------------------------------------------------
//  MODÈLES, OUTILS
// ---------------------------------------------------------------------------
class LabPlace {
  final String key;
  final String name;
  final String desc;
  final String image;
  final String cat;
  const LabPlace({
    required this.key,
    required this.name,
    required this.desc,
    required this.image,
    required this.cat,
  });
}

class LabToolDef {
  final String id;
  final IconData icon;
  final Color color;
  final bool isNew;
  const LabToolDef(this.id, this.icon, this.color, {this.isNew = false});
}

const List<LabToolDef> kLabTools = [
  // ---- Carte de France (43 → 44) ----
  LabToolDef('map', Icons.map_rounded, Color(0xFF2DD4BF), isNew: true),
  LabToolDef('overseas', Icons.public_rounded, Color(0xFF38BDF8), isNew: true),
  // ---- 3 fonctionnalités de plus (41 → 43) ----
  LabToolDef('roadtrip', Icons.alt_route_rounded, Color(0xFF22D3EE), isNew: true),
  LabToolDef('golden', Icons.wb_twilight_rounded, Color(0xFFFF9F43), isNew: true),
  LabToolDef('stars', Icons.auto_awesome_rounded, Color(0xFF8AB4FF), isNew: true),
  // ---- 10 fonctionnalités de plus (31 → 40) ----
  LabToolDef('fund', Icons.savings_rounded, Color(0xFF4ADE80), isNew: true),
  LabToolDef('bingo', Icons.grid_view_rounded, Color(0xFFFF8A4C), isNew: true),
  LabToolDef('day', Icons.schedule_rounded, Color(0xFF22D3EE), isNew: true),
  LabToolDef('duel', Icons.sports_mma_rounded, Color(0xFFFF5C8A), isNew: true),
  LabToolDef('postcard', Icons.local_post_office_rounded, Color(0xFFFFC857), isNew: true),
  LabToolDef('memory', Icons.extension_rounded, Color(0xFFB69CFF), isNew: true),
  LabToolDef('calm', Icons.self_improvement_rounded, Color(0xFF2DD4BF), isNew: true),
  LabToolDef('wrapped', Icons.auto_graph_rounded, Color(0xFF8AB4FF), isNew: true),
  LabToolDef('moodlog', Icons.mood_rounded, Color(0xFFFFC857), isNew: true),
  LabToolDef('rating', Icons.star_rounded, Color(0xFFFF6B3D), isNew: true),
  // ---- 10 fonctionnalités inédites ----
  LabToolDef('dna', Icons.hub_rounded, Color(0xFF2DD4BF), isNew: true),
  LabToolDef('twin', Icons.people_alt_rounded, Color(0xFFFF8A4C), isNew: true),
  LabToolDef('escape', Icons.bolt_rounded, Color(0xFFFFC857), isNew: true),
  LabToolDef('month', Icons.calendar_month_rounded, Color(0xFF4ADE80), isNew: true),
  LabToolDef('capsule', Icons.lock_rounded, Color(0xFFB69CFF), isNew: true),
  LabToolDef('photoq', Icons.camera_alt_rounded, Color(0xFFFF5C8A), isNew: true),
  LabToolDef('palette', Icons.palette_rounded, Color(0xFF22D3EE), isNew: true),
  LabToolDef('trophy', Icons.emoji_events_rounded, Color(0xFFFFC857), isNew: true),
  LabToolDef('oracle', Icons.style_rounded, Color(0xFF8AB4FF), isNew: true),
  LabToolDef('duo', Icons.favorite_rounded, Color(0xFFFF5C8A), isNew: true),
  // ---- les 12 outils d'origine ----
  LabToolDef('roulette', Icons.casino_rounded, Color(0xFFFF8A4C)),
  LabToolDef('mood', Icons.mood_rounded, Color(0xFFFF5C8A)),
  LabToolDef('quiz', Icons.quiz_rounded, Color(0xFF8AB4FF)),
  LabToolDef('passport', Icons.workspace_premium_rounded, Color(0xFFFFC857)),
  LabToolDef('notes', Icons.edit_note_rounded, Color(0xFF4ADE80)),
  LabToolDef('planner', Icons.route_rounded, Color(0xFF22D3EE)),
  LabToolDef('compare', Icons.compare_arrows_rounded, Color(0xFFB69CFF)),
  LabToolDef('countdown', Icons.flight_takeoff_rounded, Color(0xFFFF8A4C)),
  LabToolDef('packing', Icons.luggage_rounded, Color(0xFF2DD4BF)),
  LabToolDef('streak', Icons.local_fire_department_rounded, Color(0xFFFF6B3D)),
  LabToolDef('export', Icons.ios_share_rounded, Color(0xFF8AB4FF)),
];

class LabEnv {
  final String lang;
  final Color color;
  final List<LabPlace> places;
  final List<String> favorites;
  final LabStore store;
  final void Function(String key) onOpen;

  const LabEnv({
    required this.lang,
    required this.color,
    required this.places,
    required this.favorites,
    required this.store,
    required this.onOpen,
  });

  bool get rtl => lang == 'ar';

  String tr(String key) => LabText.t(lang, key);

  String catLabel(String cat) => LuxCategory.shortLabel(cat, lang);

  LabPlace? place(String key) {
    for (final LabPlace p in places) {
      if (p.key == key) return p;
    }
    return null;
  }

  /// Ferme la feuille courante puis ouvre la fiche du lieu.
  void open(BuildContext ctx, String key) {
    Navigator.of(ctx).pop();
    onOpen(key);
  }
}

/// Convertit le mois calendaire actuel en saison.
///
/// `DateTime.now().month` renvoie un simple numéro de 1 (janvier) à
/// 12 (décembre) : ce sont CES numéros qui apparaissent ci-dessous,
/// pas des identifiants mystérieux. Par exemple 6 = juin, 7 = juillet,
/// 8 = août → ces trois mois forment l'« été ».
///
/// Saisons renvoyées (voir LabData.seasonKeys) :
///   0 = printemps (mars–mai)   · 1 = été (juin–août)
///   2 = automne (sept.–nov.)   · 3 = hiver (déc.–févr.)
String labCurrentMonthLabel(DateTime date, String lang) {
  const List<List<String>> names = [
    ['janvier', 'January', 'يناير'], ['février', 'February', 'فبراير'],
    ['mars', 'March', 'مارس'], ['avril', 'April', 'أبريل'],
    ['mai', 'May', 'مايو'], ['juin', 'June', 'يونيو'],
    ['juillet', 'July', 'يوليو'], ['août', 'August', 'أغسطس'],
    ['septembre', 'September', 'سبتمبر'], ['octobre', 'October', 'أكتوبر'],
    ['novembre', 'November', 'نوفمبر'], ['décembre', 'December', 'ديسمبر'],
  ];
  final int column = lang == 'ar' ? 2 : (lang == 'en' ? 1 : 0);
  return '${names[date.month - 1][column]} ${date.year}';
}

int labSeasonForMonth(int m) {
  if (m >= 3 && m <= 5) return 0; // mars, avril, mai → printemps
  if (m >= 6 && m <= 8) return 1; // juin, juillet, août → été
  if (m >= 9 && m <= 11) return 2; // septembre à novembre → automne
  return 3; // décembre, janvier, février → hiver
}

int labCurrentSeason() => labSeasonForMonth(DateTime.now().month);

int labDurationBucket(double h) => h <= 2 ? 1 : (h <= 4 ? 2 : 3);

String labHours(double h, String lang) {
  final String v = h == h.roundToDouble() ? h.toStringAsFixed(0) : h.toStringAsFixed(1);
  return lang == 'ar' ? '$v س' : '$v h';
}

String labFmtDate(DateTime d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year}';
}

int labDaysLeft(DateTime d) {
  final DateTime now = DateTime.now();
  final DateTime today = DateTime(now.year, now.month, now.day);
  final DateTime target = DateTime(d.year, d.month, d.day);
  return target.difference(today).inDays;
}

bool labPassesFilters(LabStore s, String key) {
  final PlaceMeta m = LabData.of(key);
  final int? sf = s.seasonFilter;
  if (sf != null) {
    final int season = sf == -1 ? labCurrentSeason() : sf;
    if (!m.seasons.contains(season)) return false;
  }
  if (s.effortFilter != 0 && m.effort != s.effortFilter) return false;
  if (s.durationFilter != 0 && labDurationBucket(m.hours) != s.durationFilter) return false;
  return true;
}

// ---- Recherche tolérante (distance de Levenshtein) ------------------------
int labLevenshtein(String a, String b) {
  if (a == b) return 0;
  if (a.isEmpty) return b.length;
  if (b.isEmpty) return a.length;
  List<int> prev = List<int>.generate(b.length + 1, (i) => i);
  for (int i = 1; i <= a.length; i++) {
    final List<int> cur = List<int>.filled(b.length + 1, 0);
    cur[0] = i;
    for (int j = 1; j <= b.length; j++) {
      final int cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
      cur[j] = math.min(math.min(cur[j - 1] + 1, prev[j] + 1), prev[j - 1] + cost);
    }
    prev = cur;
  }
  return prev[b.length];
}

/// [normText] et [normQuery] doivent déjà être normalisés (minuscules, sans accents).
bool labFuzzyContains(String normText, String normQuery) {
  if (normText.contains(normQuery)) return true;
  final RegExp splitter = RegExp(r"[\s\-'’,.:;!?()]+");
  final List<String> qs = normQuery.split(splitter).where((s) => s.isNotEmpty).toList();
  final List<String> ts = normText.split(splitter).where((s) => s.isNotEmpty).toList();
  if (qs.isEmpty) return true;
  for (final String q in qs) {
    final int tol = q.length <= 3 ? 0 : (q.length <= 6 ? 1 : 2);
    bool ok = false;
    for (final String w in ts) {
      if (w.contains(q)) {
        ok = true;
        break;
      }
      if (tol == 0) continue;
      final String head = w.length > q.length ? w.substring(0, q.length) : w;
      if (labLevenshtein(q, w) <= tol || labLevenshtein(q, head) <= tol) {
        ok = true;
        break;
      }
    }
    if (!ok) return false;
  }
  return true;
}

// ---------------------------------------------------------------------------
//  STOCKAGE LOCAL
// ---------------------------------------------------------------------------
class LabStore extends ChangeNotifier {
  List<String> visited = <String>[];
  Map<String, String> notes = <String, String>{};
  List<String> trip = <String>[];
  List<String> history = <String>[];
  List<String> packed = <String>[];
  String sort = 'default'; // default · az · za · fav · unvisited
  String layout = 'bento'; // bento · list · grid
  String postcardTheme = 'night'; // night · day (cartes postales de l'accueil)
  bool zen = false;
  bool fuzzy = true;
  int quizBest = 0;
  int streak = 0;
  int bestStreak = 0;
  DateTime? tripDate;

  // Nouveautés : capsule temporelle, défis photo, carte du jour
  String capsuleText = '';
  DateTime? capsuleOpenDate;
  DateTime? capsuleSealedOn;
  List<String> photoDays = <String>[];
  String oracleDay = '';
  String oracleCard = '';
  int fundGoal = 0;
  int fundSaved = 0;
  Map<String, int> ratings = <String, int>{};
  Map<String, String> moodLog = <String, String>{};
  int calmMinutes = 0;
  String duelChamp = '';
  int memBest = 0;

  // Filtres de session (non conservés)
  int? seasonFilter; // null = tous · -1 = en ce moment · 0..3
  int effortFilter = 0; // 0 = tous
  int durationFilter = 0; // 0 = tous

  // Nombre total de fois où l'application a été ouverte (incrémenté à
  // chaque appel de load(), donc une fois par lancement).
  int appOpenCount = 0;

  bool _disposed = false;

  int get activeFilters =>
      (seasonFilter != null ? 1 : 0) + (effortFilter != 0 ? 1 : 0) + (durationFilter != 0 ? 1 : 0);

  bool get hasCustomDisplay => activeFilters > 0 || sort != 'default' || layout != 'bento' || postcardTheme != 'night' || zen;

  /// Les badges « Nouveau » ne s'affichent que lors du tout premier
  /// lancement de l'appli. Dès la deuxième ouverture, ils disparaissent
  /// définitivement (même si l'utilisateur n'a jamais ouvert ces outils).
  bool get showNewBadges => appOpenCount <= 1;

  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  static String _ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> load() async {
    final SharedPreferences p = await SharedPreferences.getInstance();
    visited = List<String>.from(p.getStringList('lab_visited') ?? const <String>[]);
    trip = List<String>.from(p.getStringList('lab_trip') ?? const <String>[]);
    history = List<String>.from(p.getStringList('lab_history') ?? const <String>[]);
    packed = List<String>.from(p.getStringList('lab_packed') ?? const <String>[]);
    sort = p.getString('lab_sort') ?? 'default';
    layout = p.getString('lab_layout') ?? 'bento';
    postcardTheme = p.getString('lab_postcard_theme') ?? 'night';
    zen = p.getBool('lab_zen') ?? false;
    fuzzy = p.getBool('lab_fuzzy') ?? true;
    quizBest = p.getInt('lab_quiz_best') ?? 0;

    final String? rawNotes = p.getString('lab_notes');
    if (rawNotes != null && rawNotes.isNotEmpty) {
      try {
        final dynamic d = jsonDecode(rawNotes);
        if (d is Map) {
          notes = d.map((k, v) => MapEntry(k.toString(), v.toString()));
        }
      } catch (_) {}
    }

    final String? rawDate = p.getString('lab_trip_date');
    tripDate = rawDate == null ? null : DateTime.tryParse(rawDate);

    capsuleText = p.getString('lab_capsule_text') ?? '';
    final String? rawCap = p.getString('lab_capsule_date');
    capsuleOpenDate = rawCap == null ? null : DateTime.tryParse(rawCap);
    final String? rawSeal = p.getString('lab_capsule_sealed');
    capsuleSealedOn = rawSeal == null ? null : DateTime.tryParse(rawSeal);
    photoDays = List<String>.from(p.getStringList('lab_photo_days') ?? const <String>[]);
    oracleDay = p.getString('lab_oracle_day') ?? '';
    oracleCard = p.getString('lab_oracle_card') ?? '';
    fundGoal = p.getInt('lab_fund_goal') ?? 0;
    fundSaved = p.getInt('lab_fund_saved') ?? 0;
    calmMinutes = p.getInt('lab_calm_minutes') ?? 0;
    duelChamp = p.getString('lab_duel_champ') ?? '';
    memBest = p.getInt('lab_mem_best') ?? 0;
    final String? rawRat = p.getString('lab_ratings');
    if (rawRat != null && rawRat.isNotEmpty) {
      try {
        final dynamic d = jsonDecode(rawRat);
        if (d is Map) {
          ratings = d.map((k, v) => MapEntry(k.toString(), (v as num).toInt()));
        }
      } catch (_) {}
    }
    final String? rawMood = p.getString('lab_moodlog');
    if (rawMood != null && rawMood.isNotEmpty) {
      try {
        final dynamic d = jsonDecode(rawMood);
        if (d is Map) {
          moodLog = d.map((k, v) => MapEntry(k.toString(), v.toString()));
        }
      } catch (_) {}
    }

    // Série quotidienne
    final DateTime now = DateTime.now();
    final String today = _ymd(now);
    final String yesterday = _ymd(DateTime(now.year, now.month, now.day - 1));
    final String? last = p.getString('lab_last_open');
    final int prevStreak = p.getInt('lab_streak') ?? 0;
    if (last == today) {
      streak = prevStreak < 1 ? 1 : prevStreak;
    } else if (last == yesterday) {
      streak = prevStreak + 1;
    } else {
      streak = 1;
    }
    bestStreak = math.max(p.getInt('lab_best_streak') ?? 0, streak);
    await p.setString('lab_last_open', today);
    await p.setInt('lab_streak', streak);
    await p.setInt('lab_best_streak', bestStreak);

    // Compteur d'ouvertures : sert uniquement à savoir si on doit encore
    // afficher les badges « Nouveau » (voir showNewBadges ci-dessus).
    appOpenCount = (p.getInt('lab_open_count') ?? 0) + 1;
    await p.setInt('lab_open_count', appOpenCount);

    notifyListeners();
  }

  // ---- Visités ----
  Future<void> toggleVisited(String key) async {
    if (visited.contains(key)) {
      visited.remove(key);
    } else {
      visited.add(key);
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_visited', visited);
  }

  // ---- Notes ----
  Future<void> setNote(String key, String text) async {
    final String v = text.trim();
    if (v.isEmpty) {
      notes.remove(key);
    } else {
      notes[key] = v;
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_notes', jsonEncode(notes));
  }

  // ---- Itinéraire ----
  Future<void> _saveTrip() async {
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_trip', trip);
  }

  Future<void> toggleTrip(String key) async {
    if (trip.contains(key)) {
      trip.remove(key);
    } else {
      trip.add(key);
    }
    await _saveTrip();
  }

  Future<void> addTrip(String key) async {
    if (!trip.contains(key)) trip.add(key);
    await _saveTrip();
  }

  Future<void> addManyTrip(List<String> keys) async {
    for (final String k in keys) {
      if (!trip.contains(k)) trip.add(k);
    }
    await _saveTrip();
  }

  Future<void> removeTrip(String key) async {
    trip.remove(key);
    await _saveTrip();
  }

  Future<void> moveTrip(int oldIndex, int newIndex) async {
    if (oldIndex < 0 || oldIndex >= trip.length) return;
    int target = newIndex;
    if (target > oldIndex) target -= 1;
    final String item = trip.removeAt(oldIndex);
    trip.insert(target.clamp(0, trip.length).toInt(), item);
    await _saveTrip();
  }

  Future<void> clearTrip() async {
    trip.clear();
    await _saveTrip();
  }

  // ---- Historique de recherche ----
  Future<void> addHistory(String q) async {
    final String v = q.trim();
    if (v.length < 2) return;
    history.removeWhere((e) => e.toLowerCase() == v.toLowerCase());
    history.insert(0, v);
    if (history.length > 6) history = history.sublist(0, 6);
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_history', history);
  }

  Future<void> clearHistory() async {
    history = <String>[];
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_history', history);
  }

  // ---- Valise ----
  Future<void> togglePacked(String id) async {
    if (packed.contains(id)) {
      packed.remove(id);
    } else {
      packed.add(id);
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_packed', packed);
  }

  Future<void> clearPacked() async {
    packed = <String>[];
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_packed', packed);
  }

  // ---- Préférences d'affichage ----
  Future<void> setSort(String v) async {
    sort = v;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_sort', v);
  }

  Future<void> setPostcardTheme(String v) async {
    postcardTheme = v;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_postcard_theme', v);
  }

  Future<void> setLayout(String v) async {
    layout = v;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_layout', v);
  }

  Future<void> setZen(bool v) async {
    zen = v;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setBool('lab_zen', v);
  }

  Future<void> setFuzzy(bool v) async {
    fuzzy = v;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setBool('lab_fuzzy', v);
  }

  void setSeasonFilter(int? v) {
    seasonFilter = v;
    notifyListeners();
  }

  void setEffortFilter(int v) {
    effortFilter = v;
    notifyListeners();
  }

  void setDurationFilter(int v) {
    durationFilter = v;
    notifyListeners();
  }

  void resetFilters() {
    seasonFilter = null;
    effortFilter = 0;
    durationFilter = 0;
    notifyListeners();
  }

  // ---- Quiz / compte à rebours ----
  Future<void> setQuizBest(int score) async {
    if (score <= quizBest) return;
    quizBest = score;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setInt('lab_quiz_best', score);
  }

  Future<void> setTripDate(DateTime? d) async {
    tripDate = d;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    if (d == null) {
      await p.remove('lab_trip_date');
    } else {
      await p.setString('lab_trip_date', d.toIso8601String());
    }
  }

  // ---- Clé de jour (AAAA-MM-JJ) ----
  static String dayKey(DateTime d) => _ymd(d);

  // ---- Capsule temporelle ----
  Future<void> sealCapsule(String text, DateTime openOn) async {
    capsuleText = text.trim();
    capsuleOpenDate = openOn;
    capsuleSealedOn = DateTime.now();
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_capsule_text', capsuleText);
    await p.setString('lab_capsule_date', openOn.toIso8601String());
    await p.setString('lab_capsule_sealed', capsuleSealedOn!.toIso8601String());
  }

  Future<void> clearCapsule() async {
    capsuleText = '';
    capsuleOpenDate = null;
    capsuleSealedOn = null;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.remove('lab_capsule_text');
    await p.remove('lab_capsule_date');
    await p.remove('lab_capsule_sealed');
  }

  // ---- Défi photo du jour ----
  bool photoDoneToday() => photoDays.contains(_ymd(DateTime.now()));

  int get photoStreak {
    int n = 0;
    DateTime d = DateTime.now();
    if (!photoDays.contains(_ymd(d))) d = DateTime(d.year, d.month, d.day - 1);
    while (photoDays.contains(_ymd(d))) {
      n++;
      d = DateTime(d.year, d.month, d.day - 1);
    }
    return n;
  }

  Future<void> togglePhotoToday() async {
    final String today = _ymd(DateTime.now());
    if (photoDays.contains(today)) {
      photoDays.remove(today);
    } else {
      photoDays.add(today);
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setStringList('lab_photo_days', photoDays);
  }

  // ---- Carte du jour ----
  Future<void> setOracle(String day, String card) async {
    oracleDay = day;
    oracleCard = card;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_oracle_day', day);
    await p.setString('lab_oracle_card', card);
  }

  // ---- Remise à zéro de tout l'Atelier Voyage ----
  Future<void> resetAll() async {
    visited = <String>[];
    notes = <String, String>{};
    trip = <String>[];
    history = <String>[];
    packed = <String>[];
    sort = 'default';
    layout = 'bento';
    postcardTheme = 'night';
    zen = false;
    fuzzy = true;
    quizBest = 0;
    streak = 0;
    bestStreak = 0;
    tripDate = null;
    capsuleText = '';
    capsuleOpenDate = null;
    capsuleSealedOn = null;
    photoDays = <String>[];
    oracleDay = '';
    oracleCard = '';
    fundGoal = 0;
    fundSaved = 0;
    ratings = <String, int>{};
    moodLog = <String, String>{};
    calmMinutes = 0;
    duelChamp = '';
    memBest = 0;
    seasonFilter = null;
    effortFilter = 0;
    durationFilter = 0;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    for (final String k in p.getKeys().where((String k) => k.startsWith('lab_')).toList()) {
      await p.remove(k);
    }
  }

  // ---- Cagnotte voyage ----
  Future<void> setFund(int goal, int saved) async {
    fundGoal = goal;
    fundSaved = saved;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setInt('lab_fund_goal', goal);
    await p.setInt('lab_fund_saved', saved);
  }

  // ---- Notes des lieux ----
  Future<void> setRating(String key, int stars) async {
    if (stars <= 0) {
      ratings.remove(key);
    } else {
      ratings[key] = stars;
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_ratings', jsonEncode(ratings));
  }

  // ---- Journal d'humeur ----
  Future<void> setMoodToday(String id) async {
    final String today = _ymd(DateTime.now());
    if (moodLog[today] == id) {
      moodLog.remove(today);
    } else {
      moodLog[today] = id;
    }
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_moodlog', jsonEncode(moodLog));
  }

  // ---- Contemplation, duel, paires ----
  Future<void> addCalm(int minutes) async {
    calmMinutes += minutes;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setInt('lab_calm_minutes', calmMinutes);
  }

  Future<void> setDuelChamp(String key) async {
    duelChamp = key;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString('lab_duel_champ', key);
  }

  Future<void> setMemBest(int moves) async {
    if (memBest > 0 && moves >= memBest) return;
    memBest = moves;
    notifyListeners();
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setInt('lab_mem_best', moves);
  }
}

// ---------------------------------------------------------------------------
//  PETITS COMPOSANTS PARTAGÉS
// ---------------------------------------------------------------------------
Widget labImage(String path, {double? width, double? height, double radius = 16}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      cacheWidth: 700,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: ModernTheme.surface,
        child: const Icon(Icons.image_not_supported_rounded, color: ModernTheme.textMuted),
      ),
    ),
  );
}

Widget labLabel(IconData icon, String text, Color color) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: LuxText(
            text,
            style: const TextStyle(
              color: ModernTheme.textLight,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    ),
  );
}

class LabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  final IconData? icon;

  const LabChip({
    super.key,
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: selected ? color : Colors.white.withOpacity(0.1),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: selected ? color : ModernTheme.textMuted),
              const SizedBox(width: 6),
            ],
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: LuxText(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : ModernTheme.textMuted,
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final bool filled;

  const LabButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.filled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: LuxPress(
        onTap: onTap == null
            ? null
            : () {
          HapticFeedback.selectionClick();
          onTap!();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: filled ? luxGradient(color) : null,
            color: filled ? null : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: filled ? Colors.transparent : Colors.white.withOpacity(0.12),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 19, color: filled ? Colors.white : color),
              const SizedBox(width: 8),
              Flexible(
                child: LuxText(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LabActionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  const LabActionTile({
    super.key,
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: LuxGlass(
        radius: 22,
        fillOpacity: 0.05,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: color.withOpacity(0.16),
                border: Border.all(color: color.withOpacity(0.4), width: 1),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: LuxText(
                label,
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LabPlaceRow extends StatelessWidget {
  final LabEnv env;
  final LabPlace place;
  final Widget? trailing;
  final VoidCallback? onTap;
  final String? subtitle;

  const LabPlaceRow({
    super.key,
    required this.env,
    required this.place,
    this.trailing,
    this.onTap,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final Color c = LuxCategory.color(place.cat);
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(
        radius: 20,
        fillOpacity: 0.05,
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            labImage(place.image, width: 56, height: 56, radius: 14),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LuxText(
                    place.name,
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  LuxText(
                    subtitle ?? env.catLabel(place.cat),
                    style: TextStyle(
                      color: subtitle == null ? c : ModernTheme.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Grande carte image + titre (roulette, lieu du jour).
class LabHeroCard extends StatelessWidget {
  final LabEnv env;
  final LabPlace place;
  const LabHeroCard({super.key, required this.env, required this.place});

  @override
  Widget build(BuildContext context) {
    final Color c = LuxCategory.color(place.cat);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: c.withOpacity(0.6), width: 1.4),
        boxShadow: [BoxShadow(color: c.withOpacity(0.25), blurRadius: 22, offset: const Offset(0, 8))],
      ),
      child: Stack(
        children: [
          labImage(place.image, width: double.infinity, height: 230, radius: 28),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: 18,
            end: 18,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                LuxText(
                  place.name,
                  style: luxDisplay(22, rtl: env.rtl, height: 1.1, letterSpacing: -0.4),
                ),
                const SizedBox(height: 5),
                LuxText(
                  place.desc,
                  style: TextStyle(color: Colors.white.withOpacity(0.78), fontSize: 12.5, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LabToolCard extends StatelessWidget {
  final LabEnv env;
  final LabToolDef def;
  final bool compact;
  final VoidCallback onTap;

  const LabToolCard({
    super.key,
    required this.env,
    required this.def,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    // Le badge ne doit apparaître qu'au tout premier lancement de l'appli ;
    // dès la deuxième ouverture, env.store.showNewBadges devient false.
    final bool showNew = def.isNew && env.store.showNewBadges;
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: LuxGlass(
        radius: 22,
        fillOpacity: 0.06,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: compact ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: def.color.withOpacity(0.16),
                    border: Border.all(color: def.color.withOpacity(0.45), width: 1),
                  ),
                  child: Icon(def.icon, color: def.color, size: 21),
                ),
                if (showNew)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ModernTheme.gold,
                    ),
                    child: LuxText(
                      env.tr('newBadge'),
                      style: const TextStyle(
                        color: Color(0xFF0A0B14),
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
              ],
            ),
            if (!compact) const SizedBox(height: 10),
            LuxText(
              env.tr('tool_${def.id}'),
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
            if (!compact) ...[
              const SizedBox(height: 4),
              LuxText(
                env.tr('tool_${def.id}_d'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5, height: 1.35),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  CADRE DES FEUILLES (même style que la feuille de réglages)
// ---------------------------------------------------------------------------
Future<T?> labShowFrame<T>(
    BuildContext context,
    LabEnv env, {
      required IconData icon,
      required Color color,
      required String title,
      String? subtitle,
      required WidgetBuilder builder,
    }) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.6),
    isScrollControlled: true,
    builder: (sheetContext) {
      final MediaQueryData mq = MediaQuery.of(sheetContext);
      return Directionality(
        textDirection: env.rtl ? TextDirection.rtl : TextDirection.ltr,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
            child: Container(
              constraints: BoxConstraints(maxHeight: mq.size.height * 0.88),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ModernTheme.surfaceCard.withOpacity(0.95),
                    ModernTheme.background.withOpacity(0.98),
                  ],
                ),
                border: Border(top: BorderSide(color: Colors.white.withOpacity(0.14), width: 1)),
              ),
              // Tout le contenu de l'Atelier défile ensemble :
              // la poignée, le titre et la croix ne restent plus fixes en haut.
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    Center(
                      child: Container(
                        width: 44,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 18, 22, 14),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: color.withOpacity(0.16),
                              border: Border.all(color: color.withOpacity(0.45), width: 1),
                            ),
                            child: Icon(icon, color: color, size: 24),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                LuxText(
                                  title,
                                  style: luxDisplay(22, rtl: env.rtl, letterSpacing: -0.4),
                                ),
                                if (subtitle != null) ...[
                                  const SizedBox(height: 3),
                                  LuxText(
                                    subtitle,
                                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          LuxPress(
                            onTap: () => Navigator.of(sheetContext).pop(),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                              ),
                              child: const Icon(Icons.close_rounded, color: ModernTheme.textLight, size: 19),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(22, 4, 22, 24 + mq.padding.bottom),
                      child: builder(sheetContext),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

Future<LabPlace?> labPickPlace(BuildContext context, LabEnv env, {String? exclude}) {
  return labShowFrame<LabPlace>(
    context,
    env,
    icon: Icons.place_rounded,
    color: env.color,
    title: env.tr('pick'),
    builder: (ctx) => Column(
      children: [
        for (final LabPlace p in env.places)
          if (p.key != exclude)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: LabPlaceRow(env: env, place: p, onTap: () => Navigator.of(ctx).pop(p)),
            ),
      ],
    ),
  );
}

// ---------------------------------------------------------------------------
//  POINT D'ENTRÉE DES OUTILS
// ---------------------------------------------------------------------------
Future<void> labOpenTool(BuildContext context, LabEnv env, String tool) async {
  if (tool == 'hub') {
    await labShowFrame<void>(
      context,
      env,
      icon: Icons.auto_awesome_rounded,
      color: ModernTheme.gold,
      title: env.tr('labTitle'),
      subtitle: env.tr('labSub'),
      builder: (ctx) => _LabHub(env: env, rootContext: context),
    );
    return;
  }

  final LabToolDef def = kLabTools.firstWhere((d) => d.id == tool, orElse: () => kLabTools.first);
  late final WidgetBuilder builder;
  switch (tool) {
    case 'roulette':
      builder = (ctx) => _LabRoulette(env: env);
      break;
    case 'mood':
      builder = (ctx) => _LabMood(env: env);
      break;
    case 'quiz':
      builder = (ctx) => _LabQuiz(env: env);
      break;
    case 'passport':
      builder = (ctx) => _LabPassport(env: env);
      break;
    case 'notes':
      builder = (ctx) => _LabNotes(env: env);
      break;
    case 'planner':
      builder = (ctx) => _LabPlanner(env: env);
      break;
    case 'compare':
      builder = (ctx) => _LabCompare(env: env);
      break;
    case 'countdown':
      builder = (ctx) => _LabCountdown(env: env);
      break;
    case 'packing':
      builder = (ctx) => _LabPacking(env: env);
      break;
    case 'streak':
      builder = (ctx) => _LabStreak(env: env);
      break;
    case 'export':
      builder = (ctx) => _LabExport(env: env);
      break;
    case 'dna':
      builder = (ctx) => _LabDna(env: env);
      break;
    case 'twin':
      builder = (ctx) => _LabTwin(env: env);
      break;
    case 'escape':
      builder = (ctx) => _LabEscape(env: env);
      break;
    case 'month':
      builder = (ctx) => _LabMonth(env: env);
      break;
    case 'capsule':
      builder = (ctx) => _LabCapsule(env: env);
      break;
    case 'photoq':
      builder = (ctx) => _LabPhotoQuest(env: env);
      break;
    case 'palette':
      builder = (ctx) => _LabPalette(env: env);
      break;
    case 'trophy':
      builder = (ctx) => _LabTrophy(env: env);
      break;
    case 'oracle':
      builder = (ctx) => _LabOracle(env: env);
      break;
    case 'duo':
      builder = (ctx) => _LabDuo(env: env);
      break;
    case 'fund':
      builder = (ctx) => _LabFund(env: env);
      break;
    case 'bingo':
      builder = (ctx) => _LabBingo(env: env);
      break;
    case 'day':
      builder = (ctx) => _LabDay(env: env);
      break;
    case 'duel':
      builder = (ctx) => _LabDuel(env: env);
      break;
    case 'postcard':
      builder = (ctx) => _LabPostcard(env: env);
      break;
    case 'memory':
      builder = (ctx) => _LabMemory(env: env);
      break;
    case 'calm':
      builder = (ctx) => _LabCalm(env: env);
      break;
    case 'wrapped':
      builder = (ctx) => _LabWrapped(env: env);
      break;
    case 'moodlog':
      builder = (ctx) => _LabMoodLog(env: env);
      break;
    case 'rating':
      builder = (ctx) => _LabRating(env: env);
      break;
    case 'roadtrip':
      builder = (ctx) => _LabRoadTrip(env: env);
      break;
    case 'golden':
      builder = (ctx) => _LabGolden(env: env);
      break;
    case 'stars':
      builder = (ctx) => _LabStars(env: env);
      break;
    case 'map':
      builder = (ctx) => _LabMap(env: env, initialTrip: env.store.trip.isNotEmpty);
      break;
    case 'overseas':
      builder = (ctx) => _LabOverseasMap(env: env);
      break;
    default:
      builder = (ctx) => _LabDisplay(env: env);
      break;
  }

  await labShowFrame<void>(
    context,
    env,
    icon: def.icon,
    color: def.color,
    title: env.tr('tool_${def.id}'),
    subtitle: env.tr('tool_${def.id}_d'),
    builder: builder,
  );
}

// ---------------------------------------------------------------------------
//  MENU RAPIDE (appui long sur un lieu) : visité · itinéraire · note
// ---------------------------------------------------------------------------
Future<void> labShowQuickMenu(BuildContext context, LabEnv env, LabPlace place) {
  return labShowFrame<void>(
    context,
    env,
    icon: LuxCategory.icon(place.cat),
    color: LuxCategory.color(place.cat),
    title: place.name,
    subtitle: env.catLabel(place.cat),
    builder: (ctx) => AnimatedBuilder(
      animation: env.store,
      builder: (context, _) {
        final LabStore s = env.store;
        final bool isVisited = s.visited.contains(place.key);
        final bool inTrip = s.trip.contains(place.key);
        final bool hasNote = s.notes.containsKey(place.key);
        return Column(
          children: [
            LabActionTile(
              icon: Icons.open_in_new_rounded,
              color: env.color,
              label: env.tr('qOpen'),
              onTap: () => env.open(ctx, place.key),
            ),
            const SizedBox(height: 10),
            LabActionTile(
              icon: isVisited ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
              color: const Color(0xFF4ADE80),
              label: isVisited ? env.tr('unmarkVisited') : env.tr('markVisited'),
              onTap: () => s.toggleVisited(place.key),
            ),
            const SizedBox(height: 10),
            LabActionTile(
              icon: inTrip ? Icons.remove_road_rounded : Icons.add_road_rounded,
              color: const Color(0xFF22D3EE),
              label: inTrip ? env.tr('removeFromTrip') : env.tr('addToTrip'),
              onTap: () => s.toggleTrip(place.key),
            ),
            const SizedBox(height: 10),
            LabActionTile(
              icon: Icons.edit_note_rounded,
              color: ModernTheme.gold,
              label: hasNote ? env.tr('editNote') : env.tr('addNote'),
              onTap: () => labEditNote(ctx, env, place),
            ),
          ],
        );
      },
    ),
  );
}

Future<void> labEditNote(BuildContext context, LabEnv env, LabPlace place) async {
  final String? res = await showDialog<String>(
    context: context,
    builder: (ctx) => _LabNoteDialog(
      env: env,
      place: place,
      initial: env.store.notes[place.key] ?? '',
    ),
  );
  if (res != null) {
    await env.store.setNote(place.key, res);
  }
}

class _LabNoteDialog extends StatefulWidget {
  final LabEnv env;
  final LabPlace place;
  final String initial;
  const _LabNoteDialog({required this.env, required this.place, required this.initial});

  @override
  State<_LabNoteDialog> createState() => _LabNoteDialogState();
}

class _LabNoteDialogState extends State<_LabNoteDialog> {
  late final TextEditingController _c = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    return Directionality(
      textDirection: env.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        backgroundColor: ModernTheme.surfaceCard,
        insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.place.name,
                style: luxDisplay(20, rtl: env.rtl, letterSpacing: -0.3),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _c,
                autofocus: true,
                minLines: 4,
                maxLines: 7,
                maxLength: 600,
                cursorColor: env.color,
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 14.5, height: 1.45),
                decoration: InputDecoration(
                  hintText: env.tr('noteHint'),
                  hintStyle: const TextStyle(color: ModernTheme.textMuted, fontSize: 14),
                  counterStyle: const TextStyle(color: ModernTheme.textMuted),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (widget.initial.isNotEmpty)
                    LabButton(
                      label: env.tr('delete'),
                      icon: Icons.delete_outline_rounded,
                      color: ModernTheme.secondaryAccent,
                      filled: false,
                      onTap: () => Navigator.of(context).pop(''),
                    ),
                  LabButton(
                    label: env.tr('cancel'),
                    icon: Icons.close_rounded,
                    color: ModernTheme.textMuted,
                    filled: false,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  LabButton(
                    label: env.tr('save'),
                    icon: Icons.check_rounded,
                    color: env.color,
                    onTap: () => Navigator.of(context).pop(_c.text),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  HUB
// ---------------------------------------------------------------------------
class _LabHub extends StatefulWidget {
  final LabEnv env;
  final BuildContext rootContext;
  const _LabHub({required this.env, required this.rootContext});

  @override
  State<_LabHub> createState() => _LabHubState();
}

class _LabHubState extends State<_LabHub> {
  int _theme = 0;

  static const List<List<String>> _names = [
    ['Préparer', 'Prepare', 'استعدّ'],
    ['Explorer', 'Explore', 'استكشف'],
    ['Jouer', 'Play', 'العب'],
    ['Souvenirs', 'Memories', 'ذكريات'],
  ];
  static const List<String> _ids = [
    'roadtrip planner countdown packing fund compare duo export',
    'map overseas golden stars month roulette mood day duel oracle',
    'quiz bingo memory escape photoq twin dna palette',
    'passport notes postcard capsule wrapped moodlog rating trophy streak calm display',
  ];

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final int l = env.lang == 'en' ? 1 : (env.lang == 'ar' ? 2 : 0);
    final List<LabToolDef> tools = [
      for (final String id in _ids[_theme].split(' '))
        ...kLabTools.where((d) => d.id == id),
    ];
    return Column(
      children: [
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (int i = 0; i < _names.length; i++)
            ChoiceChip(label: Text(_names[i][l]), selected: i == _theme, onSelected: (_) => setState(() => _theme = i)),
        ]),
        const SizedBox(height: 12),
        GridView.builder(
          key: ValueKey<int>(_theme),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: tools.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width >= 700 ? 3 : 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            mainAxisExtent: 68,
          ),
          itemBuilder: (context, i) {
            final LabToolDef def = tools[i];
            final bool showNew = def.isNew && env.store.showNewBadges;
            return LuxPress(
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.of(context).pop();
                labOpenTool(widget.rootContext, env, def.id);
              },
              child: LuxGlass(
                radius: 16,
                fillOpacity: 0.055,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: def.color.withOpacity(0.16),
                        border: Border.all(color: def.color.withOpacity(0.42)),
                      ),
                      child: Icon(def.icon, color: def.color, size: 19),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: LuxText(
                        env.tr('tool_${def.id}'),
                        maxLines: 2,
                        style: const TextStyle(
                          color: ModernTheme.textLight,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                    ),
                    if (showNew) ...[
                      const SizedBox(width: 3),
                      Icon(Icons.fiber_new_rounded, color: ModernTheme.gold, size: 17),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        _LabResetAll(env: env),
      ],
    );
  }
}

/// Grille découpée en pages, avec flèches : remplace le défilement vertical.
class LuxPager extends StatefulWidget {
  final int count;
  final int? columns;
  final double minHeight;
  final Color color;
  final Widget Function(int index, double height) builder;
  const LuxPager({super.key, required this.count, required this.color, required this.minHeight, required this.builder, this.columns});

  @override
  State<LuxPager> createState() => _LuxPagerState();
}

class _LuxPagerState extends State<LuxPager> {
  final PageController _c = PageController();
  int _page = 0;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _go(int p) => _c.animateToPage(p, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      final int cols = widget.columns ?? (box.maxWidth >= 700 ? 4 : 2);
      final double h = math.max(0, box.maxHeight - 48);
      final int rows = math.max(1, h ~/ widget.minHeight);
      final int per = rows * cols;
      final int pages = (widget.count / per).ceil();
      final double cell = math.max(0, (h - (rows - 1) * 8) / rows);
      final int page = math.min(_page, math.max(0, pages - 1));
      return Column(children: [
        SizedBox(
          height: h,
          child: PageView.builder(
            controller: _c,
            itemCount: pages,
            onPageChanged: (p) => setState(() => _page = p),
            itemBuilder: (context, p) => Column(children: [
              for (int r = 0; r < rows; r++) ...[
                if (r > 0) const SizedBox(height: 8),
                SizedBox(
                  height: cell,
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (int k = 0; k < cols; k++) ...[
                      if (k > 0) const SizedBox(width: 8),
                      Expanded(
                        child: p * per + r * cols + k < widget.count
                            ? widget.builder(p * per + r * cols + k, cell)
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ]),
                ),
              ],
            ]),
          ),
        ),
        SizedBox(
          height: 48,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(onPressed: page > 0 ? () => _go(page - 1) : null, icon: const Icon(Icons.chevron_left_rounded), color: widget.color),
            IconButton(onPressed: page < pages - 1 ? () => _go(page + 1) : null, icon: const Icon(Icons.chevron_right_rounded), color: widget.color),
          ]),
        ),
      ]);
    });
  }
}

class _LabResetAll extends StatefulWidget {
  final LabEnv env;
  const _LabResetAll({required this.env});

  @override
  State<_LabResetAll> createState() => _LabResetAllState();
}

class _LabResetAllState extends State<_LabResetAll> {
  bool _confirm = false;

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labLabel(Icons.restart_alt_rounded, env.tr('resetAllT'), env.color),
        LuxText(
          env.tr('resetAllD'),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, height: 1.4),
        ),
        const SizedBox(height: 12),
        if (_confirm)
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              LabButton(
                label: env.tr('resetAllOk'),
                icon: Icons.delete_sweep_rounded,
                color: env.color,
                onTap: () {
                  unawaited(env.store.resetAll());
                  setState(() => _confirm = false);
                },
              ),
              LabButton(
                label: env.tr('fundCancel'),
                icon: Icons.close_rounded,
                color: env.color,
                filled: false,
                onTap: () => setState(() => _confirm = false),
              ),
            ],
          )
        else
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: LabButton(
              label: env.tr('resetAllT'),
              icon: Icons.delete_sweep_rounded,
              color: env.color,
              filled: false,
              onTap: () => setState(() => _confirm = true),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  3·4·5·6·7·8·1  AFFICHAGE & FILTRES
// ---------------------------------------------------------------------------
class _LabSwitch extends StatelessWidget {
  final LabEnv env;
  final IconData icon;
  final String title;
  final String desc;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _LabSwitch({
    required this.env,
    required this.icon,
    required this.title,
    required this.desc,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LuxGlass(
      radius: 22,
      fillOpacity: 0.05,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
      child: Row(
        children: [
          Icon(icon, color: env.color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LuxText(
                  title,
                  style: const TextStyle(
                    color: ModernTheme.textLight,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                LuxText(
                  desc,
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.35),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: env.color,
            onChanged: (v) {
              HapticFeedback.selectionClick();
              onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}

class _LabDisplay extends StatelessWidget {
  final LabEnv env;
  const _LabDisplay({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    final Color c = env.color;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LabSwitch(
              env: env,
              icon: Icons.self_improvement_rounded,
              title: env.tr('zen'),
              desc: env.tr('zenDesc'),
              value: s.zen,
              onChanged: s.setZen,
            ),
            const SizedBox(height: 10),
            _LabSwitch(
              env: env,
              icon: Icons.spellcheck_rounded,
              title: env.tr('fuzzy'),
              desc: env.tr('fuzzyDesc'),
              value: s.fuzzy,
              onChanged: s.setFuzzy,
            ),
            const SizedBox(height: 24),
            labLabel(Icons.sort_rounded, env.tr('sortLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final List<String> o in const [
                  ['default', 'sortDefault'],
                  ['az', 'sortAz'],
                  ['za', 'sortZa'],
                  ['fav', 'sortFav'],
                  ['unvisited', 'sortNew'],
                ])
                  LabChip(
                    label: env.tr(o[1]),
                    selected: s.sort == o[0],
                    color: c,
                    onTap: () => s.setSort(o[0]),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            labLabel(Icons.grid_view_rounded, env.tr('layoutLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(
                  label: env.tr('layoutBento'),
                  icon: Icons.dashboard_rounded,
                  selected: s.layout == 'bento',
                  color: c,
                  onTap: () => s.setLayout('bento'),
                ),
                LabChip(
                  label: env.tr('layoutList'),
                  icon: Icons.view_agenda_rounded,
                  selected: s.layout == 'list',
                  color: c,
                  onTap: () => s.setLayout('list'),
                ),
                LabChip(
                  label: env.tr('layoutGrid'),
                  icon: Icons.grid_view_rounded,
                  selected: s.layout == 'grid',
                  color: c,
                  onTap: () => s.setLayout('grid'),
                ),
              ],
            ),
            const SizedBox(height: 22),
            labLabel(Icons.local_post_office_rounded, env.tr('pcModeLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(
                  label: env.tr('pcModeNight'),
                  icon: Icons.nightlight_round,
                  selected: s.postcardTheme == 'night',
                  color: c,
                  onTap: () => s.setPostcardTheme('night'),
                ),
                LabChip(
                  label: env.tr('pcModeDay'),
                  icon: Icons.wb_sunny_rounded,
                  selected: s.postcardTheme == 'day',
                  color: c,
                  onTap: () => s.setPostcardTheme('day'),
                ),
              ],
            ),
            const SizedBox(height: 22),
            labLabel(Icons.wb_sunny_rounded, env.tr('seasonLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(
                  label: env.tr('filterAny'),
                  selected: s.seasonFilter == null,
                  color: c,
                  onTap: () => s.setSeasonFilter(null),
                ),
                LabChip(
                  label: env.tr('nowSeason'),
                  icon: Icons.schedule_rounded,
                  selected: s.seasonFilter == -1,
                  color: c,
                  onTap: () => s.setSeasonFilter(-1),
                ),
                for (int i = 0; i < 4; i++)
                  LabChip(
                    label: env.tr(LabData.seasonKeys[i]),
                    selected: s.seasonFilter == i,
                    color: c,
                    onTap: () => s.setSeasonFilter(i),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            labLabel(Icons.hiking_rounded, env.tr('effortLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(
                  label: env.tr('filterAny'),
                  selected: s.effortFilter == 0,
                  color: c,
                  onTap: () => s.setEffortFilter(0),
                ),
                for (int i = 1; i <= 3; i++)
                  LabChip(
                    label: env.tr('effort$i'),
                    selected: s.effortFilter == i,
                    color: c,
                    onTap: () => s.setEffortFilter(i),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            labLabel(Icons.timer_rounded, env.tr('durationLabel'), c),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(
                  label: env.tr('filterAny'),
                  selected: s.durationFilter == 0,
                  color: c,
                  onTap: () => s.setDurationFilter(0),
                ),
                for (int i = 1; i <= 3; i++)
                  LabChip(
                    label: env.tr('dur$i'),
                    selected: s.durationFilter == i,
                    color: c,
                    onTap: () => s.setDurationFilter(i),
                  ),
              ],
            ),
            if (s.activeFilters > 0) ...[
              const SizedBox(height: 24),
              Center(
                child: LabButton(
                  label: env.tr('resetFilters'),
                  icon: Icons.restart_alt_rounded,
                  color: ModernTheme.secondaryAccent,
                  filled: false,
                  onTap: s.resetFilters,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  10  ROULETTE « SURPRENDS-MOI »
// ---------------------------------------------------------------------------
class _LabRoulette extends StatefulWidget {
  final LabEnv env;
  const _LabRoulette({required this.env});

  @override
  State<_LabRoulette> createState() => _LabRouletteState();
}

class _LabRouletteState extends State<_LabRoulette> {
  final math.Random _rnd = math.Random();
  LabPlace? _current;
  bool _spinning = false;
  bool _landed = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _spin() {
    if (_spinning || widget.env.places.isEmpty) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _spinning = true;
      _landed = false;
    });
    int step = 0;
    const int total = 18;
    void tick() {
      if (!mounted) return;
      setState(() => _current = widget.env.places[_rnd.nextInt(widget.env.places.length)]);
      HapticFeedback.selectionClick();
      step++;
      if (step >= total) {
        setState(() {
          _spinning = false;
          _landed = true;
        });
        HapticFeedback.heavyImpact();
        return;
      }
      _timer = Timer(Duration(milliseconds: 60 + step * step * 2), tick);
    }

    tick();
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? p = _current;
    return Column(
      children: [
        if (p != null)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: _spinning ? 0.75 : 1,
            child: LabHeroCard(env: env, place: p),
          )
        else
          LuxGlass(
            radius: 28,
            height: 230,
            alignment: Alignment.center,
            child: Icon(Icons.casino_rounded, size: 64, color: env.color.withOpacity(0.8)),
          ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: LabButton(
                label: p == null ? env.tr('spin') : env.tr('spinAgain'),
                icon: Icons.casino_rounded,
                color: env.color,
                onTap: _spinning ? null : _spin,
              ),
            ),
            if (_landed && p != null) ...[
              const SizedBox(width: 10),
              Expanded(
                child: LabButton(
                  label: env.tr('discoverPlace'),
                  icon: Icons.north_east_rounded,
                  color: LuxCategory.color(p.cat),
                  filled: false,
                  onTap: () => env.open(context, p.key),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  11  HUMEUR DU JOUR
// ---------------------------------------------------------------------------
class _LabMood extends StatefulWidget {
  final LabEnv env;
  const _LabMood({required this.env});

  @override
  State<_LabMood> createState() => _LabMoodState();
}

class _LabMoodState extends State<_LabMood> {
  String? _mood;

  static const List<List<dynamic>> _moods = [
    ['calm', Icons.spa_rounded],
    ['adventure', Icons.hiking_rounded],
    ['romance', Icons.favorite_rounded],
    ['mystery', Icons.nights_stay_rounded],
    ['family', Icons.family_restroom_rounded],
  ];

  List<LabPlace> _results() {
    final LabEnv env = widget.env;
    final int season = labCurrentSeason();
    final List<MapEntry<double, LabPlace>> scored = [];
    for (int i = 0; i < env.places.length; i++) {
      final LabPlace p = env.places[i];
      final PlaceMeta m = LabData.of(p.key);
      if (!m.moods.contains(_mood)) continue;
      double sc = 10;
      if (m.seasons.contains(season)) sc += 5;
      if (!env.store.visited.contains(p.key)) sc += 3;
      sc -= i * 0.001;
      scored.add(MapEntry<double, LabPlace>(sc, p));
    }
    scored.sort((a, b) => b.key.compareTo(a.key));
    return [for (final e in scored.take(3)) e.value];
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final List<LabPlace> res = _mood == null ? <LabPlace>[] : _results();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labLabel(Icons.mood_rounded, env.tr('moodQ'), env.color),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final List<dynamic> m in _moods)
              LabChip(
                label: env.tr('mood_${m[0]}'),
                icon: m[1] as IconData,
                selected: _mood == m[0],
                color: env.color,
                onTap: () => setState(() => _mood = m[0] as String),
              ),
          ],
        ),
        if (res.isNotEmpty) ...[
          const SizedBox(height: 24),
          labLabel(Icons.auto_awesome_rounded, env.tr('moodFor'), ModernTheme.gold),
          for (final LabPlace p in res)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LabPlaceRow(
                env: env,
                place: p,
                subtitle: p.desc,
                trailing: Icon(
                  env.rtl ? Icons.north_west_rounded : Icons.north_east_rounded,
                  color: ModernTheme.textMuted,
                  size: 18,
                ),
                onTap: () => env.open(context, p.key),
              ),
            ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  12  QUIZ « DEVINE LE LIEU »
// ---------------------------------------------------------------------------
class _LabQuiz extends StatefulWidget {
  final LabEnv env;
  const _LabQuiz({required this.env});

  @override
  State<_LabQuiz> createState() => _LabQuizState();
}

class _LabQuizState extends State<_LabQuiz> {
  List<LabPlace> _qs = <LabPlace>[];
  List<List<LabPlace>> _opts = <List<LabPlace>>[];
  int _i = 0;
  int _score = 0;
  String? _picked;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    final math.Random r = math.Random();
    final List<LabPlace> all = widget.env.places;
    final List<LabPlace> pool = List<LabPlace>.from(all)..shuffle(r);
    _qs = pool.take(5).toList();
    _opts = <List<LabPlace>>[];
    for (final LabPlace q in _qs) {
      final List<LabPlace> others = List<LabPlace>.from(all)
        ..removeWhere((p) => p.key == q.key)
        ..shuffle(r);
      final List<LabPlace> o = <LabPlace>[q, ...others.take(3)]..shuffle(r);
      _opts.add(o);
    }
    _i = 0;
    _score = 0;
    _picked = null;
    _done = false;
  }

  void _pick(LabPlace p) {
    if (_picked != null) return;
    final bool ok = p.key == _qs[_i].key;
    HapticFeedback.selectionClick();
    setState(() {
      _picked = p.key;
      if (ok) _score++;
    });
  }

  void _next() {
    if (_i >= _qs.length - 1) {
      setState(() => _done = true);
      widget.env.store.setQuizBest(_score);
      return;
    }
    setState(() {
      _i++;
      _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    const Color good = Color(0xFF4ADE80);
    const Color bad = ModernTheme.secondaryAccent;

    if (_qs.length < 2) return const SizedBox.shrink();

    if (_done) {
      return Column(
        children: [
          const SizedBox(height: 8),
          LuxText('$_score / ${_qs.length}', style: luxDisplay(64, rtl: env.rtl)),
          const SizedBox(height: 6),
          LuxText(
            env.tr('quizDone'),
            style: const TextStyle(color: ModernTheme.textLight, fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          LuxText(
            '${env.tr('quizBest')} : ${env.store.quizBest} / ${_qs.length}',
            style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5),
          ),
          const SizedBox(height: 22),
          LabButton(
            label: env.tr('quizReplay'),
            icon: Icons.replay_rounded,
            color: env.color,
            onTap: () => setState(_start),
          ),
        ],
      );
    }

    final LabPlace q = _qs[_i];
    final Color catColor = LuxCategory.color(q.cat);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            LuxText(
              '${env.tr('quizQuestion')} ${_i + 1}/${_qs.length}',
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            LuxText(
              '${env.tr('quizScore')} : $_score',
              style: TextStyle(color: env.color, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LuxGlass(
          radius: 24,
          fillOpacity: 0.06,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LuxCategory.icon(q.cat), color: catColor, size: 16),
                  const SizedBox(width: 6),
                  LuxText(
                    env.catLabel(q.cat),
                    style: TextStyle(color: catColor, fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LuxText(
                env.tr('quizQ'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
              ),
              const SizedBox(height: 6),
              LuxText(
                q.desc,
                style: luxDisplay(19, rtl: env.rtl, height: 1.25, letterSpacing: -0.2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (final LabPlace o in _opts[_i])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Builder(
              builder: (context) {
                final bool answered = _picked != null;
                final bool isRight = o.key == q.key;
                final bool isPicked = _picked == o.key;
                Color border = Colors.white.withOpacity(0.1);
                Color fill = Colors.white.withOpacity(0.05);
                if (answered && isRight) {
                  border = good;
                  fill = good.withOpacity(0.16);
                } else if (answered && isPicked) {
                  border = bad;
                  fill = bad.withOpacity(0.16);
                }
                return LuxPress(
                  onTap: () => _pick(o),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: fill,
                      border: Border.all(color: border, width: answered && (isRight || isPicked) ? 1.6 : 1),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: LuxText(
                            o.name,
                            style: const TextStyle(
                              color: ModernTheme.textLight,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (answered && isRight) const Icon(Icons.check_circle_rounded, color: good, size: 20),
                        if (answered && isPicked && !isRight) const Icon(Icons.cancel_rounded, color: bad, size: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        if (_picked != null) ...[
          const SizedBox(height: 6),
          LabButton(
            label: _i >= _qs.length - 1 ? env.tr('finish') : env.tr('next'),
            icon: Icons.arrow_forward_rounded,
            color: env.color,
            onTap: _next,
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  13  PASSEPORT & TAMPONS
// ---------------------------------------------------------------------------
class _LabPassport extends StatelessWidget {
  final LabEnv env;
  const _LabPassport({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<String> cats = <String>[];
        for (final LabPlace p in env.places) {
          if (!cats.contains(p.cat)) cats.add(p.cat);
        }
        final int total = env.places.length;
        int done = 0;
        for (final LabPlace p in env.places) {
          if (s.visited.contains(p.key)) done++;
        }
        final int rank = done >= 25 ? 3 : (done >= 13 ? 2 : (done >= 5 ? 1 : 0));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 24,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      LuxText('$done', style: luxDisplay(46, rtl: env.rtl, letterSpacing: -1.5)),
                      const SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: LuxText(
                          '/ $total',
                          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: ModernTheme.gold.withOpacity(0.16),
                          border: Border.all(color: ModernTheme.gold.withOpacity(0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.workspace_premium_rounded, color: ModernTheme.gold, size: 16),
                            const SizedBox(width: 6),
                            LuxText(
                              env.tr('rank$rank'),
                              style: const TextStyle(
                                color: ModernTheme.gold,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: total == 0 ? 0 : done / total,
                      minHeight: 8,
                      backgroundColor: Colors.white.withOpacity(0.08),
                      valueColor: const AlwaysStoppedAnimation<Color>(ModernTheme.gold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  LuxText(
                    env.tr('passportHint'),
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            for (final String cat in cats) ...[
              _section(cat),
              const SizedBox(height: 22),
            ],
          ],
        );
      },
    );
  }

  Widget _section(String cat) {
    final LabStore s = env.store;
    final Color c = LuxCategory.color(cat);
    final List<LabPlace> list = [for (final LabPlace p in env.places) if (p.cat == cat) p];
    int got = 0;
    for (final LabPlace p in list) {
      if (s.visited.contains(p.key)) got++;
    }
    final bool complete = got == list.length && list.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(LuxCategory.icon(cat), color: c, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: LuxText(
                env.catLabel(cat),
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 14.5, fontWeight: FontWeight.w800),
              ),
            ),
            if (complete) Icon(Icons.verified_rounded, color: c, size: 18),
            if (complete) const SizedBox(width: 6),
            LuxText(
              '$got/${list.length}',
              style: TextStyle(color: complete ? c : ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 14,
          children: [for (final LabPlace p in list) _stamp(p, c)],
        ),
      ],
    );
  }

  Widget _stamp(LabPlace p, Color c) {
    final bool done = env.store.visited.contains(p.key);
    return LuxPress(
      onTap: () {
        HapticFeedback.mediumImpact();
        env.store.toggleVisited(p.key);
      },
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Transform.rotate(
              angle: done ? -0.12 : 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? c.withOpacity(0.2) : Colors.white.withOpacity(0.04),
                  border: Border.all(color: done ? c : Colors.white.withOpacity(0.16), width: done ? 2.2 : 1),
                ),
                child: Icon(
                  done ? Icons.verified_rounded : Icons.lock_outline_rounded,
                  color: done ? c : ModernTheme.textMuted,
                  size: 26,
                ),
              ),
            ),
            const SizedBox(height: 6),
            LuxText(
              p.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: done ? ModernTheme.textLight : ModernTheme.textMuted,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  14  CARNET DE VOYAGE
// ---------------------------------------------------------------------------
class _LabNotes extends StatelessWidget {
  final LabEnv env;
  const _LabNotes({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<LabPlace> withNotes = <LabPlace>[];
        for (final LabPlace p in env.places) {
          if (s.notes.containsKey(p.key)) withNotes.add(p);
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabButton(
              label: env.tr('addNoteBtn'),
              icon: Icons.add_rounded,
              color: env.color,
              onTap: () async {
                final LabPlace? p = await labPickPlace(context, env);
                if (p != null && context.mounted) {
                  await labEditNote(context, env, p);
                }
              },
            ),
            const SizedBox(height: 18),
            if (withNotes.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: LuxText(
                    env.tr('notesEmpty'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
                  ),
                ),
              ),
            for (final LabPlace p in withNotes)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: LabPlaceRow(
                  env: env,
                  place: p,
                  subtitle: s.notes[p.key],
                  trailing: const Icon(Icons.edit_rounded, color: ModernTheme.textMuted, size: 18),
                  onTap: () => labEditNote(context, env, p),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  15  ITINÉRAIRE RÉORDONNABLE
// ---------------------------------------------------------------------------
class _LabPlanner extends StatelessWidget {
  final LabEnv env;
  const _LabPlanner({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<LabPlace> stops = <LabPlace>[];
        for (final String k in s.trip) {
          final LabPlace? p = env.place(k);
          if (p != null) stops.add(p);
        }
        double hours = 0;
        for (final LabPlace p in stops) {
          hours += LabData.of(p.key).hours;
        }
        final int days = stops.isEmpty ? 0 : math.max(1, (hours / 6).ceil());

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (stops.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Center(
                  child: LuxText(
                    env.tr('plannerEmpty'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
                  ),
                ),
              )
            else ...[
              LuxGlass(
                radius: 20,
                fillOpacity: 0.06,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Icon(Icons.timer_rounded, color: env.color, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: LuxText(
                        '${labHours(hours, env.lang)} ${env.tr('totalTime')}  ·  $days ${env.tr('daysAdvised')}',
                        style: const TextStyle(
                          color: ModernTheme.textLight,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ReorderableListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                buildDefaultDragHandles: false,
                itemCount: stops.length,
                onReorder: (a, b) => s.moveTrip(a, b),
                itemBuilder: (context, i) {
                  final LabPlace p = stops[i];
                  final PlaceMeta m = LabData.of(p.key);
                  return Padding(
                    key: ValueKey<String>('trip_${p.key}'),
                    padding: const EdgeInsets.only(bottom: 10),
                    child: LuxGlass(
                      radius: 20,
                      fillOpacity: 0.05,
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          ReorderableDragStartListener(
                            index: i,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                              child: Icon(Icons.drag_indicator_rounded, color: ModernTheme.textMuted),
                            ),
                          ),
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: env.color.withOpacity(0.2)),
                            child: LuxText(
                              '${i + 1}',
                              style: TextStyle(color: env.color, fontSize: 12, fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 10),
                          labImage(p.image, width: 46, height: 46, radius: 12),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                LuxText(
                                  p.name,
                                  style: const TextStyle(
                                    color: ModernTheme.textLight,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                LuxText(
                                  '${labHours(m.hours, env.lang)} · ${env.tr('effort${m.effort}')}',
                                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => s.removeTrip(p.key),
                            child: const Padding(
                              padding: EdgeInsets.all(8),
                              child: Icon(Icons.close_rounded, color: ModernTheme.textMuted, size: 18),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabButton(
                  label: env.tr('addPlace'),
                  icon: Icons.add_location_alt_rounded,
                  color: env.color,
                  onTap: () async {
                    final LabPlace? p = await labPickPlace(context, env);
                    if (p != null) await s.addTrip(p.key);
                  },
                ),
                LabButton(
                  label: env.tr('addFavs'),
                  icon: Icons.favorite_rounded,
                  color: ModernTheme.secondaryAccent,
                  filled: false,
                  onTap: env.favorites.isEmpty ? null : () => s.addManyTrip(env.favorites),
                ),
                if (stops.isNotEmpty)
                  LabButton(
                    label: env.tr('clearAll'),
                    icon: Icons.delete_sweep_rounded,
                    color: ModernTheme.textMuted,
                    filled: false,
                    onTap: s.clearTrip,
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  16  COMPARATEUR DE 2 LIEUX
// ---------------------------------------------------------------------------
class _LabCompare extends StatefulWidget {
  final LabEnv env;
  const _LabCompare({required this.env});

  @override
  State<_LabCompare> createState() => _LabCompareState();
}

class _LabCompareState extends State<_LabCompare> {
  LabPlace? _a;
  LabPlace? _b;

  Future<void> _choose(bool first) async {
    final LabPlace? p = await labPickPlace(context, widget.env, exclude: first ? _b?.key : _a?.key);
    if (p == null || !mounted) return;
    setState(() {
      if (first) {
        _a = p;
      } else {
        _b = p;
      }
    });
  }

  Widget _slot(LabPlace? p, bool first) {
    final LabEnv env = widget.env;
    return Expanded(
      child: LuxPress(
        onTap: () => _choose(first),
        child: LuxGlass(
          radius: 22,
          fillOpacity: 0.06,
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              if (p != null)
                labImage(p.image, width: double.infinity, height: 90, radius: 14)
              else
                Container(
                  height: 90,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white.withOpacity(0.04),
                  ),
                  child: Icon(Icons.add_rounded, color: env.color, size: 30),
                ),
              const SizedBox(height: 8),
              LuxText(
                p?.name ?? env.tr('cmpPick'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              if (p != null) ...[
                const SizedBox(height: 4),
                LuxText(
                  widget.env.tr('cmpChange'),
                  style: TextStyle(color: env.color, fontSize: 11.5, fontWeight: FontWeight.w700),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _seasons(PlaceMeta m) => m.seasons.map((i) => widget.env.tr(LabData.seasonKeys[i])).join(' · ');

  String _moodsText(PlaceMeta m) => m.moods.map((x) => widget.env.tr('mood_$x')).join(' · ');

  Widget _row(String label, String a, String b) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LuxGlass(
        radius: 18,
        fillOpacity: 0.04,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxText(
              label,
              style: TextStyle(
                color: widget.env.color,
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: LuxText(
                    a,
                    style: const TextStyle(color: ModernTheme.textLight, fontSize: 13, fontWeight: FontWeight.w700, height: 1.3),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxText(
                    b,
                    style: const TextStyle(color: ModernTheme.textLight, fontSize: 13, fontWeight: FontWeight.w700, height: 1.3),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? a = _a;
    final LabPlace? b = _b;
    return AnimatedBuilder(
      animation: env.store,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _slot(a, true),
                const SizedBox(width: 10),
                _slot(b, false),
              ],
            ),
            if (a != null && b != null) ...[
              const SizedBox(height: 16),
              Builder(
                builder: (context) {
                  final PlaceMeta ma = LabData.of(a.key);
                  final PlaceMeta mb = LabData.of(b.key);
                  final LabStore s = env.store;
                  String yn(bool v) => v ? env.tr('yes') : env.tr('no');
                  return Column(
                    children: [
                      _row(env.tr('cmpCategory'), env.catLabel(a.cat), env.catLabel(b.cat)),
                      _row(env.tr('cmpEffort'), env.tr('effort${ma.effort}'), env.tr('effort${mb.effort}')),
                      _row(env.tr('cmpDuration'), labHours(ma.hours, env.lang), labHours(mb.hours, env.lang)),
                      _row(env.tr('cmpSeasons'), _seasons(ma), _seasons(mb)),
                      _row(env.tr('cmpMood'), _moodsText(ma), _moodsText(mb)),
                      _row(env.tr('cmpVisited'), yn(s.visited.contains(a.key)), yn(s.visited.contains(b.key))),
                      _row(env.tr('cmpFav'), yn(env.favorites.contains(a.key)), yn(env.favorites.contains(b.key))),
                    ],
                  );
                },
              ),
            ],
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  17  COMPTE À REBOURS DU VOYAGE
// ---------------------------------------------------------------------------
class _LabCountdown extends StatelessWidget {
  final LabEnv env;
  const _LabCountdown({required this.env});

  Future<void> _pick(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime first = DateTime(now.year, now.month, now.day);
    final DateTime? cur = env.store.tripDate;
    final DateTime initial = (cur != null && !cur.isBefore(first)) ? cur : first.add(const Duration(days: 30));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: DateTime(now.year + 3, 12, 31),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(primary: env.color, surface: ModernTheme.surfaceCard),
        ),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (picked != null) await env.store.setTripDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final DateTime? d = s.tripDate;
        String big = '—';
        String small = env.tr('cdNone');
        if (d != null) {
          final int n = labDaysLeft(d);
          if (n > 0) {
            big = '$n';
            small = env.tr('cdLeft');
          } else if (n == 0) {
            big = '🎉';
            small = env.tr('cdToday');
          } else {
            big = '✓';
            small = env.tr('cdPast');
          }
        }
        return Column(
          children: [
            LuxGlass(
              radius: 28,
              fillOpacity: 0.06,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    LuxText(big, style: luxDisplay(72, rtl: env.rtl, letterSpacing: -2)),
                    const SizedBox(height: 6),
                    LuxText(
                      small,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    if (d != null) ...[
                      const SizedBox(height: 10),
                      LuxText(
                        labFmtDate(d),
                        style: TextStyle(color: env.color, fontSize: 14, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                LabButton(
                  label: env.tr('cdPick'),
                  icon: Icons.event_rounded,
                  color: env.color,
                  onTap: () => _pick(context),
                ),
                if (d != null)
                  LabButton(
                    label: env.tr('cdRemove'),
                    icon: Icons.event_busy_rounded,
                    color: ModernTheme.secondaryAccent,
                    filled: false,
                    onTap: () => s.setTripDate(null),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  18  VALISE INTELLIGENTE
// ---------------------------------------------------------------------------
class _LabPacking extends StatelessWidget {
  final LabEnv env;
  const _LabPacking({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<String> source = s.trip.isNotEmpty ? s.trip : env.favorites;
        if (source.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: LuxText(
                env.tr('packEmpty'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
              ),
            ),
          );
        }

        final Set<String> gear = <String>{'base'};
        for (final String k in source) {
          gear.addAll(LabData.of(k).gear);
        }
        final List<String> groups = [for (final String g in LabData.gearOrder) if (gear.contains(g)) g];

        int total = 0;
        int got = 0;
        for (final String g in groups) {
          for (final String id in LabData.gearItems[g] ?? const <String>[]) {
            total++;
            if (s.packed.contains(id)) got++;
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: total == 0 ? 0 : got / total,
                      minHeight: 8,
                      backgroundColor: Colors.white.withOpacity(0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(env.color),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                LuxText(
                  '$got/$total ${env.tr('packReady')}',
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 18),
            for (final String g in groups) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: LuxText(
                  env.tr('gear_$g'),
                  style: TextStyle(color: env.color, fontSize: 12.5, fontWeight: FontWeight.w800, letterSpacing: 0.3),
                ),
              ),
              for (final String id in LabData.gearItems[g] ?? const <String>[])
                _item(id, s.packed.contains(id)),
              const SizedBox(height: 14),
            ],
            if (s.packed.isNotEmpty)
              Center(
                child: LabButton(
                  label: env.tr('packReset'),
                  icon: Icons.restart_alt_rounded,
                  color: ModernTheme.textMuted,
                  filled: false,
                  onTap: s.clearPacked,
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _item(String id, bool checked) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LuxPress(
        onTap: () {
          HapticFeedback.selectionClick();
          env.store.togglePacked(id);
        },
        child: LuxGlass(
          radius: 18,
          fillOpacity: checked ? 0.03 : 0.06,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                checked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                color: checked ? env.color : ModernTheme.textMuted,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LuxText(
                  env.tr('pk_$id'),
                  style: TextStyle(
                    color: checked ? ModernTheme.textMuted : ModernTheme.textLight,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    decoration: checked ? TextDecoration.lineThrough : TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  19  SÉRIE QUOTIDIENNE & LIEU DU JOUR
// ---------------------------------------------------------------------------
class _LabStreak extends StatelessWidget {
  final LabEnv env;
  const _LabStreak({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        LabPlace? daily;
        if (env.places.isNotEmpty) {
          final DateTime n = DateTime.now();
          final int seed = n.year * 400 + n.difference(DateTime(n.year, 1, 1)).inDays;
          daily = env.places[seed % env.places.length];
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 26,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department_rounded, color: Color(0xFFFF6B3D), size: 46),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LuxText('${s.streak}', style: luxDisplay(40, rtl: env.rtl, letterSpacing: -1)),
                        LuxText(
                          env.tr('streakDays'),
                          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      LuxText(
                        env.tr('streakBest'),
                        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5, fontWeight: FontWeight.w700),
                      ),
                      LuxText(
                        '${s.bestStreak}',
                        style: const TextStyle(color: ModernTheme.gold, fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (daily != null) ...[
              const SizedBox(height: 22),
              labLabel(Icons.wb_twilight_rounded, env.tr('dailyPlace'), ModernTheme.gold),
              LuxPress(
                onTap: () => env.open(context, daily!.key),
                child: LabHeroCard(env: env, place: daily),
              ),
              const SizedBox(height: 10),
              LuxText(
                env.tr('dailyNote'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
              ),
            ],
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  20  PARTAGE DU VOYAGE EN TEXTE
// ---------------------------------------------------------------------------
class _LabExport extends StatefulWidget {
  final LabEnv env;
  const _LabExport({required this.env});

  @override
  State<_LabExport> createState() => _LabExportState();
}

class _LabExportState extends State<_LabExport> {
  bool _copied = false;

  String _build() {
    final LabEnv env = widget.env;
    final LabStore s = env.store;
    final StringBuffer b = StringBuffer();
    bool any = false;

    b.writeln('✈️ ${env.tr('exportHeader')}');
    if (s.tripDate != null) b.writeln('📅 ${labFmtDate(s.tripDate!)}');
    b.writeln();

    if (s.trip.isNotEmpty) {
      b.writeln('🗺️ ${env.tr('exportTrip')}');
      int i = 1;
      for (final String k in s.trip) {
        final LabPlace? p = env.place(k);
        if (p == null) continue;
        b.writeln('$i. ${p.name} (${labHours(LabData.of(k).hours, env.lang)})');
        i++;
        any = true;
      }
      b.writeln();
    }

    if (env.favorites.isNotEmpty) {
      b.writeln('❤️ ${env.tr('exportFavs')}');
      for (final String k in env.favorites) {
        final LabPlace? p = env.place(k);
        if (p == null) continue;
        b.writeln('• ${p.name}');
        any = true;
      }
      b.writeln();
    }

    if (s.notes.isNotEmpty) {
      b.writeln('📝 ${env.tr('exportNotes')}');
      for (final MapEntry<String, String> e in s.notes.entries) {
        final LabPlace? p = env.place(e.key);
        if (p == null) continue;
        b.writeln('${p.name} : ${e.value}');
        any = true;
      }
    }

    return any ? b.toString().trim() : '';
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    return AnimatedBuilder(
      animation: env.store,
      builder: (context, _) {
        final String text = _build();
        if (text.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: LuxText(
                env.tr('exportEmpty'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 22,
              fillOpacity: 0.05,
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: SelectableText(
                  text,
                  style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, height: 1.55),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: LabButton(
                label: _copied ? env.tr('exportCopied') : env.tr('exportCopy'),
                icon: _copied ? Icons.check_rounded : Icons.copy_rounded,
                color: env.color,
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: text));
                  if (!mounted) return;
                  setState(() => _copied = true);
                  Future<void>.delayed(const Duration(seconds: 2), () {
                    if (mounted) setState(() => _copied = false);
                  });
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

// ===========================================================================
//  ATELIER VOYAGE — 10 FONCTIONNALITÉS INÉDITES  (21 → 30)
//
//  21  ADN du voyageur        radar de ton profil, calculé depuis tes choix
//  22  Lieux jumeaux          les 3 lieux qui ressemblent le plus à un lieu
//  23  Escapade express       programme équilibré généré en un geste
//  24  Quand partir ?         meilleure saison pour tes lieux enregistrés
//  25  Capsule temporelle     lettre à ton futur toi, scellée jusqu'à une date
//  26  Défi photo du jour     un regard neuf à capturer chaque jour
//  27  Palette du lieu        couleurs dominantes extraites de la photo
//  28  Trophées               succès à débloquer en explorant
//  29  Carte du jour          une carte symbolique, un lieu, une mission
//  30  Duo                    le lieu qui plaît aux deux voyageurs
//
//  Tout fonctionne hors ligne et reste stocké sur l'appareil.
// ===========================================================================

const List<String> kLabMoods = ['calm', 'adventure', 'romance', 'mystery', 'family'];

const Map<String, IconData> kLabMoodIcons = {
  'calm': Icons.spa_rounded,
  'adventure': Icons.hiking_rounded,
  'romance': Icons.favorite_rounded,
  'mystery': Icons.nights_stay_rounded,
  'family': Icons.family_restroom_rounded,
};

/// Remplace {n}, {a}, {b} dans un texte traduit.
String labTpl(String template, {Object? n, Object? a, Object? b}) {
  String out = template;
  if (n != null) out = out.replaceAll('{n}', '$n');
  if (a != null) out = out.replaceAll('{a}', '$a');
  if (b != null) out = out.replaceAll('{b}', '$b');
  return out;
}

/// Barre de progression fine aux coins arrondis.
Widget labBar(double value, Color color, {double height = 7}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(height),
    child: LinearProgressIndicator(
      value: value.clamp(0.0, 1.0).toDouble(),
      minHeight: height,
      backgroundColor: Colors.white.withOpacity(0.08),
      valueColor: AlwaysStoppedAnimation<Color>(color),
    ),
  );
}

Widget labArrow(LabEnv env) {
  return Icon(
    env.rtl ? Icons.north_west_rounded : Icons.north_east_rounded,
    color: ModernTheme.textMuted,
    size: 18,
  );
}

Widget labNote(String text, {TextAlign align = TextAlign.center}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 24),
    child: Center(
      child: LuxText(
        text,
        textAlign: align,
        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, height: 1.5),
      ),
    ),
  );
}

// ---- Extraction de palette (couleurs dominantes d'une image) ---------------
final Map<String, List<Color>> _labPaletteCache = <String, List<Color>>{};

Future<List<Color>> labExtractPalette(String path) async {
  final List<Color>? cached = _labPaletteCache[path];
  if (cached != null) return cached;

  final ByteData data = await rootBundle.load(path);
  final ui.Codec codec = await ui.instantiateImageCodec(
    data.buffer.asUint8List(),
    targetWidth: 56,
  );
  final ui.FrameInfo frame = await codec.getNextFrame();
  final ByteData? px = await frame.image.toByteData(format: ui.ImageByteFormat.rawRgba);
  if (px == null) return const <Color>[];

  final Map<int, int> count = <int, int>{};
  final Map<int, List<int>> sum = <int, List<int>>{};
  for (int i = 0; i + 3 < px.lengthInBytes; i += 4) {
    if (px.getUint8(i + 3) < 128) continue;
    final int r = px.getUint8(i);
    final int g = px.getUint8(i + 1);
    final int b = px.getUint8(i + 2);
    final int k = ((r >> 5) << 6) | ((g >> 5) << 3) | (b >> 5);
    count[k] = (count[k] ?? 0) + 1;
    final List<int> s = sum.putIfAbsent(k, () => <int>[0, 0, 0]);
    s[0] += r;
    s[1] += g;
    s[2] += b;
  }

  final List<int> keys = count.keys.toList()..sort((a, b) => count[b]!.compareTo(count[a]!));
  final List<List<int>> picked = <List<int>>[];
  for (final int k in keys) {
    final int n = count[k]!;
    final List<int> s = sum[k]!;
    final int r = s[0] ~/ n;
    final int g = s[1] ~/ n;
    final int b = s[2] ~/ n;
    bool close = false;
    for (final List<int> o in picked) {
      final int dr = o[0] - r;
      final int dg = o[1] - g;
      final int db = o[2] - b;
      if (dr * dr + dg * dg + db * db < 2400) {
        close = true;
        break;
      }
    }
    if (close) continue;
    picked.add(<int>[r, g, b]);
    if (picked.length == 5) break;
  }

  final List<Color> out = <Color>[
    for (final List<int> c in picked) Color.fromARGB(255, c[0], c[1], c[2]),
  ];
  _labPaletteCache[path] = out;
  return out;
}

// ---------------------------------------------------------------------------
//  21  ADN DU VOYAGEUR
// ---------------------------------------------------------------------------
class _LabRadarPainter extends CustomPainter {
  final List<double> values;
  final Color color;
  const _LabRadarPainter(this.values, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    final double r = math.min(size.width, size.height) / 2 - 8;
    final int n = values.length;

    Offset pt(int i, double k) {
      final double a = -math.pi / 2 + i * 2 * math.pi / n;
      return Offset(c.dx + math.cos(a) * r * k, c.dy + math.sin(a) * r * k);
    }

    final Paint grid = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.white.withOpacity(0.12);

    for (int ring = 1; ring <= 4; ring++) {
      final Path p = Path();
      for (int i = 0; i < n; i++) {
        final Offset o = pt(i, ring / 4);
        if (i == 0) {
          p.moveTo(o.dx, o.dy);
        } else {
          p.lineTo(o.dx, o.dy);
        }
      }
      p.close();
      canvas.drawPath(p, grid);
    }
    for (int i = 0; i < n; i++) {
      canvas.drawLine(c, pt(i, 1), grid);
    }

    final Path shape = Path();
    for (int i = 0; i < n; i++) {
      final Offset o = pt(i, 0.12 + 0.88 * values[i]);
      if (i == 0) {
        shape.moveTo(o.dx, o.dy);
      } else {
        shape.lineTo(o.dx, o.dy);
      }
    }
    shape.close();
    canvas.drawPath(
      shape,
      Paint()
        ..style = PaintingStyle.fill
        ..color = color.withOpacity(0.28),
    );
    canvas.drawPath(
      shape,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
    for (int i = 0; i < n; i++) {
      canvas.drawCircle(pt(i, 0.12 + 0.88 * values[i]), 4, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant _LabRadarPainter old) => true;
}

class _LabDna extends StatelessWidget {
  final LabEnv env;
  const _LabDna({required this.env});

  static const List<Color> _axisColors = [
    Color(0xFF22D3EE),
    Color(0xFFFF8A4C),
    Color(0xFFFF5C8A),
    Color(0xFFB69CFF),
    Color(0xFF4ADE80),
    Color(0xFFFFC857),
  ];

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        // Poids : visité 3 · favori 2 · itinéraire 2 · note 1
        final Map<String, double> w = <String, double>{};
        void add(String key, double v) {
          if (env.place(key) == null) return;
          w[key] = (w[key] ?? 0) + v;
        }

        for (final String k in s.visited) {
          add(k, 3);
        }
        for (final String k in env.favorites) {
          add(k, 2);
        }
        for (final String k in s.trip) {
          add(k, 2);
        }
        for (final String k in s.notes.keys) {
          add(k, 1);
        }
        if (w.isEmpty) return labNote(env.tr('dnaEmpty'));

        final List<String> axes = <String>[...kLabMoods, 'sport'];
        final Map<String, double> raw = <String, double>{for (final String a in axes) a: 0.0};
        w.forEach((String k, double v) {
          final PlaceMeta m = LabData.of(k);
          for (final String mo in m.moods) {
            raw[mo] = (raw[mo] ?? 0) + v;
          }
          if (m.effort >= 3) {
            raw['sport'] = (raw['sport'] ?? 0) + v;
          } else if (m.effort == 2) {
            raw['sport'] = (raw['sport'] ?? 0) + v * 0.5;
          }
        });
        double maxV = 0;
        for (final double v in raw.values) {
          if (v > maxV) maxV = v;
        }
        final List<double> vals = <double>[
          for (final String a in axes) maxV == 0 ? 0.0 : (raw[a] ?? 0) / maxV,
        ];
        int top = 0;
        for (int i = 1; i < vals.length; i++) {
          if (vals[i] > vals[top]) top = i;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 28,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(
                      width: 250,
                      height: 250,
                      child: CustomPaint(painter: _LabRadarPainter(vals, _axisColors[top])),
                    ),
                    const SizedBox(height: 14),
                    LuxText(
                      env.tr('dnaYou'),
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    LuxText(
                      env.tr('dnaT_${axes[top]}'),
                      textAlign: TextAlign.center,
                      style: luxDisplay(28, rtl: env.rtl, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 6),
                    LuxText(
                      labTpl(env.tr('dnaBasedOn'), n: w.length),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            for (int i = 0; i < axes.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      i < kLabMoods.length ? kLabMoodIcons[axes[i]]! : Icons.bolt_rounded,
                      color: _axisColors[i],
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: LuxText(
                                  i < kLabMoods.length ? env.tr('mood_${axes[i]}') : env.tr('effort3'),
                                  style: const TextStyle(
                                    color: ModernTheme.textLight,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              LuxText(
                                '${(vals[i] * 100).round()}%',
                                style: TextStyle(color: _axisColors[i], fontSize: 12.5, fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          labBar(vals[i], _axisColors[i]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  22  LIEUX JUMEAUX
// ---------------------------------------------------------------------------
class _LabTwin extends StatefulWidget {
  final LabEnv env;
  const _LabTwin({required this.env});

  @override
  State<_LabTwin> createState() => _LabTwinState();
}

class _LabTwinState extends State<_LabTwin> {
  LabPlace? _p;

  Future<void> _choose() async {
    final LabPlace? p = await labPickPlace(context, widget.env);
    if (p == null || !mounted) return;
    setState(() => _p = p);
  }

  double _jaccard(List<dynamic> x, List<dynamic> y) {
    final Set<dynamic> sx = x.toSet();
    final Set<dynamic> sy = y.toSet();
    final int inter = sx.intersection(sy).length;
    final int uni = sx.union(sy).length;
    return uni == 0 ? 0.0 : inter / uni;
  }

  double _similarity(LabPlace a, LabPlace b) {
    final PlaceMeta ma = LabData.of(a.key);
    final PlaceMeta mb = LabData.of(b.key);
    final double moods = _jaccard(ma.moods, mb.moods);
    final double seasons = _jaccard(ma.seasons, mb.seasons);
    final double effort = 1 - (ma.effort - mb.effort).abs() / 2;
    final double dur = 1 - math.min((ma.hours - mb.hours).abs() / 8, 1.0);
    final double cat = a.cat == b.cat ? 1.0 : 0.0;
    return 0.38 * moods + 0.14 * seasons + 0.20 * effort + 0.13 * dur + 0.15 * cat;
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? p = _p;
    final List<MapEntry<double, LabPlace>> twins = <MapEntry<double, LabPlace>>[];
    if (p != null) {
      for (final LabPlace o in env.places) {
        if (o.key == p.key) continue;
        twins.add(MapEntry<double, LabPlace>(_similarity(p, o), o));
      }
      twins.sort((a, b) => b.key.compareTo(a.key));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p == null)
          LabButton(
            label: env.tr('pick'),
            icon: Icons.add_location_alt_rounded,
            color: env.color,
            onTap: _choose,
          )
        else ...[
          LabPlaceRow(
            env: env,
            place: p,
            trailing: LuxText(
              env.tr('cmpChange'),
              style: TextStyle(color: env.color, fontSize: 12, fontWeight: FontWeight.w800),
            ),
            onTap: _choose,
          ),
          const SizedBox(height: 22),
          labLabel(Icons.auto_awesome_rounded, env.tr('twinFor'), ModernTheme.gold),
          for (final MapEntry<double, LabPlace> e in twins.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LabPlaceRow(
                env: env,
                place: e.value,
                subtitle: '${(e.key * 100).round()}% ${env.tr('twinMatch')}',
                trailing: labArrow(env),
                onTap: () => env.open(context, e.value.key),
              ),
            ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  23  ESCAPADE EXPRESS
// ---------------------------------------------------------------------------
class _LabEscape extends StatefulWidget {
  final LabEnv env;
  const _LabEscape({required this.env});

  @override
  State<_LabEscape> createState() => _LabEscapeState();
}

class _LabEscapeState extends State<_LabEscape> {
  int _days = 2;
  String? _mood;
  bool _now = false;
  bool _built = false;
  bool _added = false;
  List<List<LabPlace>> _plan = <List<LabPlace>>[];

  void _generate() {
    final LabEnv env = widget.env;
    final math.Random rnd = math.Random();
    final int season = labCurrentSeason();
    final List<LabPlace> pool = <LabPlace>[];
    for (final LabPlace p in env.places) {
      final PlaceMeta m = LabData.of(p.key);
      if (_mood != null && !m.moods.contains(_mood)) continue;
      if (_now && !m.seasons.contains(season)) continue;
      pool.add(p);
    }
    pool.shuffle(rnd);

    // Les lieux jamais visités passent en premier.
    final Set<String> seen = env.store.visited.toSet();
    final List<LabPlace> ordered = <LabPlace>[
      for (final LabPlace p in pool) if (!seen.contains(p.key)) p,
      for (final LabPlace p in pool) if (seen.contains(p.key)) p,
    ];

    final List<List<LabPlace>> days = <List<LabPlace>>[
      for (int i = 0; i < _days; i++) <LabPlace>[],
    ];
    final List<double> hours = List<double>.filled(_days, 0);
    final List<int> effort = List<int>.filled(_days, 0);
    for (final LabPlace p in ordered) {
      final PlaceMeta m = LabData.of(p.key);
      int best = -1;
      for (int d = 0; d < _days; d++) {
        if (days[d].length >= 3) continue;
        if (hours[d] + m.hours > 8.5) continue;
        if (effort[d] + m.effort > 4) continue;
        if (best == -1 || hours[d] < hours[best]) best = d;
      }
      if (best == -1) continue;
      days[best].add(p);
      hours[best] += m.hours;
      effort[best] += m.effort;
    }

    setState(() {
      _plan = <List<LabPlace>>[
        for (final List<LabPlace> d in days) if (d.isNotEmpty) d,
      ];
      _built = true;
      _added = false;
    });
  }

  Future<void> _addAll() async {
    final List<String> keys = <String>[
      for (final List<LabPlace> d in _plan) for (final LabPlace p in d) p.key,
    ];
    await widget.env.store.addManyTrip(keys);
    if (!mounted) return;
    setState(() => _added = true);
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labLabel(Icons.date_range_rounded, env.tr('escDays'), env.color),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (int d = 1; d <= 5; d++)
              LabChip(
                label: '$d',
                selected: _days == d,
                color: env.color,
                onTap: () => setState(() => _days = d),
              ),
          ],
        ),
        const SizedBox(height: 20),
        labLabel(Icons.mood_rounded, env.tr('cmpMood'), env.color),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            LabChip(
              label: env.tr('filterAny'),
              selected: _mood == null,
              color: env.color,
              onTap: () => setState(() => _mood = null),
            ),
            for (final String m in kLabMoods)
              LabChip(
                label: env.tr('mood_$m'),
                icon: kLabMoodIcons[m],
                selected: _mood == m,
                color: env.color,
                onTap: () => setState(() => _mood = m),
              ),
          ],
        ),
        const SizedBox(height: 14),
        LabChip(
          label: env.tr('escNow'),
          icon: Icons.wb_twilight_rounded,
          selected: _now,
          color: env.color,
          onTap: () => setState(() => _now = !_now),
        ),
        const SizedBox(height: 10),
        LuxText(
          env.tr('escBalanced'),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
        ),
        const SizedBox(height: 18),
        Center(
          child: LabButton(
            label: env.tr('escGo'),
            icon: Icons.bolt_rounded,
            color: env.color,
            onTap: _generate,
          ),
        ),
        if (_built && _plan.isEmpty) labNote(env.tr('escNone')),
        if (_plan.isNotEmpty) ...[
          const SizedBox(height: 24),
          for (int i = 0; i < _plan.length; i++) ...[
            labLabel(
              Icons.wb_sunny_rounded,
              '${env.tr('escDay')} ${i + 1} · ${labHours(_plan[i].fold<double>(0, (double t, LabPlace p) => t + LabData.of(p.key).hours), env.lang)}',
              ModernTheme.gold,
            ),
            for (final LabPlace p in _plan[i])
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: LabPlaceRow(
                  env: env,
                  place: p,
                  subtitle: '${labHours(LabData.of(p.key).hours, env.lang)} · ${env.tr('effort${LabData.of(p.key).effort}')}',
                  trailing: labArrow(env),
                  onTap: () => env.open(context, p.key),
                ),
              ),
            const SizedBox(height: 10),
          ],
          Center(
            child: LabButton(
              label: _added ? env.tr('escAdded') : env.tr('escAdd'),
              icon: _added ? Icons.check_rounded : Icons.add_road_rounded,
              color: const Color(0xFF22D3EE),
              onTap: _added ? null : _addAll,
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  24  QUAND PARTIR ?
// ---------------------------------------------------------------------------
class _LabMonth extends StatefulWidget {
  final LabEnv env;
  const _LabMonth({required this.env});

  @override
  State<_LabMonth> createState() => _LabMonthState();
}

class _LabMonthState extends State<_LabMonth> with WidgetsBindingObserver {
  Timer? _monthRefresh;
  int _displayedMonth = DateTime.now().month;
  int _displayedYear = DateTime.now().year;

  LabEnv get env => widget.env;

  void _syncDisplayedMonth() {
    final DateTime now = DateTime.now();
    if (mounted && (now.month != _displayedMonth || now.year != _displayedYear)) {
      setState(() {
        _displayedMonth = now.month;
        _displayedYear = now.year;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _monthRefresh = Timer.periodic(const Duration(minutes: 1), (_) => _syncDisplayedMonth());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _syncDisplayedMonth();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _monthRefresh?.cancel();
    super.dispose();
  }

  static const List<IconData> _icons = [
    Icons.local_florist_rounded,
    Icons.wb_sunny_rounded,
    Icons.eco_rounded,
    Icons.ac_unit_rounded,
  ];
  static const List<Color> _colors = [
    Color(0xFF4ADE80),
    Color(0xFFFFC857),
    Color(0xFFFF8A4C),
    Color(0xFF8AB4FF),
  ];

  Widget _seasonSection({
    required int season,
    required int currentSeason,
    required List<LabPlace> places,
  }) {
    final List<LabPlace> matches = places
        .where((LabPlace place) => LabData.of(place.key).seasons.contains(season))
        .toList();
    final bool isCurrent = season == currentSeason;

    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(isCurrent ? 0.065 : 0.035),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _colors[season].withOpacity(isCurrent ? 0.42 : 0.18),
          ),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            // La clé change avec la saison courante : à chaque bascule de saison,
            // le nouveau groupe courant se rouvre automatiquement.
            key: ValueKey<String>('month-season-$currentSeason-$season'),
            initiallyExpanded: isCurrent,
            tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
            childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            leading: Icon(_icons[season], color: _colors[season], size: 22),
            title: Row(
              children: [
                Expanded(
                  child: LuxText(
                    env.tr(LabData.seasonKeys[season]),
                    style: TextStyle(
                      color: isCurrent ? _colors[season] : ModernTheme.textLight,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (isCurrent) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _colors[season].withOpacity(0.16),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: LuxText(
                      env.tr('monthNow'),
                      style: TextStyle(
                        color: _colors[season],
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                LuxText(
                  '${matches.length}',
                  style: TextStyle(
                    color: _colors[season],
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            subtitle: LuxText(
              env.tr('mon$season'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5),
            ),
            children: [
              if (matches.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                  child: LuxText(
                    env.tr('monthNoSeasonPlaces'),
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5),
                  ),
                )
              else
                for (final LabPlace place in matches)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: LabPlaceRow(
                      env: env,
                      place: place,
                      subtitle: '${env.tr('monthRecommendedSeason')} : ${LabData.of(place.key).seasons.map((int i) => env.tr(LabData.seasonKeys[i])).join(' · ')}',
                      trailing: labArrow(env),
                      onTap: () => env.open(context, place.key),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  /// Petite feuille d'aide : rappelle que chaque saison correspond à
  /// 3 mois précis de l'année, pour que « été », « hiver »… ne soient
  /// pas des notions vagues pour quelqu'un qui découvre la fonctionnalité.
  void _showInfo(BuildContext context) {
    labShowFrame<void>(
      context,
      env,
      icon: Icons.info_outline_rounded,
      color: ModernTheme.primaryAccent,
      title: env.tr('monthInfoTitle'),
      subtitle: env.tr('monthInfoBody'),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(_icons[i], color: _colors[i], size: 20),
                    const SizedBox(width: 10),
                    LuxText(
                      '${env.tr(LabData.seasonKeys[i])} · ${env.tr('mon$i')}',
                      style: const TextStyle(
                        color: ModernTheme.textLight,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        // Les recommandations saisonnières portent sur tous les lieux de l'application,
        // pas seulement sur les favoris ou l'itinéraire en cours.
        final List<LabPlace> pool = env.places;
        final int total = pool.length;
        if (total == 0) return labNote(env.tr('dnaEmpty'));

        final List<int> cnt = <int>[0, 0, 0, 0];
        for (final LabPlace p in pool) {
          for (final int se in LabData.of(p.key).seasons) {
            cnt[se]++;
          }
        }
        // « Quand partir ? » suit le mois civil réel, et non la saison
        // qui contient statistiquement le plus de lieux. Le mois affiché
        // est rafraîchi automatiquement dans _monthRefresh.
        final DateTime displayedDate = DateTime(_displayedYear, _displayedMonth);
        final int now = labSeasonForMonth(_displayedMonth);
        final int best = now;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 26,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_icons[best], color: _colors[best], size: 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              LuxText(
                                env.tr('monthBest'),
                                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700),
                              ),
                              LuxText(
                                env.tr(LabData.seasonKeys[best]),
                                style: luxDisplay(30, rtl: env.rtl, letterSpacing: -0.6),
                              ),
                            ],
                          ),
                        ),
                        // Bouton d'aide : explique ce qu'est une « saison »
                        // et comment elle est calculée, pour que ce ne soit
                        // pas juste des chiffres incompréhensibles.
                        IconButton(
                          onPressed: () => _showInfo(context),
                          icon: const Icon(Icons.info_outline_rounded, size: 20),
                          color: ModernTheme.textMuted,
                          tooltip: env.tr('monthInfoTitle'),
                          splashRadius: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LuxText(
                      labTpl(env.tr('monthCover'), a: cnt[best], b: total),
                      style: TextStyle(color: _colors[best], fontSize: 13.5, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    LuxText(
                      env.tr('monthBasisAll'),
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            LuxText(
              '${env.tr('monthCurrentLabel')} : ${labCurrentMonthLabel(displayedDate, env.lang)}',
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    Icon(_icons[i], color: _colors[i], size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: LuxText(
                                  '${env.tr(LabData.seasonKeys[i])} · ${env.tr('mon$i')}${i == now ? ' · ${env.tr('monthNow')}' : ''}',
                                  style: TextStyle(
                                    color: i == best ? Colors.white : ModernTheme.textLight,
                                    fontSize: 13.5,
                                    fontWeight: i == best ? FontWeight.w800 : FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              LuxText(
                                '${cnt[i]}/$total',
                                style: TextStyle(color: _colors[i], fontSize: 12.5, fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          labBar(total == 0 ? 0.0 : cnt[i] / total, _colors[i], height: i == best ? 10 : 7),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 18),
            labLabel(Icons.travel_explore_rounded, env.tr('monthSeasonPlaces'), env.color),
            const SizedBox(height: 10),
            for (int offset = 0; offset < 4; offset++)
              _seasonSection(
                season: (now + offset) % 4,
                currentSeason: now,
                places: pool,
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  25  CAPSULE TEMPORELLE
// ---------------------------------------------------------------------------
class _LabCapsule extends StatefulWidget {
  final LabEnv env;
  const _LabCapsule({required this.env});

  @override
  State<_LabCapsule> createState() => _LabCapsuleState();
}

class _LabCapsuleState extends State<_LabCapsule> {
  final TextEditingController _c = TextEditingController();
  DateTime? _date;
  bool _opened = false;
  bool _needText = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final LabEnv env = widget.env;
    final DateTime now = DateTime.now();
    final DateTime first = DateTime(now.year, now.month, now.day + 1);
    final DateTime? trip = env.store.tripDate;
    final DateTime initial = _date ??
        ((trip != null && trip.isAfter(first)) ? trip.add(const Duration(days: 7)) : first.add(const Duration(days: 30)));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: DateTime(now.year + 10, 12, 31),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(primary: env.color, surface: ModernTheme.surfaceCard),
        ),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _seal() async {
    final String text = _c.text.trim();
    if (text.isEmpty) {
      setState(() => _needText = true);
      return;
    }
    final DateTime now = DateTime.now();
    final DateTime date = _date ?? DateTime(now.year, now.month, now.day + 30);
    await widget.env.store.sealCapsule(text, date);
    if (!mounted) return;
    setState(() {
      _needText = false;
      _opened = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final DateTime? open = s.capsuleOpenDate;

        // ---- Écriture ----
        if (open == null) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                labLabel(Icons.lock_rounded, env.tr('capWrite'), env.color),
                TextField(
                  controller: _c,
                  minLines: 4,
                  maxLines: 8,
                  maxLength: 800,
                  cursorColor: env.color,
                  style: const TextStyle(color: ModernTheme.textLight, fontSize: 14.5, height: 1.45),
                  decoration: InputDecoration(
                    hintText: env.tr('capHint'),
                    hintStyle: const TextStyle(color: ModernTheme.textMuted, fontSize: 14),
                    counterStyle: const TextStyle(color: ModernTheme.textMuted),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                if (_needText)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: LuxText(
                      env.tr('capNeedText'),
                      style: const TextStyle(color: ModernTheme.secondaryAccent, fontSize: 12.5, fontWeight: FontWeight.w700),
                    ),
                  ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    LabButton(
                      label: _date == null ? env.tr('capDate') : '${env.tr('capOpensOn')} ${labFmtDate(_date!)}',
                      icon: Icons.event_rounded,
                      color: env.color,
                      filled: false,
                      onTap: _pickDate,
                    ),
                    LabButton(
                      label: env.tr('capSeal'),
                      icon: Icons.lock_rounded,
                      color: env.color,
                      onTap: _seal,
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        // ---- Scellée / prête ----
        final int left = labDaysLeft(open);
        final bool ready = left <= 0;
        final DateTime? sealed = s.capsuleSealedOn;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 28,
              fillOpacity: 0.06,
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Icon(
                      ready ? Icons.lock_open_rounded : Icons.lock_rounded,
                      color: ready ? ModernTheme.gold : env.color,
                      size: 48,
                    ),
                    const SizedBox(height: 12),
                    LuxText(
                      env.tr('capLocked'),
                      textAlign: TextAlign.center,
                      style: luxDisplay(26, rtl: env.rtl, letterSpacing: -0.4),
                    ),
                    const SizedBox(height: 8),
                    LuxText(
                      ready ? env.tr('capReady') : labTpl(env.tr('capIn'), n: left),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    LuxText(
                      '${env.tr('capOpensOn')} ${labFmtDate(open)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: env.color, fontSize: 13.5, fontWeight: FontWeight.w800),
                    ),
                    if (sealed != null) ...[
                      const SizedBox(height: 4),
                      LuxText(
                        '${env.tr('capSealedOn')} ${labFmtDate(sealed)}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (ready && _opened) ...[
              const SizedBox(height: 14),
              LuxGlass(
                radius: 22,
                fillOpacity: 0.05,
                padding: const EdgeInsets.all(18),
                child: SizedBox(
                  width: double.infinity,
                  child: SelectableText(
                    s.capsuleText,
                    style: const TextStyle(color: ModernTheme.textLight, fontSize: 14.5, height: 1.55),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                if (ready && !_opened)
                  LabButton(
                    label: env.tr('capOpen'),
                    icon: Icons.mark_email_read_rounded,
                    color: ModernTheme.gold,
                    onTap: () => setState(() => _opened = true),
                  ),
                LabButton(
                  label: env.tr('capDelete'),
                  icon: Icons.delete_outline_rounded,
                  color: ModernTheme.secondaryAccent,
                  filled: false,
                  onTap: () async {
                    await s.clearCapsule();
                    if (!mounted) return;
                    setState(() {
                      _opened = false;
                      _c.clear();
                      _date = null;
                    });
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  26  DÉFI PHOTO DU JOUR
// ---------------------------------------------------------------------------
const List<String> kLabPhotoTags = ['water', 'culture', 'hike', 'photo', 'hike', 'sun', 'culture', 'photo'];
const List<IconData> kLabPhotoIcons = [
  Icons.waves_rounded,
  Icons.brightness_6_rounded,
  Icons.texture_rounded,
  Icons.zoom_in_rounded,
  Icons.panorama_rounded,
  Icons.brightness_4_rounded,
  Icons.flip_rounded,
  Icons.palette_rounded,
];

int labDaySeed() {
  final DateTime n = DateTime.now();
  return n.year * 400 + n.difference(DateTime(n.year, 1, 1)).inDays;
}

class _LabPhotoQuest extends StatelessWidget {
  final LabEnv env;
  const _LabPhotoQuest({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final int seed = labDaySeed();
        final int idx = seed % kLabPhotoTags.length;
        final String tag = kLabPhotoTags[idx];
        final List<LabPlace> cands = <LabPlace>[
          for (final LabPlace p in env.places) if (LabData.of(p.key).gear.contains(tag)) p,
        ];
        final LabPlace? place = cands.isNotEmpty
            ? cands[seed % cands.length]
            : (env.places.isNotEmpty ? env.places[seed % env.places.length] : null);
        final bool done = s.photoDoneToday();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 28,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(kLabPhotoIcons[idx], color: ModernTheme.gold, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: LuxText(
                            env.tr('pqToday'),
                            style: const TextStyle(color: ModernTheme.gold, fontSize: 13.5, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    LuxText(
                      env.tr('pq_$idx'),
                      style: luxDisplay(22, rtl: env.rtl, height: 1.25, letterSpacing: -0.3),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: LabButton(
                label: done ? env.tr('pqDone') : env.tr('pqMark'),
                icon: done ? Icons.check_circle_rounded : Icons.camera_alt_rounded,
                color: done ? const Color(0xFF4ADE80) : env.color,
                filled: !done,
                onTap: () => s.togglePhotoToday(),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: LuxGlass(
                    radius: 20,
                    fillOpacity: 0.05,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LuxText('${s.photoStreak}', style: luxDisplay(28, rtl: env.rtl, letterSpacing: -0.5)),
                        const SizedBox(height: 2),
                        LuxText(
                          env.tr('pqStreak'),
                          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.3),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxGlass(
                    radius: 20,
                    fillOpacity: 0.05,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LuxText('${s.photoDays.length}', style: luxDisplay(28, rtl: env.rtl, letterSpacing: -0.5)),
                        const SizedBox(height: 2),
                        LuxText(
                          env.tr('pqTotal'),
                          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.3),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (place != null) ...[
              const SizedBox(height: 22),
              labLabel(Icons.place_rounded, env.tr('pqWhere'), env.color),
              LabPlaceRow(
                env: env,
                place: place,
                subtitle: place.desc,
                trailing: labArrow(env),
                onTap: () => env.open(context, place.key),
              ),
            ],
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  27  PALETTE DU LIEU
// ---------------------------------------------------------------------------
class _LabPalette extends StatefulWidget {
  final LabEnv env;
  const _LabPalette({required this.env});

  @override
  State<_LabPalette> createState() => _LabPaletteState();
}

class _LabPaletteState extends State<_LabPalette> {
  LabPlace? _p;
  List<Color> _colors = <Color>[];
  bool _loading = false;
  bool _failed = false;
  String? _copied;

  static String _hex(Color c) =>
      '#${(c.value & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  Future<void> _choose() async {
    final LabPlace? p = await labPickPlace(context, widget.env);
    if (p == null || !mounted) return;
    setState(() {
      _p = p;
      _colors = <Color>[];
      _loading = true;
      _failed = false;
      _copied = null;
    });
    try {
      final List<Color> res = await labExtractPalette(p.image);
      if (!mounted) return;
      setState(() {
        _colors = res;
        _failed = res.isEmpty;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? p = _p;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p == null)
          LabButton(
            label: env.tr('pick'),
            icon: Icons.add_photo_alternate_rounded,
            color: env.color,
            onTap: _choose,
          )
        else ...[
          LabPlaceRow(
            env: env,
            place: p,
            trailing: LuxText(
              env.tr('cmpChange'),
              style: TextStyle(color: env.color, fontSize: 12, fontWeight: FontWeight.w800),
            ),
            onTap: _choose,
          ),
          const SizedBox(height: 16),
          labImage(p.image, width: double.infinity, height: 170, radius: 22),
          const SizedBox(height: 16),
          if (_loading) labNote(env.tr('palReading')),
          if (_failed) labNote(env.tr('palFail')),
          if (_colors.isNotEmpty) ...[
            Container(
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(colors: _colors.length == 1 ? <Color>[_colors.first, _colors.first] : _colors),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 14,
              children: [
                for (final Color c in _colors)
                  LuxPress(
                    onTap: () async {
                      HapticFeedback.selectionClick();
                      await Clipboard.setData(ClipboardData(text: _hex(c)));
                      if (!mounted) return;
                      setState(() => _copied = _hex(c));
                    },
                    child: SizedBox(
                      width: 78,
                      child: Column(
                        children: [
                          Container(
                            width: 62,
                            height: 62,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: c,
                              border: Border.all(
                                color: _copied == _hex(c) ? Colors.white : Colors.white.withOpacity(0.25),
                                width: _copied == _hex(c) ? 2.4 : 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          LuxText(
                            _copied == _hex(c) ? env.tr('palCopied') : _hex(c),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _copied == _hex(c) ? env.color : ModernTheme.textMuted,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            LuxText(
              env.tr('palTap'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
            ),
          ],
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  28  TROPHÉES
// ---------------------------------------------------------------------------
class _LabTrophyDef {
  final String id;
  final IconData icon;
  final Color color;
  final String metric;
  final int target;
  const _LabTrophyDef(this.id, this.icon, this.color, this.metric, this.target);
}

const List<_LabTrophyDef> _kTrophies = [
  _LabTrophyDef('first', Icons.verified_rounded, Color(0xFFFFC857), 'visited', 1),
  _LabTrophyDef('explorer', Icons.explore_rounded, Color(0xFF2DD4BF), 'visited', 5),
  _LabTrophyDef('legend', Icons.workspace_premium_rounded, Color(0xFFFF8A4C), 'visited', 15),
  _LabTrophyDef('fan', Icons.favorite_rounded, Color(0xFFFF5C8A), 'favs', 5),
  _LabTrophyDef('plan', Icons.route_rounded, Color(0xFF22D3EE), 'trip', 3),
  _LabTrophyDef('writer', Icons.edit_note_rounded, Color(0xFF4ADE80), 'notes', 3),
  _LabTrophyDef('streak', Icons.local_fire_department_rounded, Color(0xFFFF6B3D), 'streak', 7),
  _LabTrophyDef('cats', Icons.public_rounded, Color(0xFFB69CFF), 'cats', 6),
  _LabTrophyDef('photo', Icons.camera_alt_rounded, Color(0xFF8AB4FF), 'photo', 5),
  _LabTrophyDef('quiz', Icons.quiz_rounded, Color(0xFFFFC857), 'quiz', 5),
];

class _LabTrophy extends StatelessWidget {
  final LabEnv env;
  const _LabTrophy({required this.env});

  int _metric(String m) {
    final LabStore s = env.store;
    switch (m) {
      case 'visited':
        return s.visited.where((String k) => env.place(k) != null).length;
      case 'favs':
        return env.favorites.length;
      case 'trip':
        return s.trip.length;
      case 'notes':
        return s.notes.length;
      case 'streak':
        return s.bestStreak;
      case 'cats':
        final Set<String> cats = <String>{};
        for (final String k in s.visited) {
          final LabPlace? p = env.place(k);
          if (p != null) cats.add(p.cat);
        }
        return cats.length;
      case 'photo':
        return s.photoDays.length;
      case 'quiz':
        return s.quizBest;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<int> vals = <int>[for (final _LabTrophyDef t in _kTrophies) _metric(t.metric)];
        int unlocked = 0;
        for (int i = 0; i < _kTrophies.length; i++) {
          if (vals[i] >= _kTrophies[i].target) unlocked++;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 26,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.emoji_events_rounded, color: ModernTheme.gold, size: 34),
                        const SizedBox(width: 12),
                        Expanded(
                          child: LuxText(
                            labTpl(env.tr('trSummary'), a: unlocked, b: _kTrophies.length),
                            style: luxDisplay(22, rtl: env.rtl, letterSpacing: -0.3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    labBar(unlocked / _kTrophies.length, ModernTheme.gold, height: 9),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            for (int i = 0; i < _kTrophies.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _row(_kTrophies[i], vals[i]),
              ),
          ],
        );
      },
    );
  }

  Widget _row(_LabTrophyDef t, int value) {
    final bool done = value >= t.target;
    final int shown = value > t.target ? t.target : value;
    return LuxGlass(
      radius: 22,
      fillOpacity: done ? 0.08 : 0.04,
      borderOpacity: done ? 0.3 : 0.1,
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? t.color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
              border: Border.all(color: done ? t.color : Colors.white.withOpacity(0.14), width: done ? 2 : 1),
            ),
            child: Icon(
              done ? t.icon : Icons.lock_outline_rounded,
              color: done ? t.color : ModernTheme.textMuted,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LuxText(
                  env.tr('trN_${t.id}'),
                  style: TextStyle(
                    color: done ? ModernTheme.textLight : ModernTheme.textMuted,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                LuxText(
                  labTpl(env.tr('trD_${t.metric}'), n: t.target),
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.35),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: labBar(shown / t.target, t.color, height: 6)),
                    const SizedBox(width: 10),
                    LuxText(
                      '$shown/${t.target}',
                      style: TextStyle(color: done ? t.color : ModernTheme.textMuted, fontSize: 12, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  29  CARTE DU JOUR
// ---------------------------------------------------------------------------
class _LabOracleCard {
  final String id;
  final IconData icon;
  final Color color;
  const _LabOracleCard(this.id, this.icon, this.color);
}

const List<_LabOracleCard> _kOracle = [
  _LabOracleCard('water', Icons.water_drop_rounded, Color(0xFF22D3EE)),
  _LabOracleCard('height', Icons.landscape_rounded, Color(0xFF8AB4FF)),
  _LabOracleCard('stone', Icons.fort_rounded, Color(0xFFFFC857)),
  _LabOracleCard('forest', Icons.park_rounded, Color(0xFF4ADE80)),
  _LabOracleCard('light', Icons.wb_twilight_rounded, Color(0xFFFF8A4C)),
  _LabOracleCard('slow', Icons.spa_rounded, Color(0xFF2DD4BF)),
  _LabOracleCard('wild', Icons.hiking_rounded, Color(0xFFFF6B3D)),
  _LabOracleCard('love', Icons.favorite_rounded, Color(0xFFFF5C8A)),
];

class _LabOracle extends StatelessWidget {
  final LabEnv env;
  const _LabOracle({required this.env});

  static const List<String> _forestKeys = [
    'foret_de_broceliande',
    'foret_fontainebleau',
    'chemin_des_cimes',
    'parc_monceau',
    'buttes_chaumont',
  ];

  bool _matches(String id, LabPlace p) {
    final PlaceMeta m = LabData.of(p.key);
    switch (id) {
      case 'water':
        return m.gear.contains('water');
      case 'height':
        return m.moods.contains('adventure') && m.gear.contains('hike');
      case 'stone':
        return m.gear.contains('culture') || p.cat == 'catChateauxHeritage';
      case 'forest':
        return _forestKeys.contains(p.key);
      case 'light':
        return m.gear.contains('photo');
      case 'slow':
        return m.moods.contains('calm') && m.effort == 1;
      case 'wild':
        return m.effort >= 2 && m.moods.contains('adventure');
      case 'love':
        return m.moods.contains('romance');
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final String today = LabStore.dayKey(DateTime.now());
        final bool drawn = s.oracleDay == today && s.oracleCard.isNotEmpty;
        _LabOracleCard? card;
        if (drawn) {
          for (final _LabOracleCard c in _kOracle) {
            if (c.id == s.oracleCard) card = c;
          }
        }

        Widget content;
        if (card == null) {
          content = Column(
            key: const ValueKey<String>('back'),
            children: [
              LuxGlass(
                radius: 30,
                fillOpacity: 0.06,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Icon(Icons.auto_awesome_rounded, color: env.color, size: 54),
                      const SizedBox(height: 16),
                      LuxText(
                        env.tr('orIntro'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 14, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              LabButton(
                label: env.tr('orDraw'),
                icon: Icons.style_rounded,
                color: env.color,
                onTap: () {
                  final _LabOracleCard pick = _kOracle[math.Random().nextInt(_kOracle.length)];
                  s.setOracle(today, pick.id);
                },
              ),
            ],
          );
        } else {
          final _LabOracleCard c = card;
          final int seed = labDaySeed();
          final List<LabPlace> cands = <LabPlace>[
            for (final LabPlace p in env.places) if (_matches(c.id, p)) p,
          ];
          final LabPlace? place = cands.isNotEmpty
              ? cands[seed % cands.length]
              : (env.places.isNotEmpty ? env.places[seed % env.places.length] : null);
          content = Column(
            key: const ValueKey<String>('front'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [c.color.withOpacity(0.38), c.color.withOpacity(0.08)],
                  ),
                  border: Border.all(color: c.color.withOpacity(0.7), width: 1.4),
                  boxShadow: [BoxShadow(color: c.color.withOpacity(0.25), blurRadius: 26, offset: const Offset(0, 10))],
                ),
                child: Column(
                  children: [
                    LuxText(
                      env.tr('orTitle'),
                      style: TextStyle(color: c.color, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 0.4),
                    ),
                    const SizedBox(height: 16),
                    Icon(c.icon, color: Colors.white, size: 64),
                    const SizedBox(height: 14),
                    LuxText(
                      env.tr('or_${c.id}'),
                      textAlign: TextAlign.center,
                      style: luxDisplay(34, rtl: env.rtl, letterSpacing: -0.8),
                    ),
                    const SizedBox(height: 14),
                    LuxText(
                      env.tr('or_${c.id}_d'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 14.5, height: 1.5),
                    ),
                  ],
                ),
              ),
              if (place != null) ...[
                const SizedBox(height: 22),
                labLabel(Icons.place_rounded, env.tr('orPlace'), c.color),
                LuxPress(
                  onTap: () => env.open(context, place.key),
                  child: LabHeroCard(env: env, place: place),
                ),
              ],
              const SizedBox(height: 14),
              LuxText(
                env.tr('orBack'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
              ),
            ],
          );
        }
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          child: content,
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  30  DUO : UN LIEU POUR DEUX
// ---------------------------------------------------------------------------
class _LabDuo extends StatefulWidget {
  final LabEnv env;
  const _LabDuo({required this.env});

  @override
  State<_LabDuo> createState() => _LabDuoState();
}

class _LabDuoState extends State<_LabDuo> {
  final List<String> _a = <String>[];
  final List<String> _b = <String>[];
  int _ea = 3;
  int _eb = 3;

  void _toggle(List<String> list, String mood) {
    setState(() {
      if (list.contains(mood)) {
        list.remove(mood);
      } else {
        if (list.length >= 2) list.removeAt(0);
        list.add(mood);
      }
    });
  }

  double _fit(List<String> moods, int maxEffort, PlaceMeta m) {
    int hit = 0;
    for (final String x in moods) {
      if (m.moods.contains(x)) hit++;
    }
    final double mood = moods.isEmpty ? 0.5 : hit / moods.length;
    final int over = m.effort - maxEffort;
    final double eff = over <= 0 ? 1.0 : (over == 1 ? 0.4 : 0.0);
    return 0.7 * mood + 0.3 * eff;
  }

  Widget _person(String titleKey, List<String> moods, int effort, ValueChanged<int> onEffort) {
    final LabEnv env = widget.env;
    return LuxGlass(
      radius: 24,
      fillOpacity: 0.05,
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxText(
              env.tr(titleKey),
              style: const TextStyle(color: ModernTheme.textLight, fontSize: 15.5, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            LuxText(
              env.tr('duoPick'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final String m in kLabMoods)
                  LabChip(
                    label: env.tr('mood_$m'),
                    icon: kLabMoodIcons[m],
                    selected: moods.contains(m),
                    color: env.color,
                    onTap: () => _toggle(moods, m),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            LuxText(
              env.tr('duoEffort'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (int e = 1; e <= 3; e++)
                  LabChip(
                    label: env.tr('effort$e'),
                    selected: effort == e,
                    color: env.color,
                    onTap: () => onEffort(e),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final bool ready = _a.isNotEmpty && _b.isNotEmpty;
    final List<MapEntry<double, LabPlace>> res = <MapEntry<double, LabPlace>>[];
    if (ready) {
      for (final LabPlace p in env.places) {
        final PlaceMeta m = LabData.of(p.key);
        final double fa = _fit(_a, _ea, m);
        final double fb = _fit(_b, _eb, m);
        final double score = 0.5 * math.min(fa, fb) + 0.5 * (fa + fb) / 2;
        res.add(MapEntry<double, LabPlace>(score, p));
      }
      res.sort((x, y) => y.key.compareTo(x.key));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _person('duoYou', _a, _ea, (int e) => setState(() => _ea = e)),
        const SizedBox(height: 12),
        _person('duoPartner', _b, _eb, (int e) => setState(() => _eb = e)),
        const SizedBox(height: 22),
        if (!ready)
          labNote(env.tr('duoHint'))
        else ...[
          labLabel(Icons.favorite_rounded, env.tr('duoResult'), ModernTheme.secondaryAccent),
          for (final MapEntry<double, LabPlace> e in res.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LabPlaceRow(
                env: env,
                place: e.value,
                subtitle: '${(e.key * 100).round()}% ${env.tr('duoMatch')}',
                trailing: labArrow(env),
                onTap: () => env.open(context, e.value.key),
              ),
            ),
        ],
      ],
    );
  }
}

// ===========================================================================
//  ATELIER VOYAGE — 10 FONCTIONNALITÉS DE PLUS  (31 → 40)
//
//  31  Cagnotte voyage        combien mettre de côté chaque jour avant le départ
//  32  Bingo des lieux        grille de 9 lieux, nouvelle chaque semaine
//  33  Journée type           déroulé heure par heure pour un lieu
//  34  Duel de lieux          tournoi à 8 pour couronner ton lieu préféré
//  35  Carte postale          carte avec la photo du lieu et ton message
//  36  Paires de lieux        jeu de mémoire avec les photos
//  37  Pause contemplation    respiration guidée de 1 à 5 minutes
//  38  Bilan du voyage        tes chiffres clés façon récap de fin d'année
//  39  Journal d'humeur       un emoji par jour, 14 jours d'un coup d'œil
//  40  Notes & podium         note tes lieux visités, vois ton top 3
// ===========================================================================

// ---------------------------------------------------------------------------
//  31  CAGNOTTE VOYAGE
// ---------------------------------------------------------------------------
class _LabFund extends StatefulWidget {
  final LabEnv env;
  const _LabFund({required this.env});

  @override
  State<_LabFund> createState() => _LabFundState();
}

class _LabFundState extends State<_LabFund> {
  late final TextEditingController _goal = TextEditingController(
    text: widget.env.store.fundGoal > 0 ? '${widget.env.store.fundGoal}' : '',
  );
  late final TextEditingController _saved = TextEditingController(
    text: widget.env.store.fundSaved > 0 ? '${widget.env.store.fundSaved}' : '',
  );

  @override
  void dispose() {
    _goal.dispose();
    _saved.dispose();
    super.dispose();
  }

  /// Met à jour le champ « déjà économisé » en gardant le curseur en fin de saisie.
  void _showSaved(int v) {
    final String txt = v > 0 ? '$v' : '';
    _saved.value = TextEditingValue(
      text: txt,
      selection: TextSelection.collapsed(offset: txt.length),
    );
  }

  void _adjust(int delta) {
    final LabStore s = widget.env.store;
    final int next = math.max(0, s.fundSaved + delta);
    s.setFund(s.fundGoal, next);
    _showSaved(next);
  }

  /// Confirmation de remise à zéro en deux temps, sans boîte de dialogue.
  bool _confirmingReset = false;

  /// Remet l'épargne à zéro. Objectif et date sont conservés.
  void _doReset() {
    HapticFeedback.mediumImpact();
    widget.env.store.setFund(widget.env.store.fundGoal, 0);
    _showSaved(0);
    setState(() => _confirmingReset = false);
  }

  Widget _field(TextEditingController c, Color color, ValueChanged<String> onChanged) {
    return TextField(
      controller: c,
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
      cursorColor: color,
      style: const TextStyle(color: ModernTheme.textLight, fontSize: 16, fontWeight: FontWeight.w700),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        suffixText: '€',
        suffixStyle: TextStyle(color: color, fontWeight: FontWeight.w800),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _tile(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white.withOpacity(0.04),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Column(
          children: [
            LuxText(
              value,
              style: TextStyle(color: color, fontSize: 17, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 3),
            LuxText(
              label,
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabStore s = env.store;
    const TextStyle muted12 = TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700);
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final int goal = s.fundGoal;
        final int saved = s.fundSaved;
        final double frac = goal > 0 ? (saved / goal).clamp(0.0, 1.0).toDouble() : 0.0;
        final int pct = (frac * 100).round();
        final int missing = math.max(0, goal - saved);
        final DateTime? d = s.tripDate;
        final int days = d == null ? 0 : labDaysLeft(d);
        final bool planning = goal > 0 && missing > 0 && days > 0;

        // Résumé selon l'état : objectif atteint, calcul par jour, ou rappel.
        Widget? summary;
        if (goal > 0 && missing == 0) {
          summary = LuxText(
            env.tr('fundDone'),
            style: const TextStyle(color: ModernTheme.gold, fontSize: 14, fontWeight: FontWeight.w800),
          );
        } else if (planning) {
          final int perDay = (missing / days).ceil();
          final int perWeek = (missing / days * 7).ceil();
          final int perMonth = (missing / days * 30).ceil();
          summary = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _tile('$perDay €', env.tr('fundDayS'), ModernTheme.gold),
                  const SizedBox(width: 8),
                  _tile('$perWeek €', env.tr('fundWeekS'), env.color),
                  const SizedBox(width: 8),
                  _tile('$perMonth €', env.tr('fundMonthS'), env.color),
                ],
              ),
              const SizedBox(height: 12),
              LuxText(
                labTpl(env.tr('fundDaysLeft'), n: days) + (d == null ? '' : ' · ${labFmtDate(d)}'),
                style: muted12,
              ),
              const SizedBox(height: 8),
              LuxText(
                env.tr('fundTip'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
              ),
            ],
          );
        } else if (goal > 0 && missing > 0) {
          summary = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LuxText(
                labTpl(env.tr('fundLeft'), n: missing),
                style: TextStyle(color: env.color, fontSize: 14, fontWeight: FontWeight.w800),
              ),
              if (d == null) ...[
                const SizedBox(height: 8),
                LuxText(
                  env.tr('fundNoDate'),
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
                ),
              ],
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LuxGlass(
              radius: 28,
              fillOpacity: 0.06,
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LuxText(env.tr('fundSaved'), style: muted12),
                    const SizedBox(height: 4),
                    LuxText('$saved €', style: luxDisplay(44, rtl: env.rtl, letterSpacing: -1.2)),
                    const SizedBox(height: 14),
                    labBar(frac, env.color, height: 10),
                    if (goal > 0) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          LuxText(
                            labTpl(env.tr('fundPct'), n: pct),
                            style: TextStyle(color: env.color, fontSize: 12.5, fontWeight: FontWeight.w800),
                          ),
                          const Spacer(),
                          LuxText(labTpl(env.tr('fundOf'), n: goal), style: muted12),
                        ],
                      ),
                    ],
                    if (summary != null) ...[
                      const SizedBox(height: 16),
                      summary,
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            labLabel(Icons.flag_rounded, env.tr('fundGoal'), env.color),
            _field(_goal, env.color, (String v) => s.setFund(int.tryParse(v) ?? 0, s.fundSaved)),
            const SizedBox(height: 18),
            labLabel(Icons.savings_rounded, env.tr('fundSaved'), env.color),
            _field(_saved, env.color, (String v) => s.setFund(s.fundGoal, int.tryParse(v) ?? 0)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                LabChip(label: '− 10 €', selected: false, color: env.color, onTap: () => _adjust(-10)),
                LabChip(label: '+ 10 €', selected: false, color: env.color, onTap: () => _adjust(10)),
                LabChip(label: '+ 50 €', selected: false, color: env.color, onTap: () => _adjust(50)),
                LabChip(label: '+ 100 €', selected: false, color: env.color, onTap: () => _adjust(100)),
              ],
            ),
            const SizedBox(height: 14),
            if (_confirmingReset) ...[
              LuxText(
                env.tr('fundResetAsk'),
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  LabButton(
                    label: env.tr('fundResetOk'),
                    icon: Icons.restart_alt_rounded,
                    color: env.color,
                    onTap: _doReset,
                  ),
                  LabButton(
                    label: env.tr('fundCancel'),
                    icon: Icons.close_rounded,
                    color: env.color,
                    filled: false,
                    onTap: () => setState(() => _confirmingReset = false),
                  ),
                ],
              ),
            ] else
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: LabButton(
                  label: env.tr('fundReset'),
                  icon: Icons.restart_alt_rounded,
                  color: env.color,
                  filled: false,
                  onTap: saved > 0 ? () => setState(() => _confirmingReset = true) : null,
                ),
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  32  BINGO DES LIEUX
// ---------------------------------------------------------------------------
class _LabBingo extends StatelessWidget {
  final LabEnv env;
  const _LabBingo({required this.env});

  static const List<List<int>> _lines = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6],
  ];

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    final List<LabPlace> pool = List<LabPlace>.from(env.places)..shuffle(math.Random(labDaySeed() ~/ 7));
    final List<LabPlace> grid = pool.take(9).toList();
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        bool got(int i) => i < grid.length && s.visited.contains(grid[i].key);
        int lines = 0;
        for (final List<int> l in _lines) {
          if (got(l[0]) && got(l[1]) && got(l[2])) lines++;
        }
        final bool full = grid.length == 9 && List<int>.generate(9, (int i) => i).every(got);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                LuxText('$lines', style: luxDisplay(40, rtl: env.rtl, letterSpacing: -1)),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxText(
                    '${env.tr('bingoLines')} / 8',
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13.5, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            if (full) ...[
              const SizedBox(height: 8),
              LuxText(
                env.tr('bingoFull'),
                style: const TextStyle(color: ModernTheme.gold, fontSize: 14, fontWeight: FontWeight.w800),
              ),
            ],
            const SizedBox(height: 14),
            for (int r = 0; r < 3; r++)
              Row(
                children: [
                  for (int c = 0; c < 3; c++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: r * 3 + c < grid.length
                            ? _cell(grid[r * 3 + c], got(r * 3 + c))
                            : const SizedBox.shrink(),
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 12),
            LuxText(
              env.tr('bingoHint'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.4),
            ),
          ],
        );
      },
    );
  }

  Widget _cell(LabPlace p, bool done) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        env.store.toggleVisited(p.key);
      },
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              labImage(p.image, radius: 0),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
                    stops: const [0.35, 1.0],
                  ),
                ),
              ),
              if (done)
                Container(
                  color: const Color(0xFF4ADE80).withOpacity(0.38),
                  alignment: Alignment.center,
                  child: const Icon(Icons.check_circle_rounded, color: Colors.white, size: 34),
                ),
              Positioned(
                left: 6,
                right: 6,
                bottom: 6,
                child: LuxText(
                  p.name,
                  style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800, height: 1.15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  33  JOURNÉE TYPE
// ---------------------------------------------------------------------------
class _LabDay extends StatefulWidget {
  final LabEnv env;
  const _LabDay({required this.env});

  @override
  State<_LabDay> createState() => _LabDayState();
}

class _LabDayState extends State<_LabDay> {
  LabPlace? _p;
  double _start = 9;

  Future<void> _choose() async {
    final LabPlace? p = await labPickPlace(context, widget.env);
    if (p == null || !mounted) return;
    setState(() => _p = p);
  }

  String _fmt(double h) {
    final int m = (h * 60).round();
    final String hh = ((m ~/ 60) % 24).toString().padLeft(2, '0');
    final String mm = (m % 60).toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? p = _p;
    final List<List<dynamic>> events = <List<dynamic>>[];
    if (p != null) {
      final double hours = LabData.of(p.key).hours;
      events.add(<dynamic>[_start, Icons.login_rounded, 'dayArrive']);
      events.add(<dynamic>[_start + 0.5, Icons.explore_rounded, 'dayVisit']);
      double end = _start + hours;
      if (hours >= 4) {
        final double lunch = ((_start + hours / 2) * 2).round() / 2;
        events.add(<dynamic>[lunch, Icons.restaurant_rounded, 'dayLunch']);
        end += 1;
      }
      if (hours > 1.5) {
        events.add(<dynamic>[end - 0.5, Icons.photo_camera_rounded, 'dayPhoto']);
      }
      events.add(<dynamic>[end, Icons.logout_rounded, 'dayLeave']);
      events.sort((List<dynamic> a, List<dynamic> b) => (a[0] as double).compareTo(b[0] as double));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p == null)
          LabButton(label: env.tr('pick'), icon: Icons.add_location_alt_rounded, color: env.color, onTap: _choose)
        else ...[
          LabPlaceRow(
            env: env,
            place: p,
            subtitle: '${labHours(LabData.of(p.key).hours, env.lang)} · ${env.tr('effort${LabData.of(p.key).effort}')}',
            trailing: LuxText(
              env.tr('cmpChange'),
              style: TextStyle(color: env.color, fontSize: 12, fontWeight: FontWeight.w800),
            ),
            onTap: _choose,
          ),
          const SizedBox(height: 18),
          labLabel(Icons.schedule_rounded, env.tr('dayStart'), env.color),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final double h in <double>[7, 8, 9, 10, 11])
                LabChip(
                  label: _fmt(h),
                  selected: _start == h,
                  color: env.color,
                  onTap: () => setState(() => _start = h),
                ),
            ],
          ),
          const SizedBox(height: 20),
          for (final List<dynamic> e in events)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LuxGlass(
                radius: 20,
                fillOpacity: 0.05,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    SizedBox(
                      width: 56,
                      child: LuxText(
                        _fmt(e[0] as double),
                        style: TextStyle(color: env.color, fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                    ),
                    Icon(e[1] as IconData, color: ModernTheme.textLight, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LuxText(
                        env.tr(e[2] as String),
                        style: const TextStyle(color: ModernTheme.textLight, fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  34  DUEL DE LIEUX
// ---------------------------------------------------------------------------
class _LabDuel extends StatefulWidget {
  final LabEnv env;
  const _LabDuel({required this.env});

  @override
  State<_LabDuel> createState() => _LabDuelState();
}

class _LabDuelState extends State<_LabDuel> {
  List<LabPlace> _round = <LabPlace>[];
  List<LabPlace> _winners = <LabPlace>[];
  int _i = 0;
  LabPlace? _champ;

  void _start() {
    final List<LabPlace> pool = List<LabPlace>.from(widget.env.places)..shuffle();
    setState(() {
      _round = pool.take(8).toList();
      _winners = <LabPlace>[];
      _i = 0;
      _champ = null;
    });
  }

  void _pick(LabPlace w) {
    HapticFeedback.selectionClick();
    _winners.add(w);
    _i += 2;
    LabPlace? champ;
    if (_i >= _round.length) {
      if (_winners.length == 1) {
        champ = _winners.first;
        widget.env.store.setDuelChamp(champ.key);
      } else {
        _round = _winners;
        _winners = <LabPlace>[];
        _i = 0;
      }
    }
    setState(() => _champ = champ);
  }

  Widget _card(LabPlace p) {
    return Expanded(
      child: LuxPress(
        onTap: () => _pick(p),
        child: LuxGlass(
          radius: 22,
          fillOpacity: 0.06,
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              labImage(p.image, width: double.infinity, height: 150, radius: 16),
              const SizedBox(height: 10),
              LuxText(
                p.name,
                textAlign: TextAlign.center,
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w800, height: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? champ = _champ;
    final bool playing = _round.isNotEmpty && champ == null;
    final LabPlace? last = env.place(env.store.duelChamp);
    String stage = 'duelF';
    if (_round.length >= 8) {
      stage = 'duelQ';
    } else if (_round.length >= 4) {
      stage = 'duelS';
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (champ != null) ...[
          labLabel(Icons.emoji_events_rounded, env.tr('duelWin'), ModernTheme.gold),
          LuxPress(
            onTap: () => env.open(context, champ.key),
            child: LabHeroCard(env: env, place: champ),
          ),
          const SizedBox(height: 16),
        ],
        if (playing) ...[
          labLabel(Icons.sports_mma_rounded, '${env.tr(stage)} · ${_i ~/ 2 + 1}/${_round.length ~/ 2}', env.color),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _card(_round[_i]),
              const SizedBox(width: 12),
              _card(_round[_i + 1]),
            ],
          ),
        ] else ...[
          if (champ == null && last != null) ...[
            labLabel(Icons.emoji_events_rounded, env.tr('duelLast'), ModernTheme.gold),
            LabPlaceRow(
              env: env,
              place: last,
              trailing: labArrow(env),
              onTap: () => env.open(context, last.key),
            ),
            const SizedBox(height: 16),
          ],
          Center(
            child: LabButton(
              label: champ == null ? env.tr('duelStart') : env.tr('duelAgain'),
              icon: Icons.play_arrow_rounded,
              color: env.color,
              onTap: _start,
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  35  CARTE POSTALE
//  Vraie carte recto / verso qui se retourne en 3D : trois styles (classique,
//  rétro « par avion », chic), timbre dentelé, cachet de la poste ondulé,
//  message écrit « au stylo » et lignes d'adresse.
// ---------------------------------------------------------------------------

/// Coupe un nom long en deux lignes équilibrées (toujours entre les mots).
String _pcBreak(String name) {
  final String n = name.trim();
  if (n.length <= 13 || !n.contains(' ')) return n;
  final List<String> w = n.split(RegExp(r'\s+'));
  int best = 1;
  int bestDiff = 1 << 30;
  for (int i = 1; i < w.length; i++) {
    final int a = w.sublist(0, i).join(' ').length;
    final int b = w.sublist(i).join(' ').length;
    final int d = (a - b).abs();
    if (d < bestDiff) {
      bestDiff = d;
      best = i;
    }
  }
  return '${w.sublist(0, best).join(' ')}\n${w.sublist(best).join(' ')}';
}


/// Liseré de rayures obliques rouge / crème / bleu façon enveloppe « par avion ».
/// Les rayures restent exclusivement sur les quatre bordures.
class _PcStripeFramePainter extends CustomPainter {
  final double width;
  final double radius;
  final Color red;
  final Color blue;
  final Color gap;

  const _PcStripeFramePainter({
    required this.width,
    required this.radius,
    this.red = ModernTheme.postcardRed,
    this.blue = ModernTheme.postcardBlue,
    this.gap = ModernTheme.postcardPaper,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || width <= 0) return;

    final double band = math.min(
      width,
      math.min(size.width, size.height) / 2,
    );

    final RRect outer = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final List<Color> colors = [red, gap, blue, gap];
    final double stripeWidth = math.max(1.0, width * 0.95);
    final double h = size.height;

    // Dessine les rayures uniquement dans une bande donnée.
    void drawStripeBand(Rect bandRect) {
      canvas.save();

      // Limite le dessin à la forme arrondie extérieure.
      canvas.clipRRect(outer);

      // Limite ensuite le dessin à la bordure concernée.
      canvas.clipRect(bandRect);

      int index = 0;

      for (double x = -h;
      x < size.width + h;
      x += stripeWidth) {
        final Path stripe = Path()
          ..moveTo(x, 0)
          ..lineTo(x + stripeWidth, 0)
          ..lineTo(x + stripeWidth + h, h)
          ..lineTo(x + h, h)
          ..close();

        canvas.drawPath(
          stripe,
          Paint()..color = colors[index % colors.length],
        );

        index++;
      }

      canvas.restore();
    }

    // Bordure supérieure.
    drawStripeBand(
      Rect.fromLTWH(0, 0, size.width, band),
    );

    // Bordure inférieure.
    drawStripeBand(
      Rect.fromLTWH(
        0,
        size.height - band,
        size.width,
        band,
      ),
    );

    // Bordure gauche.
    drawStripeBand(
      Rect.fromLTWH(0, 0, band, size.height),
    );

    // Bordure droite.
    drawStripeBand(
      Rect.fromLTWH(
        size.width - band,
        0,
        band,
        size.height,
      ),
    );
  }

  @override
  bool shouldRepaint(
      covariant _PcStripeFramePainter oldDelegate,
      ) {
    return oldDelegate.width != width ||
        oldDelegate.radius != radius ||
        oldDelegate.red != red ||
        oldDelegate.blue != blue ||
        oldDelegate.gap != gap;
  }
}

/// Cachet de la poste : deux cercles, petit motif central et (optionnel)
/// quatre lignes ondulées d'oblitération vers la droite. Aucun texte.
class _PcPostmarkPainter extends CustomPainter {
  final Color color;
  final bool waves;

  const _PcPostmarkPainter({
    required this.color,
    this.waves = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double d = size.height;
    final Offset c = Offset(d / 2, d / 2);
    final double r = d / 2 - 1.5;
    final double ri = r - d * 0.16;
    final Paint ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.1, d * 0.03);
    canvas.drawCircle(c, r, ring);
    canvas.drawCircle(c, ri, ring..strokeWidth = math.max(0.8, d * 0.02));

    // Petite étoile à huit branches au centre.
    final Paint ray = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.0, d * 0.025)
      ..strokeCap = StrokeCap.round;
    for (int k = 0; k < 8; k++) {
      final double ang = k * math.pi / 4;
      final double r0 = d * 0.05;
      final double r1 = d * (k.isEven ? 0.21 : 0.15);
      canvas.drawLine(
        Offset(c.dx + r0 * math.cos(ang), c.dy + r0 * math.sin(ang)),
        Offset(c.dx + r1 * math.cos(ang), c.dy + r1 * math.sin(ang)),
        ray,
      );
    }

    if (waves) {
      final Paint wp = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..strokeCap = StrokeCap.round;
      for (int k = 0; k < 4; k++) {
        final double y = d * 0.30 + k * d * 0.14;
        final Path p = Path()..moveTo(d - 3, y);
        for (double x = d - 3; x <= size.width; x += 2) {
          p.lineTo(x, y + math.sin((x - d) * 0.42) * 2.0);
        }
        canvas.drawPath(p, wp);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PcPostmarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.waves != waves;
}

/// Contour de timbre : rectangle dont le bord est vraiment découpé de
/// petits demi-cercles (les trous laissent voir ce qu'il y a dessous).
class _PcStampShapePainter extends CustomPainter {
  final Color fill;
  const _PcStampShapePainter({required this.fill});

  @override
  void paint(Canvas canvas, Size size) {
    final double r = math.max(1.5, size.width * 0.04);
    final double step = r * 2.7;
    final int nx = math.max(4, (size.width / step).round());
    final int ny = math.max(4, (size.height / step).round());
    final Path holes = Path();
    for (int i = 0; i <= nx; i++) {
      final double cx = size.width * i / nx;
      holes.addOval(Rect.fromCircle(center: Offset(cx, 0), radius: r));
      holes.addOval(Rect.fromCircle(center: Offset(cx, size.height), radius: r));
    }
    for (int j = 1; j < ny; j++) {
      final double cy = size.height * j / ny;
      holes.addOval(Rect.fromCircle(center: Offset(0, cy), radius: r));
      holes.addOval(Rect.fromCircle(center: Offset(size.width, cy), radius: r));
    }
    final Path stamp = Path.combine(
      ui.PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      holes,
    );
    canvas.drawShadow(stamp, Colors.black.withOpacity(0.7), 2.2, false);
    canvas.drawPath(stamp, Paint()..color = fill);
  }

  @override
  bool shouldRepaint(covariant _PcStampShapePainter oldDelegate) => oldDelegate.fill != fill;
}

/// Timbre-poste dentelé : cadre crème et vignette colorée avec l'icône de la catégorie.
class _PcStamp extends StatelessWidget {
  final double width;
  final Color color;
  final IconData icon;

  const _PcStamp({
    required this.width,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final double h = width * 1.22;
    return SizedBox(
      width: width,
      height: h,
      child: CustomPaint(
        painter: const _PcStampShapePainter(fill: Color(0xFFFFFCF3)),
        child: Padding(
          padding: EdgeInsets.all(width * 0.13),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: luxGradient(color),
              borderRadius: BorderRadius.circular(1.5),
            ),
            child: Center(
              child: Icon(icon, size: width * 0.46, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class _LabPostcard extends StatefulWidget {
  final LabEnv env;
  const _LabPostcard({required this.env});

  @override
  State<_LabPostcard> createState() => _LabPostcardState();
}

class _LabPostcardState extends State<_LabPostcard> with SingleTickerProviderStateMixin {
  final TextEditingController _c = TextEditingController();
  final FocusNode _focus = FocusNode();
  late final AnimationController _flip =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 650));
  LabPlace? _p;
  bool _copied = false;
  int _style = 0; // 0 classique · 1 rétro · 2 chic

  static const Color _pen = Color(0xFF27407E);

  @override
  void initState() {
    super.initState();
    // Dès que l'on écrit, la carte se retourne pour montrer le verso en direct.
    _focus.addListener(() {
      if (_focus.hasFocus) _setBack(true);
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    _flip.dispose();
    _c.dispose();
    super.dispose();
  }

  bool get _isBack => _flip.status == AnimationStatus.completed || _flip.status == AnimationStatus.forward;

  void _setBack(bool back) {
    if (back) {
      _flip.forward();
    } else {
      _flip.reverse();
    }
  }

  void _toggle() {
    HapticFeedback.selectionClick();
    _setBack(!_isBack);
  }

  Future<void> _choose() async {
    final LabPlace? p = await labPickPlace(context, widget.env);
    if (p == null || !mounted) return;
    setState(() {
      _p = p;
      _copied = false;
    });
    _flip.reverse();
  }

  double _ls(LabEnv env, double v) => env.rtl ? 0.0 : v;

  List<BoxShadow> _shadow(double u) => <BoxShadow>[
    BoxShadow(color: Colors.black.withOpacity(0.45), blurRadius: 28 * u, offset: Offset(0, 16 * u)),
    BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 6 * u, offset: Offset(0, 2 * u)),
  ];

  Widget _photo(LabPlace p) => labImage(p.image, width: double.infinity, height: double.infinity, radius: 0);

  Widget _gloss() {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                Colors.white.withOpacity(0.20),
                Colors.white.withOpacity(0.0),
                Colors.white.withOpacity(0.0),
                Colors.white.withOpacity(0.07),
              ],
              stops: const <double>[0.0, 0.35, 0.7, 1.0],
            ),
          ),
        ),
      ),
    );
  }

  Widget _seal(LabPlace p, double u, {double size = 34}) {
    return Container(
      width: size * u,
      height: size * u,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Color(0xFFFFE08A), ModernTheme.gold, Color(0xFFE8A93A)],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.85), width: 1.6),
        boxShadow: <BoxShadow>[
          BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 8 * u, offset: Offset(0, 3 * u)),
        ],
      ),
      child: Icon(LuxCategory.icon(p.cat), size: size * 0.5 * u, color: ModernTheme.postcardInk),
    );
  }

  // ------------------------------------------------------------------ RECTO
  Widget _frontFace(LabEnv env, LabPlace p) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints bc) {
          final double u = bc.maxWidth / 340;
          switch (_style) {
            case 1:
              return _frontVintage(env, p, u);
            case 2:
              return _frontModern(env, p, u);
            default:
              return _frontClassic(env, p, u);
          }
        },
      ),
    );
  }

  /// Style 0 : tirage photo dans une bordure de papier crème.
  Widget _frontClassic(LabEnv env, LabPlace p, double u) {
    return Container(
      padding: EdgeInsets.all(10 * u),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8 * u),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[ModernTheme.postcardPaper, ModernTheme.postcardPaperShade],
        ),
        boxShadow: _shadow(u),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3 * u),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            _photo(p),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: <Color>[Colors.black.withOpacity(0.18), Colors.transparent, Colors.black.withOpacity(0.72)],
                    stops: const <double>[0.0, 0.4, 1.0],
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 10 * u,
              start: 12 * u,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8 * u, vertical: 3.5 * u),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.28),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.35)),
                ),
                child: Text(
                  env.tr('tool_postcard').toUpperCase(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8.5 * u,
                    fontWeight: FontWeight.w400,
                    letterSpacing: _ls(env, 1.8),
                  ),
                ),
              ),
            ),
            PositionedDirectional(top: 9 * u, end: 10 * u, child: _seal(p, u)),
            PositionedDirectional(
              start: 14 * u,
              end: 14 * u,
              bottom: 12 * u,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(width: 18 * u, height: 1.5, color: ModernTheme.gold),
                      SizedBox(width: 8 * u),
                      Text(
                        env.tr('pcFrom'),
                        style: TextStyle(
                          fontFamily: env.rtl ? null : 'Georgia',
                          fontFamilyFallback: env.rtl ? null : const <String>['Times New Roman', 'serif'],
                          fontStyle: FontStyle.italic,
                          color: Colors.white.withOpacity(0.92),
                          fontSize: 14 * u,
                          shadows: const <Shadow>[Shadow(color: Color(0x99000000), blurRadius: 6, offset: Offset(0, 1))],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3 * u),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      _pcBreak(p.name),
                      style: luxDisplay(31 * u, rtl: env.rtl, height: 1.02, letterSpacing: -0.5).copyWith(
                        fontWeight: FontWeight.w400,
                        shadows: const <Shadow>[Shadow(color: Color(0xAA000000), blurRadius: 10, offset: Offset(0, 2))],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _gloss(),
          ],
        ),
      ),
    );
  }

  /// Style 1 : enveloppe « par avion », photo sépia, lettrage rétro.
  Widget _frontVintage(LabEnv env, LabPlace p, double u) {
    final String name = _pcBreak(p.name).toUpperCase();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8 * u),
        color: ModernTheme.postcardPaper,
        boxShadow: _shadow(u),
      ),
      child: CustomPaint(
        foregroundPainter: _PcStripeFramePainter(width: 7 * u, radius: 8 * u),
        child: Padding(
          padding: EdgeInsets.all(12 * u),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2 * u),
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ColorFiltered(
                  colorFilter: const ColorFilter.matrix(<double>[
                    0.666, 0.423, 0.104, 0, 0,
                    0.192, 0.827, 0.092, 0, 0,
                    0.150, 0.294, 0.522, 0, 0,
                    0, 0, 0, 1, 0,
                  ]),
                  child: _photo(p),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 1.05,
                        colors: <Color>[Colors.transparent, Colors.black.withOpacity(0.40)],
                        stops: const <double>[0.55, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[Colors.transparent, Colors.black.withOpacity(0.55)],
                        stops: const <double>[0.4, 1.0],
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 10 * u,
                  start: 8 * u,
                  child: Transform.rotate(
                    angle: -0.05,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8 * u, vertical: 3 * u),
                      decoration: BoxDecoration(
                        color: ModernTheme.postcardRed,
                        borderRadius: BorderRadius.circular(2 * u),
                        border: Border.all(color: Colors.white.withOpacity(0.85), width: 1),
                      ),
                      child: Text(
                        'PAR AVION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.5 * u,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1.8,
                        ),
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 6 * u,
                  end: 8 * u,
                  child: SizedBox(
                    width: 54 * u,
                    height: 54 * u,
                    child: CustomPaint(
                      painter: _PcPostmarkPainter(
                        color: ModernTheme.postcardPaper.withOpacity(0.92),
                        waves: false,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 8 * u,
                  right: 8 * u,
                  bottom: 9 * u,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        env.tr('pcFrom'),
                        style: TextStyle(
                          fontFamily: env.rtl ? null : 'Georgia',
                          fontFamilyFallback: env.rtl ? null : const <String>['Times New Roman', 'serif'],
                          fontStyle: FontStyle.italic,
                          color: ModernTheme.postcardPaper,
                          fontSize: 13 * u,
                          shadows: const <Shadow>[Shadow(color: Color(0xAA000000), blurRadius: 6, offset: Offset(0, 1))],
                        ),
                      ),
                      SizedBox(height: 2 * u),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: env.rtl ? null : 'Georgia',
                            fontFamilyFallback: env.rtl ? null : const <String>['Times New Roman', 'serif'],
                            fontSize: 34 * u,
                            fontWeight: FontWeight.w400,
                            letterSpacing: env.rtl ? 0 : 1.2 * u,
                            height: 1.04,
                            color: const Color(0xFFFFF4D6),
                            shadows: const <Shadow>[Shadow(color: Color(0xCC000000), blurRadius: 8, offset: Offset(0, 2))],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                _gloss(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Style 2 : photo plein cadre, filet blanc et étiquette de verre dépoli.
  Widget _frontModern(LabEnv env, LabPlace p, double u) {
    final Color cat = LuxCategory.color(p.cat);
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(22 * u), boxShadow: _shadow(u)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22 * u),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            _photo(p),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: <Color>[Colors.black.withOpacity(0.28), Colors.transparent, Colors.black.withOpacity(0.55)],
                    stops: const <double>[0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: Padding(
                  padding: EdgeInsets.all(9 * u),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15 * u),
                      border: Border.all(color: Colors.white.withOpacity(0.5), width: 1),
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 19 * u,
              start: 21 * u,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 7 * u,
                    height: 7 * u,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cat,
                      boxShadow: <BoxShadow>[BoxShadow(color: cat.withOpacity(0.8), blurRadius: 6)],
                    ),
                  ),
                  SizedBox(width: 7 * u),
                  Text(
                    env.catLabel(p.cat).toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9 * u,
                      fontWeight: FontWeight.w400,
                      letterSpacing: _ls(env, 2.2),
                      shadows: const <Shadow>[Shadow(color: Color(0x99000000), blurRadius: 6)],
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              start: 17 * u,
              end: 17 * u,
              bottom: 17 * u,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16 * u),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: Container(
                    padding: EdgeInsetsDirectional.fromSTEB(14 * u, 10 * u, 10 * u, 10 * u),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(16 * u),
                      border: Border.all(color: Colors.white.withOpacity(0.35)),
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                env.tr('pcFrom').toUpperCase(),
                                style: TextStyle(
                                  color: ModernTheme.gold,
                                  fontSize: 8.5 * u,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: _ls(env, 2.2),
                                ),
                              ),
                              SizedBox(height: 3 * u),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(
                                  _pcBreak(p.name),
                                  style: luxDisplay(21 * u, rtl: env.rtl, height: 1.1, letterSpacing: -0.3)
                                      .copyWith(fontWeight: FontWeight.w400),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8 * u),
                        _seal(p, u, size: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            _gloss(),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ VERSO
  Widget _addressLine(String text, double u) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: 20 * u,
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.bottomStart,
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontFamilyFallback: const <String>['Times New Roman', 'serif'],
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w400,
                color: _pen,
                fontSize: 12.5 * u,
                height: 1.0,
              ),
            ),
          ),
        ),
        SizedBox(height: 4 * u),
        SizedBox(
          height: 2,
          width: double.infinity,
          child: CustomPaint(
            painter: _DashedDividerPainter(color: ModernTheme.postcardInkMuted.withOpacity(0.55)),
          ),
        ),
      ],
    );
  }

  Widget _backFace(LabEnv env, LabPlace p) {
    final Color cat = LuxCategory.color(p.cat);
    return AspectRatio(
      aspectRatio: 1.5,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints bc) {
          final double u = bc.maxWidth / 340;
          final String msg = _c.text.trim();
          final int n = msg.length;
          final double fs = (n <= 40 ? 15.0 : (n <= 90 ? 13.2 : 11.6)) * u;
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10 * u),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[Color(0xFFFBF6EA), ModernTheme.postcardPaper, ModernTheme.postcardPaperShade],
                stops: <double>[0.0, 0.55, 1.0],
              ),
              boxShadow: _shadow(u),
            ),
            child: CustomPaint(
              foregroundPainter: _PcStripeFramePainter(width: 5 * u, radius: 10 * u),
              child: Padding(
                padding: EdgeInsets.fromLTRB(20 * u, 18 * u, 20 * u, 16 * u),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // ---- message
                    Expanded(
                      flex: 11,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            env.tr('tool_postcard').toUpperCase(),
                            style: TextStyle(
                              color: ModernTheme.postcardRed,
                              fontSize: 8.5 * u,
                              fontWeight: FontWeight.w400,
                              letterSpacing: _ls(env, 2.4),
                            ),
                          ),
                          SizedBox(height: 8 * u),
                          Expanded(
                            child: ClipRect(
                              child: Align(
                                alignment: AlignmentDirectional.topStart,
                                child: Text(
                                  msg.isEmpty ? env.tr('pcHint') : msg,
                                  style: TextStyle(
                                    fontFamily: 'Georgia',
                                    fontFamilyFallback: const <String>['Times New Roman', 'serif'],
                                    fontStyle: FontStyle.italic,
                                    color: msg.isEmpty ? _pen.withOpacity(0.35) : _pen,
                                    fontSize: msg.isEmpty ? 13 * u : fs,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Icon(Icons.favorite_rounded, size: 12 * u, color: ModernTheme.postcardRed),
                        ],
                      ),
                    ),
                    // ---- séparateur
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10 * u, vertical: 2 * u),
                      child: Container(width: 1, color: ModernTheme.postcardInkMuted.withOpacity(0.35)),
                    ),
                    // ---- timbre, cachet et adresse
                    Expanded(
                      flex: 9,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          SizedBox(
                            height: 64 * u,
                            child: Stack(
                              children: <Widget>[
                                PositionedDirectional(
                                  top: 0,
                                  end: 0,
                                  child: Transform.rotate(
                                    angle: 0.04,
                                    child: _PcStamp(
                                      width: 46 * u,
                                      color: cat,
                                      icon: LuxCategory.icon(p.cat),
                                    ),
                                  ),
                                ),
                                PositionedDirectional(
                                  top: 8 * u,
                                  end: 6 * u,
                                  child: Transform(
                                    alignment: Alignment.center,
                                    transform: Matrix4.diagonal3Values(env.rtl ? -1.0 : 1.0, 1.0, 1.0),
                                    child: SizedBox(
                                      width: 92 * u,
                                      height: 54 * u,
                                      child: CustomPaint(
                                        painter: _PcPostmarkPainter(
                                          color: const Color(0xFF3A3F63).withOpacity(0.8),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          _addressLine(p.name, u),
                          SizedBox(height: 2 * u),
                          _addressLine(env.catLabel(p.cat), u),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ------------------------------------------------------- COMPOSANTS DE PAGE
  Widget _flipper(LabEnv env, LabPlace p) {
    return LuxPress(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _flip,
        builder: (BuildContext context, Widget? _) {
          final double t = Curves.easeInOutCubic.transform(_flip.value);
          final double angle = t * math.pi;
          final bool showBack = angle > math.pi / 2;
          final double lift = 1 - 0.05 * math.sin(angle);
          return Transform.rotate(
            angle: -0.012,
            child: Transform.scale(
              scale: lift,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0011)
                  ..rotateY(angle),
                child: showBack
                    ? Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(math.pi),
                  child: _backFace(env, p),
                )
                    : _frontFace(env, p),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _styleChips(LabEnv env) {
    final List<String> labels = <String>[
      env.tr('pcStyleClassic'),
      env.tr('pcStyleVintage'),
      env.tr('pcStyleModern'),
    ];
    const List<IconData> icons = <IconData>[
      Icons.photo_rounded,
      Icons.flight_rounded,
      Icons.auto_awesome_rounded,
    ];
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: <Widget>[
          for (int i = 0; i < labels.length; i++) ...<Widget>[
            LabChip(
              label: labels[i],
              icon: icons[i],
              selected: _style == i,
              color: env.color,
              onTap: () {
                setState(() => _style = i);
                _setBack(false);
              },
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }

  Widget _emptyCard(LabEnv env) {
    return LuxPress(
      onTap: _choose,
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints bc) {
            final double u = bc.maxWidth / 340;
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10 * u),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Color(0xFFFBF6EA), ModernTheme.postcardPaper, ModernTheme.postcardPaperShade],
                  stops: <double>[0.0, 0.55, 1.0],
                ),
                boxShadow: _shadow(u),
              ),
              child: CustomPaint(
                foregroundPainter: _PcStripeFramePainter(width: 5 * u, radius: 10 * u),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Transform.rotate(
                        angle: 0.05,
                        child: _PcStamp(
                          width: 48 * u,
                          color: env.color,
                          icon: Icons.add_photo_alternate_rounded,
                        ),
                      ),
                      SizedBox(height: 14 * u),
                      Text(
                        env.tr('tool_postcard').toUpperCase(),
                        style: TextStyle(
                          color: ModernTheme.postcardRed,
                          fontSize: 9 * u,
                          fontWeight: FontWeight.w400,
                          letterSpacing: _ls(env, 2.6),
                        ),
                      ),
                      SizedBox(height: 4 * u),
                      Text(
                        env.tr('pick'),
                        style: luxDisplay(20 * u, color: ModernTheme.postcardInk, rtl: env.rtl, letterSpacing: -0.2)
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? p = _p;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (p == null) ...<Widget>[
            _emptyCard(env),
            const SizedBox(height: 16),
            Center(
              child: LabButton(
                label: env.tr('pick'),
                icon: Icons.add_photo_alternate_rounded,
                color: env.color,
                onTap: _choose,
              ),
            ),
          ] else ...<Widget>[
            _styleChips(env),
            const SizedBox(height: 16),
            _flipper(env, p),
            const SizedBox(height: 12),
            Center(
              child: Text(
                env.tr('pcTapHint'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11.5, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _c,
              focusNode: _focus,
              minLines: 2,
              maxLines: 4,
              maxLength: 140,
              cursorColor: env.color,
              onChanged: (String v) => setState(() => _copied = false),
              style: const TextStyle(color: ModernTheme.textLight, fontSize: 14.5, height: 1.45),
              decoration: InputDecoration(
                hintText: env.tr('pcHint'),
                hintStyle: const TextStyle(color: ModernTheme.textMuted, fontSize: 14),
                counterStyle: const TextStyle(color: ModernTheme.textMuted),
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                LabButton(
                  label: env.tr('cmpChange'),
                  icon: Icons.swap_horiz_rounded,
                  color: env.color,
                  filled: false,
                  onTap: _choose,
                ),
                LabButton(
                  label: env.tr('pcFlip'),
                  icon: Icons.flip_rounded,
                  color: env.color,
                  filled: false,
                  onTap: _toggle,
                ),
                LabButton(
                  label: _copied ? env.tr('pcCopied') : env.tr('pcCopy'),
                  icon: _copied ? Icons.check_rounded : Icons.copy_rounded,
                  color: env.color,
                  onTap: () async {
                    final String text = '${labTpl(env.tr('pcTitle'), a: p.name)}\n\n${_c.text.trim()}'.trim();
                    await Clipboard.setData(ClipboardData(text: text));
                    if (!mounted) return;
                    setState(() => _copied = true);
                  },
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  36  PAIRES DE LIEUX
// ---------------------------------------------------------------------------
class _LabMemory extends StatefulWidget {
  final LabEnv env;
  const _LabMemory({required this.env});

  @override
  State<_LabMemory> createState() => _LabMemoryState();
}

class _LabMemoryState extends State<_LabMemory> {
  List<LabPlace> _pairs = <LabPlace>[];
  List<int> _deck = <int>[];
  final Set<int> _open = <int>{};
  final Set<int> _done = <int>{};
  int _moves = 0;
  bool _lock = false;

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    final List<LabPlace> pool = List<LabPlace>.from(widget.env.places)..shuffle();
    _pairs = pool.take(6).toList();
    _deck = <int>[
      for (int i = 0; i < _pairs.length; i++) ...<int>[i, i],
    ]..shuffle();
    _open.clear();
    _done.clear();
    _moves = 0;
    _lock = false;
  }

  void _tap(int idx) {
    if (_lock || _open.contains(idx) || _done.contains(idx)) return;
    HapticFeedback.selectionClick();
    setState(() => _open.add(idx));
    if (_open.length < 2) return;
    final List<int> two = _open.toList();
    setState(() => _moves++);
    if (_deck[two[0]] == _deck[two[1]]) {
      setState(() {
        _done.addAll(two);
        _open.clear();
      });
      if (_done.length == _deck.length) widget.env.store.setMemBest(_moves);
    } else {
      _lock = true;
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() {
          _open.clear();
          _lock = false;
        });
      });
    }
  }

  Widget _card(int idx) {
    final bool shown = _open.contains(idx) || _done.contains(idx);
    final bool matched = _done.contains(idx);
    return LuxPress(
      onTap: () => _tap(idx),
      child: AspectRatio(
        aspectRatio: 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white.withOpacity(shown ? 0.0 : 0.07),
            border: Border.all(
              color: matched ? const Color(0xFF4ADE80) : Colors.white.withOpacity(0.14),
              width: matched ? 2.4 : 1,
            ),
          ),
          child: shown
              ? labImage(_pairs[_deck[idx]].image, radius: 14)
              : Icon(Icons.landscape_rounded, color: widget.env.color.withOpacity(0.8), size: 28),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final int best = env.store.memBest;
    final bool won = _deck.isNotEmpty && _done.length == _deck.length;
    final int rows = (_deck.length / 3).ceil();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            LuxText('$_moves', style: luxDisplay(34, rtl: env.rtl, letterSpacing: -0.8)),
            const SizedBox(width: 8),
            Expanded(
              child: LuxText(
                env.tr('memMoves'),
                style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ),
            if (best > 0)
              LuxText(
                '${env.tr('memBest')} : $best',
                style: const TextStyle(color: ModernTheme.gold, fontSize: 12.5, fontWeight: FontWeight.w800),
              ),
          ],
        ),
        const SizedBox(height: 12),
        for (int r = 0; r < rows; r++)
          Row(
            children: [
              for (int c = 0; c < 3; c++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: r * 3 + c < _deck.length ? _card(r * 3 + c) : const SizedBox.shrink(),
                  ),
                ),
            ],
          ),
        const SizedBox(height: 12),
        if (won)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: LuxText(
              env.tr('memWin'),
              style: const TextStyle(color: ModernTheme.gold, fontSize: 14.5, fontWeight: FontWeight.w800),
            ),
          ),
        Center(
          child: LabButton(
            label: env.tr('memNew'),
            icon: Icons.refresh_rounded,
            color: env.color,
            filled: won,
            onTap: () => setState(_newGame),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  37  PAUSE CONTEMPLATION
// ---------------------------------------------------------------------------
class _LabCalm extends StatefulWidget {
  final LabEnv env;
  const _LabCalm({required this.env});

  @override
  State<_LabCalm> createState() => _LabCalmState();
}

class _LabCalmState extends State<_LabCalm> with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(vsync: this, duration: const Duration(seconds: 4));
  Timer? _timer;
  int _mins = 3;
  int _left = 0;
  bool _run = false;
  bool _finished = false;
  bool _inhale = true;
  LabPlace? _bg;

  @override
  void initState() {
    super.initState();
    _ac.addStatusListener((AnimationStatus st) {
      if (!_run || !mounted) return;
      if (st == AnimationStatus.completed) {
        setState(() => _inhale = false);
        _ac.reverse();
      } else if (st == AnimationStatus.dismissed) {
        setState(() => _inhale = true);
        _ac.forward();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ac.dispose();
    super.dispose();
  }

  void _start() {
    final List<LabPlace> pool = widget.env.places;
    setState(() {
      _bg = pool.isEmpty ? null : pool[math.Random().nextInt(pool.length)];
      _left = _mins * 60;
      _run = true;
      _finished = false;
      _inhale = true;
    });
    _ac.forward(from: 0);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (!mounted) return;
      setState(() => _left--);
      if (_left <= 0) _finish();
    });
  }

  void _halt() {
    _timer?.cancel();
    _run = false;
    _ac.stop();
    _ac.value = 0;
  }

  void _finish() {
    _halt();
    widget.env.store.addCalm(_mins);
    setState(() => _finished = true);
  }

  String _clock(int sec) {
    final int s = sec < 0 ? 0 : sec;
    return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final LabPlace? bg = _bg;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_run) ...[
          if (bg != null) labImage(bg.image, width: double.infinity, height: 150, radius: 22),
          const SizedBox(height: 18),
          Center(
            child: SizedBox(
              height: 230,
              child: AnimatedBuilder(
                animation: _ac,
                builder: (context, _) {
                  final double size = 120 + 90 * Curves.easeInOut.transform(_ac.value);
                  return Center(
                    child: Container(
                      width: size,
                      height: size,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: env.color.withOpacity(0.18),
                        border: Border.all(color: env.color, width: 2.4),
                        boxShadow: [BoxShadow(color: env.color.withOpacity(0.4), blurRadius: 30)],
                      ),
                      child: LuxText(
                        _inhale ? env.tr('calmIn') : env.tr('calmOut'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Center(child: LuxText(_clock(_left), style: luxDisplay(40, rtl: env.rtl, letterSpacing: -1))),
          const SizedBox(height: 16),
          Center(
            child: LabButton(
              label: env.tr('calmStop'),
              icon: Icons.stop_rounded,
              color: ModernTheme.secondaryAccent,
              filled: false,
              onTap: () => setState(_halt),
            ),
          ),
        ] else ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final int m in <int>[1, 3, 5])
                LabChip(
                  label: '$m ${env.tr('calmMin')}',
                  icon: Icons.timer_rounded,
                  selected: _mins == m,
                  color: env.color,
                  onTap: () => setState(() => _mins = m),
                ),
            ],
          ),
          const SizedBox(height: 18),
          if (_finished) ...[
            LuxText(
              env.tr('calmDone'),
              style: const TextStyle(color: ModernTheme.gold, fontSize: 14.5, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
          ],
          LabButton(label: env.tr('calmStart'), icon: Icons.play_arrow_rounded, color: env.color, onTap: _start),
          const SizedBox(height: 22),
          LuxGlass(
            radius: 20,
            fillOpacity: 0.05,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(Icons.self_improvement_rounded, color: ModernTheme.gold, size: 26),
                const SizedBox(width: 12),
                LuxText('${env.store.calmMinutes}', style: luxDisplay(26, rtl: env.rtl, letterSpacing: -0.5)),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxText(
                    env.tr('calmTotal'),
                    style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  38  BILAN DU VOYAGE
// ---------------------------------------------------------------------------
class _LabWrapped extends StatelessWidget {
  final LabEnv env;
  const _LabWrapped({required this.env});

  Widget _stat(IconData icon, Color color, String value, String label) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: LuxGlass(
          radius: 22,
          fillOpacity: 0.06,
          padding: const EdgeInsets.all(14),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(height: 10),
                LuxText(value, style: luxDisplay(26, rtl: env.rtl, letterSpacing: -0.5)),
                const SizedBox(height: 3),
                LuxText(
                  label,
                  style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12, height: 1.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<LabPlace> seen = <LabPlace>[
          for (final LabPlace p in env.places) if (s.visited.contains(p.key)) p,
        ];
        double hours = 0;
        final Map<String, int> cats = <String, int>{};
        for (final LabPlace p in seen) {
          hours += LabData.of(p.key).hours;
          cats[p.cat] = (cats[p.cat] ?? 0) + 1;
        }
        String topCat = '—';
        int topN = 0;
        cats.forEach((String k, int v) {
          if (v > topN) {
            topN = v;
            topCat = env.catLabel(k);
          }
        });
        LabPlace? top;
        int topRate = 0;
        for (final LabPlace p in env.places) {
          final int r = s.ratings[p.key] ?? 0;
          if (r > topRate) {
            topRate = r;
            top = p;
          }
        }
        final LabPlace? best = top;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (seen.isEmpty) labNote(env.tr('wrEmpty')),
            Row(
              children: [
                _stat(Icons.verified_rounded, ModernTheme.gold, '${seen.length}/${env.places.length}', env.tr('wrVisited')),
                _stat(Icons.schedule_rounded, const Color(0xFF22D3EE), labHours(hours, env.lang), env.tr('wrHours')),
              ],
            ),
            Row(
              children: [
                _stat(Icons.landscape_rounded, const Color(0xFF4ADE80), topCat, env.tr('wrCat')),
                _stat(Icons.local_fire_department_rounded, const Color(0xFFFF6B3D), '${s.bestStreak}', env.tr('wrStreak')),
              ],
            ),
            Row(
              children: [
                _stat(Icons.edit_note_rounded, const Color(0xFFB69CFF), '${s.notes.length}', env.tr('wrNotes')),
                _stat(Icons.self_improvement_rounded, const Color(0xFF2DD4BF), '${s.calmMinutes}', env.tr('wrCalm')),
              ],
            ),
            Row(
              children: [
                _stat(Icons.camera_alt_rounded, const Color(0xFFFF5C8A), '${s.photoDays.length}', env.tr('wrPhoto')),
                const Expanded(child: SizedBox.shrink()),
              ],
            ),
            if (best != null) ...[
              const SizedBox(height: 16),
              labLabel(Icons.star_rounded, env.tr('wrTop'), ModernTheme.gold),
              LuxPress(
                onTap: () => env.open(context, best.key),
                child: LabHeroCard(env: env, place: best),
              ),
            ],
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  39  JOURNAL D'HUMEUR
// ---------------------------------------------------------------------------
class _LabMoodLog extends StatelessWidget {
  final LabEnv env;
  const _LabMoodLog({required this.env});

  static const List<List<String>> _moods = [
    ['joy', '😊'],
    ['calm', '😌'],
    ['wow', '🤩'],
    ['tired', '😴'],
    ['meh', '😐'],
  ];

  String _emoji(String id) {
    for (final List<String> m in _moods) {
      if (m[0] == id) return m[1];
    }
    return '·';
  }

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final DateTime now = DateTime.now();
        final String today = LabStore.dayKey(now);
        final String? current = s.moodLog[today];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labLabel(Icons.mood_rounded, env.tr('mlQ'), env.color),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final List<String> m in _moods)
                  LabChip(
                    label: '${m[1]} ${env.tr('ml_${m[0]}')}',
                    selected: current == m[0],
                    color: env.color,
                    onTap: () => s.setMoodToday(m[0]),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            labLabel(Icons.calendar_view_week_rounded, env.tr('mlLast'), ModernTheme.gold),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (int i = 13; i >= 0; i--)
                  Builder(
                    builder: (context) {
                      final DateTime d = DateTime(now.year, now.month, now.day - i);
                      final String id = s.moodLog[LabStore.dayKey(d)] ?? '';
                      return Container(
                        width: 42,
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: id.isEmpty ? Colors.white.withOpacity(0.04) : env.color.withOpacity(0.16),
                          border: Border.all(
                            color: i == 0 ? env.color : Colors.white.withOpacity(0.12),
                            width: i == 0 ? 1.8 : 1,
                          ),
                        ),
                        child: Text(id.isEmpty ? '·' : _emoji(id), style: const TextStyle(fontSize: 20, color: ModernTheme.textMuted)),
                      );
                    },
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
//  40  NOTES & PODIUM
// ---------------------------------------------------------------------------
class _LabRating extends StatelessWidget {
  final LabEnv env;
  const _LabRating({required this.env});

  @override
  Widget build(BuildContext context) {
    final LabStore s = env.store;
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) {
        final List<LabPlace> seen = <LabPlace>[
          for (final LabPlace p in env.places) if (s.visited.contains(p.key)) p,
        ];
        if (seen.isEmpty) return labNote(env.tr('rateEmpty'));
        seen.sort((LabPlace a, LabPlace b) => (s.ratings[b.key] ?? 0).compareTo(s.ratings[a.key] ?? 0));
        final List<LabPlace> podium = <LabPlace>[
          for (final LabPlace p in seen) if ((s.ratings[p.key] ?? 0) > 0) p,
        ].take(3).toList();
        const List<String> medals = ['🥇', '🥈', '🥉'];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (podium.isNotEmpty) ...[
              labLabel(Icons.emoji_events_rounded, env.tr('ratePodium'), ModernTheme.gold),
              for (int i = 0; i < podium.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: LabPlaceRow(
                    env: env,
                    place: podium[i],
                    subtitle: '${s.ratings[podium[i].key]}/5',
                    trailing: Text(medals[i], style: const TextStyle(fontSize: 26)),
                    onTap: () => env.open(context, podium[i].key),
                  ),
                ),
              const SizedBox(height: 14),
            ],
            labLabel(Icons.star_rounded, env.tr('rateAll'), env.color),
            for (final LabPlace p in seen)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: LuxGlass(
                  radius: 20,
                  fillOpacity: 0.05,
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      labImage(p.image, width: 52, height: 52, radius: 14),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LuxText(
                              p.name,
                              style: const TextStyle(color: ModernTheme.textLight, fontSize: 14, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                for (int n = 1; n <= 5; n++)
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      s.setRating(p.key, (s.ratings[p.key] ?? 0) == n ? 0 : n);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: Icon(
                                        n <= (s.ratings[p.key] ?? 0) ? Icons.star_rounded : Icons.star_border_rounded,
                                        color: ModernTheme.gold,
                                        size: 26,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ===========================================================================
//  ATELIER VOYAGE — 3 FONCTIONNALITÉS DE PLUS  (41 → 43)
//
//  41  Road-trip malin          le meilleur ordre de visite, en jours et en km
//  42  Heure dorée              lever, coucher du soleil et meilleure lumière
//  43  Constellation de France  tes favoris en étoiles, reliées par ton road-trip
// ===========================================================================

// ---------------------------------------------------------------------------
//  OUTILS GÉOGRAPHIQUES COMMUNS : coordonnées, distances, route, soleil
// ---------------------------------------------------------------------------
class LabGeo {
  LabGeo._();

  static const double roadFactor = 1.3; // vol d'oiseau -> route (estimation)
  static const double avgSpeed = 75.0; // km/h moyen
  static const Set<String> islands = {'calanques_de_piana'};

  // Coordonnées approximatives (latitude, longitude) : à ajuster librement.
  static const Map<String, List<double>> coords = {
    'gorges_de_nouailles': [47.0400, 6.2900],
    'lac_bleu': [42.9700, 0.0800],
    'lac_d_oo': [42.6830, 0.4940],
    'marais_poitevin': [46.3240, -0.5860],
    'cirque_de_navacelles': [43.8940, 3.5130],
    'dentelles_de_montmirail': [44.1700, 5.0300],
    'mont_blanc': [45.8326, 6.8652],
    'chateau_de_verseilles': [48.8049, 2.1204],
    'chateau_de_chambord': [47.6162, 1.5170],
    'sentier_des_ocres': [43.9020, 5.2930],
    'orgues_d_ille': [42.6700, 2.6210],
    'rougier_de_camares': [43.8170, 2.8670],
    'altschlossfelsen': [49.0530, 7.4770],
    'dune_du_pilat': [44.5894, -1.2130],
    'gorges_du_verdon': [43.7480, 6.3300],
    'ile_de_la_vierge': [48.2600, -4.5500],
    'gorges_du_fier': [45.9330, 6.0230],
    'cascades_des_tufs': [46.8860, 5.7740],
    'meandre_de_queuille': [46.0000, 2.7900],
    'lac_de_lorceyrette': [44.9300, 6.7000],
    'lac_d_allos': [44.2360, 6.7130],
    'plateau_des_1000_etangs': [47.8800, 6.5700],
    'buttes_chaumont': [48.8809, 2.3831],
    'palais_ideal': [45.2547, 5.0289],
    'parc_monceau': [48.8796, 2.3089],
    'foret_fontainebleau': [48.4047, 2.6980],
    'chemin_des_cimes': [48.3600, 7.3000],
    'mont_saint_michel': [48.6361, -1.5115],
    'foret_de_broceliande': [48.0180, -2.1700],
    'gouffre_de_padirac': [44.8580, 1.7450],
    'puy_de_dome': [45.7723, 2.9640],
    'pont_du_gard': [43.9475, 4.5350],
    'marais_d_aigues_mortes': [43.5660, 4.1920],
    'etretat': [49.7070, 0.2060],
    'calanque_de_sugiton': [43.2100, 5.4400],
    'calanques_de_cassis': [43.2150, 5.5390],
    'calanques_de_piana': [42.2560, 8.6370],
    // --- Châteaux ajoutés ---
    'chateau_du_haut_koenigsbourg': [48.2495, 7.3444],
    'chateau_de_chantilly': [49.1934, 2.4874],
    'chateau_de_pierrefonds': [49.3465, 2.9765],
    'chateau_de_marcilly': [45.7700, 3.9700],
    'chateau_de_menthon_saint_bernard': [45.8601, 6.2126],
    'chateau_de_duingt': [45.8217, 6.2168],
    'chateau_de_foix': [42.9656, 1.6050],
    'chateau_de_vincennes': [48.8431, 2.4335],
    // --- Paysages & sites naturels ajoutés ---
    'pic_du_canigou': [42.5190, 2.4560],
    'gorges_du_tarn': [44.3167, 3.2000],
    'camargue': [43.4522, 4.4283],
    'cote_de_granit_rose': [48.8333, -3.4667],
    'lac_de_capitello': [42.1167, 9.1333],
    'lac_d_annecy': [45.8492, 6.1550],
    'region_des_4_lacs': [46.6333, 5.8167],
    'massif_de_l_esterel': [43.4500, 6.8333],
    'montagne_sainte_victoire': [43.5333, 5.6167],
    'pont_d_arc': [44.3998, 4.3978],
    'sillans_la_cascade': [43.5853, 6.1119],
    'reserve_de_scandola': [42.3660, 8.5460],
    'aiguilles_de_bavella': [41.7833, 9.2167],
    'cascades_du_herisson': [46.6333, 5.8333],
    // --- Monuments ajoutés ---
    'eglise_saint_joseph_du_havre': [49.4905, 0.1065],
    'dragon_des_marees': [47.2678, -2.1708],
    // --- Nouveaux endroits ajoutés (métropole) ---
    'terrils_jumeaux_haillicourt': [50.4667, 2.5833],
    'puits_tournants_frechencourt': [49.9833, 2.3667],
    'hottee_du_diable_coincy': [49.2333, 3.3167],
    // --- Nouveaux endroits ajoutés (Outre-mer : coordonnées réelles,
    // utilisées pour les distances et la carte d'Outre-mer dédiée,
    // en dehors du cadre de la carte de France métropolitaine) ---
    'anse_castalia_anse_bertrand': [16.4833, -61.5000],
    'canyon_riviere_moustique_petit_bourg': [16.1942, -61.5967],
    'anse_a_la_fontaine_capesterre': [16.0447, -61.5664],
    'foret_des_volcans_montagne_pelee': [14.8086, -61.1652],
    'roche_verre_bouteille_dos_dane': [-21.0333, 55.3833],
    'foret_des_makes': [-21.1833, 55.3833],
    'trou_de_bone_mare': [-21.5167, 168.0167],
    'parc_grandes_fougeres_farino': [-21.7167, 165.8000],
  };

  /// Territoire d'Outre-mer de chaque lieu concerné (absent = métropole).
  static const Map<String, String> overseasTerritory = {
    'anse_castalia_anse_bertrand': 'guadeloupe',
    'canyon_riviere_moustique_petit_bourg': 'guadeloupe',
    'anse_a_la_fontaine_capesterre': 'guadeloupe',
    'foret_des_volcans_montagne_pelee': 'martinique',
    'roche_verre_bouteille_dos_dane': 'reunion',
    'foret_des_makes': 'reunion',
    'trou_de_bone_mare': 'nouvelle_caledonie',
    'parc_grandes_fougeres_farino': 'nouvelle_caledonie',
  };

  /// Décalage horaire (UTC) de chaque territoire : heures de soleil locales.
  static const Map<String, double> territoryUtcOffset = {
    'guadeloupe': -4,
    'martinique': -4,
    'reunion': 4,
    'nouvelle_caledonie': 11,
  };

  /// Libellé affichable (emoji inclus) de chaque territoire, par langue.
  static const Map<String, Map<String, String>> territoryLabel = {
    'guadeloupe': {'fr': '🏝️ Guadeloupe', 'en': '🏝️ Guadeloupe', 'ar': '🏝️ غوادلوب'},
    'martinique': {'fr': '🌺 Martinique', 'en': '🌺 Martinique', 'ar': '🌺 مارتينيك'},
    'reunion': {'fr': '🌋 La Réunion', 'en': '🌋 Réunion', 'ar': '🌋 لا ريونيون'},
    'nouvelle_caledonie': {'fr': '🪸 Nouvelle-Calédonie', 'en': '🪸 New Caledonia', 'ar': '🪸 كاليدونيا الجديدة'},
  };

  static const List<String> territoryOrder = [
    'guadeloupe',
    'martinique',
    'reunion',
    'nouvelle_caledonie',
  ];

  static final Map<String, double> _kmCache = <String, double>{};

  /// Distance à vol d'oiseau (haversine) entre deux lieux, en km.
  static double km(String a, String b) {
    final String id = a.compareTo(b) < 0 ? '$a|$b' : '$b|$a';
    final double? cached = _kmCache[id];
    if (cached != null) return cached;
    final List<double> p = coords[a]!;
    final List<double> q = coords[b]!;
    const double r = 6371.0;
    final double dLat = (q[0] - p[0]) * math.pi / 180;
    final double dLng = (q[1] - p[1]) * math.pi / 180;
    final double h = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(p[0] * math.pi / 180) *
            math.cos(q[0] * math.pi / 180) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final double d = 2 * r * math.asin(math.sqrt(h));
    _kmCache[id] = d;
    return d;
  }

  static double length(List<String> r, {bool loop = false}) {
    double s = 0;
    for (int i = 0; i < r.length - 1; i++) {
      s += km(r[i], r[i + 1]);
    }
    if (loop && r.length > 2) s += km(r.last, r.first);
    return s;
  }

  /// Plus proche voisin depuis chaque départ possible, puis amélioration 2-opt.
  static List<String> optimize(List<String> keys, {bool loop = false}) {
    if (keys.length <= 2) return List<String>.from(keys);
    List<String> best = List<String>.from(keys);
    double bestLen = double.infinity;

    for (final String start in keys) {
      final List<String> left = List<String>.from(keys)..remove(start);
      final List<String> route = <String>[start];
      while (left.isNotEmpty) {
        final String last = route.last;
        left.sort((a, b) => km(last, a).compareTo(km(last, b)));
        route.add(left.removeAt(0));
      }

      bool improved = true;
      int guard = 0;
      while (improved && guard < 60) {
        improved = false;
        guard++;
        for (int i = 1; i < route.length - 1; i++) {
          for (int j = i + 1; j < route.length; j++) {
            final List<String> cand = <String>[
              ...route.sublist(0, i),
              ...route.sublist(i, j + 1).reversed,
              ...route.sublist(j + 1),
            ];
            if (length(cand, loop: loop) + 1e-9 < length(route, loop: loop)) {
              route
                ..clear()
                ..addAll(cand);
              improved = true;
            }
          }
        }
      }

      final double len = length(route, loop: loop);
      if (len < bestLen) {
        bestLen = len;
        best = List<String>.from(route);
      }
    }
    return best;
  }

  static String dur(double h) {
    final int total = (h * 60).round();
    final int hh = total ~/ 60;
    final int mm = total % 60;
    if (hh == 0) return '$mm min';
    return '${hh}h${mm.toString().padLeft(2, '0')}';
  }

  static String hm(double h) {
    final int total = (h * 60).round() % 1440;
    final int hh = total ~/ 60;
    final int mm = total % 60;
    return '${hh.toString().padLeft(2, '0')}:${mm.toString().padLeft(2, '0')}';
  }

  static double _rad(double d) => d * math.pi / 180.0;
  static double _deg(double r) => r * 180.0 / math.pi;
  static double _mod(double a, double b) => ((a % b) + b) % b;

  /// Heure locale (0 à 24) à laquelle le soleil atteint l'angle zénithal donné.
  /// Zénith 90,833° = lever/coucher · 84° = soleil à +6° · 94° = -4° · 98° = -8°.
  static double? sun(DateTime date, double lat, double lng, double zenith, bool rising,
      [double? utcOffset]) {
    final int n = DateTime.utc(date.year, date.month, date.day)
        .difference(DateTime.utc(date.year, 1, 1))
        .inDays +
        1;
    final double lngHour = lng / 15.0;
    final double t = n + ((rising ? 6.0 : 18.0) - lngHour) / 24.0;
    final double m = 0.9856 * t - 3.289;
    final double l = _mod(
      m + 1.916 * math.sin(_rad(m)) + 0.020 * math.sin(_rad(2 * m)) + 282.634,
      360.0,
    );
    double ra = _mod(_deg(math.atan(0.91764 * math.tan(_rad(l)))), 360.0);
    final double lQuadrant = (l / 90.0).floor() * 90.0;
    final double raQuadrant = (ra / 90.0).floor() * 90.0;
    ra = (ra + (lQuadrant - raQuadrant)) / 15.0;
    final double sinDec = 0.39782 * math.sin(_rad(l));
    final double cosDec = math.cos(math.asin(sinDec));
    final double cosH = (math.cos(_rad(zenith)) - sinDec * math.sin(_rad(lat))) /
        (cosDec * math.cos(_rad(lat)));
    if (cosH > 1.0 || cosH < -1.0) return null;
    double h = rising ? 360.0 - _deg(math.acos(cosH)) : _deg(math.acos(cosH));
    h = h / 15.0;
    final double tt = h + ra - 0.06571 * t - 6.622;
    final double ut = _mod(tt - lngHour, 24.0);
    final double offset = utcOffset ??
        DateTime(date.year, date.month, date.day, 12).timeZoneOffset.inMinutes / 60.0;
    return _mod(ut + offset, 24.0);
  }
}

// ---------------------------------------------------------------------------
//  41  ROAD-TRIP MALIN
// ---------------------------------------------------------------------------
class _LabRoadTrip extends StatefulWidget {
  final LabEnv env;
  const _LabRoadTrip({required this.env});

  @override
  State<_LabRoadTrip> createState() => _LabRoadTripState();
}

class _LabRoadTripState extends State<_LabRoadTrip> {
  String _src = 'favs'; // favs · trip · all
  bool _loop = false;
  bool _applied = false;
  bool _copied = false;

  void _change(VoidCallback f) {
    setState(() {
      f();
      _applied = false;
      _copied = false;
    });
  }

  List<String> _source() {
    final LabEnv env = widget.env;
    final List<String> raw = _src == 'favs'
        ? env.favorites
        : (_src == 'trip'
        ? env.store.trip
        : <String>[for (final LabPlace p in env.places) p.key]);
    final List<String> out = <String>[];
    for (final String k in raw) {
      // Pas de road-trip en voiture vers l'Outre-mer.
      if (!out.contains(k) &&
          LabGeo.coords.containsKey(k) &&
          !LabGeo.overseasTerritory.containsKey(k) &&
          env.place(k) != null) {
        out.add(k);
      }
    }
    return out;
  }

  Future<void> _apply(List<String> route) async {
    final LabStore s = widget.env.store;
    final List<String> rest = <String>[
      for (final String k in s.trip) if (!route.contains(k)) k,
    ];
    s.trip = <String>[...route, ...rest];
    await s._saveTrip();
    if (!mounted) return;
    setState(() => _applied = true);
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    setState(() => _copied = true);
  }

  Widget _badge(int n, Color c) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: c.withOpacity(0.2),
        border: Border.all(color: c),
      ),
      child: Text(
        '$n',
        style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w900),
      ),
    );
  }

  Widget _stat(IconData icon, String value, String label, Color c) {
    return Expanded(
      child: LuxGlass(
        radius: 18,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, size: 18, color: c),
            const SizedBox(height: 6),
            LuxText(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: ModernTheme.textLight,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            LuxText(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: ModernTheme.textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final List<String> all = _source();
    final List<String> mainland = <String>[
      for (final String k in all) if (!LabGeo.islands.contains(k)) k,
    ];
    final List<String> islandKeys = <String>[
      for (final String k in all) if (LabGeo.islands.contains(k)) k,
    ];

    final List<Widget> head = <Widget>[
      labLabel(Icons.checklist_rounded, env.tr('rtSource'), env.color),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          LabChip(
            label: env.tr('rtFavs'),
            icon: Icons.favorite_rounded,
            selected: _src == 'favs',
            color: env.color,
            onTap: () => _change(() => _src = 'favs'),
          ),
          LabChip(
            label: env.tr('rtTrip'),
            icon: Icons.route_rounded,
            selected: _src == 'trip',
            color: env.color,
            onTap: () => _change(() => _src = 'trip'),
          ),
          LabChip(
            label: env.tr('rtAll'),
            icon: Icons.public_rounded,
            selected: _src == 'all',
            color: env.color,
            onTap: () => _change(() => _src = 'all'),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: LabChip(
          label: env.tr('rtLoop'),
          icon: Icons.sync_rounded,
          selected: _loop,
          color: env.color,
          onTap: () => _change(() => _loop = !_loop),
        ),
      ),
    ];

    if (mainland.length < 2) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [...head, labNote(env.tr('rtNeed'))],
      );
    }

    // ---- calcul du parcours ------------------------------------------------
    final List<String> route = LabGeo.optimize(mainland, loop: _loop);
    final double optKm = LabGeo.length(route, loop: _loop) * LabGeo.roadFactor;
    final double listKm = LabGeo.length(mainland, loop: _loop) * LabGeo.roadFactor;
    final double saved = listKm - optKm;
    final List<double> legs = <double>[
      for (int i = 1; i < route.length; i++)
        LabGeo.km(route[i - 1], route[i]) * LabGeo.roadFactor,
    ];
    final double backKm =
    _loop ? LabGeo.km(route.last, route.first) * LabGeo.roadFactor : 0.0;
    final double driveH = optKm / LabGeo.avgSpeed;
    final double visitH =
    route.fold<double>(0.0, (double t, String k) => t + LabData.of(k).hours);

    // Découpage en journées de 8 h maximum (route + visites).
    final List<List<int>> days = <List<int>>[<int>[]];
    final List<double> dayHours = <double>[0.0];
    for (int i = 0; i < route.length; i++) {
      final double add =
          (i == 0 ? 0.0 : legs[i - 1] / LabGeo.avgSpeed) + LabData.of(route[i]).hours;
      if (days.last.isNotEmpty && dayHours.last + add > 8.0) {
        days.add(<int>[]);
        dayHours.add(0.0);
      }
      days.last.add(i);
      dayHours[dayHours.length - 1] += add;
    }

    final StringBuffer sb = StringBuffer();
    sb.writeln(env.tr('tool_roadtrip'));
    for (int i = 0; i < route.length; i++) {
      sb.writeln('${i + 1}. ${env.place(route[i])!.name}');
      if (i < legs.length) {
        sb.writeln('   ↓ ${legs[i].round()} km · ${LabGeo.dur(legs[i] / LabGeo.avgSpeed)}');
      }
    }
    if (_loop) {
      sb.writeln('   ↓ ${backKm.round()} km · ${LabGeo.dur(backKm / LabGeo.avgSpeed)}');
    }
    sb.writeln('≈ ${optKm.round()} km · ${LabGeo.dur(driveH)}');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...head,
        const SizedBox(height: 18),
        Row(
          children: [
            _stat(Icons.straighten_rounded, '${optKm.round()} ${env.tr('kmUnit')}', env.tr('rtTotal'), env.color),
            const SizedBox(width: 10),
            _stat(Icons.directions_car_rounded, LabGeo.dur(driveH), env.tr('rtDrive'), const Color(0xFF22D3EE)),
            const SizedBox(width: 10),
            _stat(Icons.hiking_rounded, labHours(visitH, env.lang), env.tr('rtVisit'), const Color(0xFF4ADE80)),
          ],
        ),
        const SizedBox(height: 12),
        LuxText(
          labTpl(env.tr('rtDaysHint'), n: days.length),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, height: 1.45),
        ),
        if (saved > 1) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF4ADE80).withOpacity(0.14),
              border: Border.all(color: const Color(0xFF4ADE80).withOpacity(0.5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.eco_rounded, size: 18, color: Color(0xFF4ADE80)),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxText(
                    labTpl(env.tr('rtSaved'), n: saved.round()),
                    style: const TextStyle(
                      color: Color(0xFF4ADE80),
                      fontSize: 13,
                      height: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 22),
        for (int d = 0; d < days.length; d++) ...[
          labLabel(
            Icons.wb_sunny_rounded,
            '${env.tr('rtDay')} ${d + 1} · ${labHours(dayHours[d], env.lang)}',
            ModernTheme.gold,
          ),
          for (final int i in days[d])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LabPlaceRow(
                env: env,
                place: env.place(route[i])!,
                subtitle: i == 0
                    ? env.tr('rtStart')
                    : '${legs[i - 1].round()} km · ${LabGeo.dur(legs[i - 1] / LabGeo.avgSpeed)}',
                trailing: _badge(i + 1, env.color),
                onTap: () => env.open(context, route[i]),
              ),
            ),
          const SizedBox(height: 8),
        ],
        if (_loop)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: LuxGlass(
              radius: 20,
              fillOpacity: 0.05,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.sync_rounded, color: env.color, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LuxText(
                      env.tr('rtBack'),
                      style: const TextStyle(
                        color: ModernTheme.textLight,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  LuxText(
                    '${backKm.round()} km · ${LabGeo.dur(backKm / LabGeo.avgSpeed)}',
                    style: const TextStyle(
                      color: ModernTheme.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (islandKeys.isNotEmpty) ...[
          const SizedBox(height: 4),
          LuxText(
            '${env.tr('rtIsland')} ${islandKeys.map((k) => env.place(k)!.name).join(', ')}',
            style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, height: 1.45),
          ),
        ],
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            LabButton(
              label: _applied ? env.tr('rtApplied') : env.tr('rtApply'),
              icon: _applied ? Icons.check_rounded : Icons.add_road_rounded,
              color: const Color(0xFF22D3EE),
              onTap: _applied ? null : () => _apply(route),
            ),
            LabButton(
              label: _copied ? env.tr('rtCopied') : env.tr('rtCopy'),
              icon: _copied ? Icons.check_rounded : Icons.copy_rounded,
              color: env.color,
              filled: false,
              onTap: () => _copy(sb.toString()),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
//  42  HEURE DORÉE
// ---------------------------------------------------------------------------
class _LabSeg {
  final double from;
  final double to;
  final Color color;
  const _LabSeg(this.from, this.to, this.color);
}

class _LabGolden extends StatefulWidget {
  final LabEnv env;
  const _LabGolden({required this.env});

  @override
  State<_LabGolden> createState() => _LabGoldenState();
}

class _LabGoldenState extends State<_LabGolden> {
  static const Color _night = Color(0xFF0B1026);
  static const Color _blue = Color(0xFF4C6EF5);
  static const Color _gold = Color(0xFFFFB347);
  static const Color _sky = Color(0xFF8EC9FF);

  String? _key;
  int _day = 0;

  @override
  void initState() {
    super.initState();
    final LabEnv env = widget.env;
    if (env.favorites.isNotEmpty && env.place(env.favorites.first) != null) {
      _key = env.favorites.first;
    } else if (env.places.isNotEmpty) {
      _key = env.places.first.key;
    }
  }

  Future<void> _pick() async {
    final LabPlace? p = await labPickPlace(context, widget.env);
    if (p != null && mounted) setState(() => _key = p.key);
  }

  Widget _row(IconData icon, Color color, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: LuxGlass(
        radius: 20,
        fillOpacity: 0.05,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.2)),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: LuxText(
                label,
                style: const TextStyle(
                  color: ModernTheme.textLight,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 10),
            LuxText(
              value,
              style: TextStyle(color: color, fontSize: 14.5, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navButton(IconData icon, VoidCallback onTap) {
    return LuxPress(
      onTap: onTap,
      child: LuxGlass(
        radius: 20,
        width: 40,
        height: 40,
        alignment: Alignment.center,
        child: Icon(icon, color: ModernTheme.textLight),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final String? key = _key;
    final LabPlace? place = key == null ? null : env.place(key);
    if (key == null || place == null) return labNote(env.tr('stEmpty'));

    final List<double> c = LabGeo.coords[key] ?? const <double>[46.6, 2.4];
    final DateTime now = DateTime.now();
    final DateTime date = DateTime(now.year, now.month, now.day + _day);

    final double? utc = LabGeo.territoryUtcOffset[LabGeo.overseasTerritory[key]];
    double? ev(double z, bool rising) => LabGeo.sun(date, c[0], c[1], z, rising, utc);
    final double? sunrise = ev(90.833, true);
    final double? sunset = ev(90.833, false);
    final double? goldMS = ev(94.0, true);
    final double? goldME = ev(84.0, true);
    final double? goldES = ev(84.0, false);
    final double? goldEE = ev(94.0, false);
    final double? blueMS = ev(98.0, true);
    final double? blueEE = ev(98.0, false);
    final bool ok = sunrise != null &&
        sunset != null &&
        goldMS != null &&
        goldME != null &&
        goldES != null &&
        goldEE != null &&
        blueMS != null &&
        blueEE != null;

    Widget content;
    if (!ok) {
      content = labNote(env.tr('ghNoSun'));
    } else {
      final double sr = sunrise!;
      final double ss = sunset!;
      final double gms = goldMS!;
      final double gme = goldME!;
      final double ges = goldES!;
      final double gee = goldEE!;
      final double bms = blueMS!;
      final double bee = blueEE!;

      final List<_LabSeg> segs = <_LabSeg>[
        _LabSeg(0, bms, _night),
        _LabSeg(bms, gms, _blue),
        _LabSeg(gms, gme, _gold),
        _LabSeg(gme, ges, _sky),
        _LabSeg(ges, gee, _gold),
        _LabSeg(gee, bee, _blue),
        _LabSeg(bee, 24, _night),
      ];

      final double nowH = now.hour + now.minute / 60.0;
      String advice;
      Color adviceColor = _gold;
      if (_day == 0) {
        if ((nowH >= gms && nowH <= gme) || (nowH >= ges && nowH <= gee)) {
          advice = env.tr('ghNowIn');
          adviceColor = const Color(0xFF34D399);
        } else if (nowH < gms) {
          advice = labTpl(env.tr('ghNext'), a: LabGeo.hm(gms), b: LabGeo.dur(gms - nowH));
        } else if (nowH < ges) {
          advice = labTpl(env.tr('ghNext'), a: LabGeo.hm(ges), b: LabGeo.dur(ges - nowH));
        } else {
          advice = labTpl(env.tr('ghGone'), a: LabGeo.hm(gms));
          adviceColor = ModernTheme.textMuted;
        }
      } else {
        advice = env.tr('ghTip');
      }

      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 64,
            child: CustomPaint(
              size: Size.infinite,
              painter: _LabDayBarPainter(segs: segs, nowHour: _day == 0 ? nowH : null),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: adviceColor.withOpacity(0.14),
              border: Border.all(color: adviceColor.withOpacity(0.5)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.camera_alt_rounded, color: adviceColor, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: LuxText(
                    advice,
                    style: TextStyle(
                      color: adviceColor == ModernTheme.textMuted
                          ? ModernTheme.textLight
                          : adviceColor,
                      fontSize: 13.5,
                      height: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _row(Icons.wb_twilight_rounded, _gold, env.tr('ghSunrise'), LabGeo.hm(sr)),
          _row(Icons.wb_sunny_rounded, _gold, env.tr('ghGoldAm'), '${LabGeo.hm(gms)} – ${LabGeo.hm(gme)}'),
          _row(Icons.wb_sunny_rounded, _gold, env.tr('ghGoldPm'), '${LabGeo.hm(ges)} – ${LabGeo.hm(gee)}'),
          _row(Icons.nightlight_round, _gold, env.tr('ghSunset'), LabGeo.hm(ss)),
          _row(Icons.nights_stay_rounded, _blue, env.tr('ghBlueAm'), '${LabGeo.hm(bms)} – ${LabGeo.hm(gms)}'),
          _row(Icons.nights_stay_rounded, _blue, env.tr('ghBluePm'), '${LabGeo.hm(gee)} – ${LabGeo.hm(bee)}'),
          _row(Icons.timelapse_rounded, _sky, env.tr('ghLength'), LabGeo.dur(ss - sr)),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LuxText(
          env.tr('ghIntro'),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 14),
        LabPlaceRow(
          env: env,
          place: place,
          subtitle: env.tr('ghChange'),
          trailing: const Icon(Icons.swap_horiz_rounded, color: ModernTheme.textMuted, size: 20),
          onTap: _pick,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _navButton(
              env.rtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded,
                  () => setState(() => _day--),
            ),
            Expanded(
              child: Column(
                children: [
                  LuxText(
                    labFmtDate(date),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: ModernTheme.textLight,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  GestureDetector(
                    onTap: _day == 0 ? null : () => setState(() => _day = 0),
                    child: LuxText(
                      _day == 0 ? env.tr('ghToday') : env.tr('ghBack'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _day == 0 ? ModernTheme.textMuted : env.color,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _navButton(
              env.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                  () => setState(() => _day++),
            ),
          ],
        ),
        const SizedBox(height: 16),
        content,
      ],
    );
  }
}

class _LabDayBarPainter extends CustomPainter {
  final List<_LabSeg> segs;
  final double? nowHour;

  const _LabDayBarPainter({required this.segs, required this.nowHour});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    const double top = 8.0;
    const double bottom = 34.0;

    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Rect.fromLTRB(0, top, w, bottom), const Radius.circular(13)),
    );
    for (final _LabSeg s in segs) {
      if (s.to <= s.from) continue;
      canvas.drawRect(
        Rect.fromLTRB(s.from / 24.0 * w, top, s.to / 24.0 * w, bottom),
        Paint()..color = s.color,
      );
    }
    canvas.restore();

    for (final int h in const <int>[0, 6, 12, 18, 24]) {
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: '${h}h',
          style: const TextStyle(
            color: ModernTheme.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final double x = (h / 24.0 * w - tp.width / 2).clamp(0.0, w - tp.width).toDouble();
      tp.paint(canvas, Offset(x, 42));
      tp.dispose();
    }

    final double? nh = nowHour;
    if (nh != null) {
      final double x = nh / 24.0 * w;
      canvas.drawLine(
        Offset(x, 3),
        Offset(x, bottom + 4),
        Paint()
          ..color = Colors.white
          ..strokeWidth = 2,
      );
      canvas.drawCircle(Offset(x, 3), 3.5, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _LabDayBarPainter old) =>
      old.nowHour != nowHour || old.segs != segs;
}

// ---------------------------------------------------------------------------
//  43  CONSTELLATION DE FRANCE
// ---------------------------------------------------------------------------
const double _kLabMinLat = 41.0;
const double _kLabMaxLat = 51.5;
const double _kLabMinLng = -5.8;
const double _kLabMaxLng = 10.0;

// Contour très simplifié de la France (latitude, longitude).
const List<List<double>> _kLabFranceOutline = [
  [51.05, 2.45], [50.75, 3.15], [50.35, 4.20], [49.95, 4.85], [49.55, 5.85],
  [49.20, 6.40], [49.05, 8.15], [48.60, 7.80], [47.60, 7.55], [47.40, 7.00],
  [46.30, 6.10], [45.90, 6.85], [45.10, 7.10], [44.15, 7.60], [43.78, 7.52],
  [43.30, 6.60], [43.10, 5.90], [43.30, 5.30], [43.45, 4.50], [43.40, 3.40],
  [42.75, 3.05], [42.45, 2.50], [42.80, 1.40], [42.80, 0.20], [43.30, -1.40],
  [43.55, -1.50], [44.65, -1.25], [45.60, -1.10], [46.20, -1.30], [47.20, -2.20],
  [47.60, -3.10], [47.85, -4.30], [48.45, -4.80], [48.75, -3.50], [48.65, -2.00],
  [48.80, -1.50], [49.65, -1.65], [49.40, -0.20], [49.75, 0.20], [50.20, 1.60],
  [50.95, 1.85],
];

const List<List<double>> _kLabCorsicaOutline = [
  [43.00, 9.40], [42.60, 9.50], [41.95, 9.40], [41.40, 9.15],
  [41.45, 8.70], [42.00, 8.60], [42.55, 8.60], [42.95, 9.10],
];

Offset _labProj(double lat, double lng, Size s) {
  final double x = (lng - _kLabMinLng) / (_kLabMaxLng - _kLabMinLng) * s.width;
  final double y = (_kLabMaxLat - lat) / (_kLabMaxLat - _kLabMinLat) * s.height;
  return Offset(x, y);
}

class _LabStar {
  final String key;
  final double lat;
  final double lng;
  final bool visited;
  const _LabStar(this.key, this.lat, this.lng, this.visited);
}

class _LabStars extends StatefulWidget {
  final LabEnv env;
  const _LabStars({required this.env});

  @override
  State<_LabStars> createState() => _LabStarsState();
}

class _LabStarsState extends State<_LabStars> with TickerProviderStateMixin {
  late final AnimationController _draw;
  late final AnimationController _pulse;
  late final List<_LabStar> _stars;
  late final List<String> _route;
  String? _selected;

  @override
  void initState() {
    super.initState();
    final LabEnv env = widget.env;
    final Set<String> seen = env.store.visited.toSet();
    final List<String> keys = <String>[];
    for (final String k in env.favorites) {
      // La constellation est tracée sur la métropole seulement.
      if (!keys.contains(k) &&
          LabGeo.coords.containsKey(k) &&
          !LabGeo.overseasTerritory.containsKey(k) &&
          env.place(k) != null) {
        keys.add(k);
      }
    }
    _stars = <_LabStar>[
      for (final String k in keys)
        _LabStar(k, LabGeo.coords[k]![0], LabGeo.coords[k]![1], seen.contains(k)),
    ];
    final List<String> mainland = <String>[
      for (final String k in keys) if (!LabGeo.islands.contains(k)) k,
    ];
    _route = mainland.length >= 2 ? LabGeo.optimize(mainland) : mainland;
    _draw = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))
      ..forward();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _draw.dispose();
    _pulse.dispose();
    super.dispose();
  }

  void _onTap(Offset p, Size size) {
    String? best;
    double bestD = 30.0;
    for (final _LabStar s in _stars) {
      final double d = (_labProj(s.lat, s.lng, size) - p).distance;
      if (d < bestD) {
        bestD = d;
        best = s.key;
      }
    }
    if (best != null) HapticFeedback.selectionClick();
    setState(() => _selected = best);
  }

  Widget _pill(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: LuxText(
              text,
              style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    if (_stars.isEmpty) return labNote(env.tr('stEmpty'));

    final int lit = _stars.where((s) => s.visited).length;
    final String? sel = _selected;
    final LabPlace? selPlace = sel == null ? null : env.place(sel);
    final bool selVisited = sel != null && _stars.any((s) => s.key == sel && s.visited);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LuxText(
          env.tr('stIntro'),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _pill(Icons.star_rounded, labTpl(env.tr('stLit'), n: lit), ModernTheme.gold),
            _pill(
              Icons.star_border_rounded,
              labTpl(env.tr('stDim'), n: _stars.length - lit),
              ModernTheme.textMuted,
            ),
          ],
        ),
        const SizedBox(height: 16),
        AspectRatio(
          aspectRatio: 1.04,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.0, -0.2),
                  radius: 1.0,
                  colors: [env.color.withOpacity(0.18), const Color(0xFF070A18)],
                ),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
                borderRadius: BorderRadius.circular(30),
              ),
              child: LayoutBuilder(
                builder: (context, c) {
                  final Size size = Size(c.maxWidth, c.maxHeight);
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (d) => _onTap(d.localPosition, size),
                    child: AnimatedBuilder(
                      animation: Listenable.merge(<Listenable>[_draw, _pulse]),
                      builder: (context, _) => CustomPaint(
                        size: size,
                        painter: _LabStarsPainter(
                          progress: _draw.value,
                          pulse: _pulse.value,
                          stars: _stars,
                          route: _route,
                          color: env.color,
                          selected: _selected,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (selPlace == null)
          labNote(env.tr('stTap'))
        else
          LabPlaceRow(
            env: env,
            place: selPlace,
            subtitle: selVisited ? env.tr('stOn') : env.tr('stOff'),
            trailing: labArrow(env),
            onTap: () => env.open(context, selPlace.key),
          ),
        const SizedBox(height: 10),
        Center(
          child: LabButton(
            label: env.tr('stReplay'),
            icon: Icons.replay_rounded,
            color: env.color,
            onTap: () => _draw.forward(from: 0.0),
          ),
        ),
      ],
    );
  }
}

class _LabStarsPainter extends CustomPainter {
  final double progress;
  final double pulse;
  final List<_LabStar> stars;
  final List<String> route;
  final Color color;
  final String? selected;

  const _LabStarsPainter({
    required this.progress,
    required this.pulse,
    required this.stars,
    required this.route,
    required this.color,
    required this.selected,
  });

  Path _starPath(Offset c, double outer, double inner) {
    final Path p = Path();
    for (int i = 0; i < 10; i++) {
      final double r = i.isEven ? outer : inner;
      final double a = -math.pi / 2 + i * math.pi / 5;
      final Offset o = Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a));
      if (i == 0) {
        p.moveTo(o.dx, o.dy);
      } else {
        p.lineTo(o.dx, o.dy);
      }
    }
    p.close();
    return p;
  }

  void _outline(Canvas canvas, Size size, List<List<double>> pts) {
    final Path path = Path();
    for (int i = 0; i < pts.length; i++) {
      final Offset o = _labProj(pts[i][0], pts[i][1], size);
      if (i == 0) {
        path.moveTo(o.dx, o.dy);
      } else {
        path.lineTo(o.dx, o.dy);
      }
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withOpacity(0.04)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withOpacity(0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Fond étoilé (positions fixes : même graine à chaque dessin).
    final math.Random rng = math.Random(7);
    final Paint dot = Paint();
    for (int i = 0; i < 70; i++) {
      final double x = rng.nextDouble() * size.width;
      final double y = rng.nextDouble() * size.height;
      final double r = 0.5 + rng.nextDouble() * 1.1;
      dot.color = Colors.white.withOpacity(0.08 + rng.nextDouble() * 0.22);
      canvas.drawCircle(Offset(x, y), r, dot);
    }

    _outline(canvas, size, _kLabFranceOutline);
    _outline(canvas, size, _kLabCorsicaOutline);

    // Tracé du road-trip, dessiné progressivement.
    final Map<String, _LabStar> byKey = <String, _LabStar>{
      for (final _LabStar s in stars) s.key: s,
    };
    final int segs = route.length - 1;
    if (segs > 0) {
      final Paint glow = Paint()
        ..color = color.withOpacity(0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      final Paint line = Paint()
        ..color = color.withOpacity(0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round;
      for (int i = 0; i < segs; i++) {
        final _LabStar? a = byKey[route[i]];
        final _LabStar? b = byKey[route[i + 1]];
        if (a == null || b == null) continue;
        final double t = (progress * segs - i).clamp(0.0, 1.0).toDouble();
        if (t <= 0) continue;
        final Offset pa = _labProj(a.lat, a.lng, size);
        final Offset pb = _labProj(b.lat, b.lng, size);
        final Offset end = Offset.lerp(pa, pb, t)!;
        canvas.drawLine(pa, end, glow);
        canvas.drawLine(pa, end, line);
      }
    }

    // Étoiles : allumées si le lieu est visité.
    final double appear = (progress * 3.0).clamp(0.0, 1.0).toDouble();
    for (final _LabStar s in stars) {
      final Offset o = _labProj(s.lat, s.lng, size);
      if (s.visited) {
        canvas.drawCircle(
          o,
          12 + 5 * pulse,
          Paint()
            ..color = color.withOpacity(0.28 * appear)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
        );
        canvas.drawPath(
          _starPath(o, 8.5 * appear, 3.6 * appear),
          Paint()..color = Colors.white.withOpacity(appear),
        );
      } else {
        canvas.drawCircle(
          o,
          4.2 * appear,
          Paint()
            ..color = Colors.white.withOpacity(0.5 * appear)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4,
        );
        canvas.drawCircle(
          o,
          1.6 * appear,
          Paint()..color = Colors.white.withOpacity(0.5 * appear),
        );
      }
      if (s.key == selected) {
        canvas.drawCircle(
          o,
          17,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LabStarsPainter old) => true;
}

// ===========================================================================
//  ATELIER VOYAGE — FONCTIONNALITÉ 44
//  44  Carte de France  tous les lieux de l'appli placés sur la carte
// ===========================================================================

// Projection : plan équirectangulaire corrigé par cos(46,5°), pour que la
// France garde ses vraies proportions (pas d'étirement horizontal).
const double _kMapMaxZoom = 12.0;
const double _kMapPad = 14.0;

// ===========================================================================
//  NOUVEAUTÉS DE LA CARTE (10 outils)
//  1 Saisons vivantes · 2 Rayon d'escapade · 3 Boucle éclair · 4 Voisins
//  5 Règle magique · 6 Vol cinématique · 7 Relief 3D · 8 Humeur & effort
//  9 Défi « Place-le ! » · 10 Mon voyage + notes sur la carte
// ===========================================================================
const Map<String, List<String>> _kFx = <String, List<String>>{
  // Libellés courts des boutons
  'fxSeason': ['Saisons', 'Seasons', 'المواسم'],
  'fxRadius': ['Rayon', 'Radius', 'النطاق'],
  'fxLoop': ['Boucle', 'Loop', 'حلقة'],
  'fxNear': ['Voisins', 'Nearby', 'الجيران'],
  'fxRuler': ['Règle', 'Ruler', 'المسطرة'],
  'fxTour': ['Vol', 'Fly-over', 'تحليق'],
  'fxRelief': ['Relief 3D', '3D relief', 'مجسّم'],
  'fxMood': ['Humeur', 'Mood', 'المزاج'],
  'fxGame': ['Défi', 'Challenge', 'تحدٍّ'],
  'fxTrip': ['Mon voyage', 'My trip', 'رحلتي'],
  'fxToday': ['Aujourd’hui', 'Today', 'اليوم'],
  'fxStart': ['Départ', 'Start', 'الانطلاق'],
  'fxTripAdd': ['Ajouter sur la carte', 'Add on map', 'أضف من الخريطة'],
  'fxTripRemove': ['Retirer sur la carte', 'Remove on map', 'احذف من الخريطة'],
  'fxMapFav': ['Favoris seuls', 'Favorites only', 'المفضلة فقط'],
  'fxMapVisited': ['Tous / visités / à voir', 'All / visited / to see', 'الكل / تمت زيارتها / للزيارة'],
  'fxTripFit': ['Voir le parcours', 'Fit route', 'اعرض المسار'],
  'fxTripOptimize': ['Optimiser l’ordre', 'Optimize order', 'حسّن الترتيب'],
  'fxTripReverse': ['Inverser le trajet', 'Reverse route', 'اعكس المسار'],
  'fxTripClear': ['Vider le voyage', 'Clear trip', 'امسح الرحلة'],
  'fxTripNext': ['Prochain arrêt', 'Next stop', 'المحطة التالية'],
  'fxTripDays': ['Étapes par jour', 'Stops by day', 'محطات كل يوم'],
  'fxTripAddHint': ['Mode actif : touche un repère pour l’ajouter à Mon voyage.', 'Active\u00A0: tap a marker to add it to My trip.', 'نشط\u00A0: المس علامة لإضافتها إلى رحلتي.'],
  'fxTripRemoveHint': ['Mode actif : touche un repère pour le retirer du voyage.', 'Active\u00A0: tap a marker to remove it from the trip.', 'نشط\u00A0: المس علامة لإزالتها من الرحلة.'],
  'fxMapAll': ['Tous les lieux', 'All places', 'كل الأماكن'],
  'fxMapVisitedOnly': ['Lieux visités', 'Visited places', 'الأماكن التي تمت زيارتها'],
  'fxMapToSee': ['Lieux à découvrir', 'Places to discover', 'أماكن لاكتشافها'],
  'fxTripDuration': ['Durée estimée en voiture : {a}', 'Estimated driving time\u00A0: {a}', 'مدة القيادة التقديرية\u00A0: {a}'],
  'fxTripDayCount': ['Jour {a} · {n} étapes', 'Day {a} · {n} stops', 'اليوم {a} · {n} محطات'],
  'fxClearTitle': ['Vider Mon voyage ?', 'Clear My trip ?', 'مسح رحلتي ؟'],
  'fxClearAsk': ['Toutes les étapes enregistrées seront retirées. Cette action ne supprime ni les favoris ni les notes.', 'All saved stops will be removed. Favorites and notes will remain.', 'ستتم إزالة جميع المحطات المحفوظة. ستبقى المفضلة والملاحظات.'],
  'fxCancel': ['Annuler', 'Cancel', 'إلغاء'],
  'fxClear': ['Vider', 'Clear', 'مسح'],

  // 1 · Saisons
  'fxSeasonCount': ['{n} lieux au top en {a}', '{n} places at their best in {a}', '{n} أماكن في أفضل حالاتها في {a}'],
  'fxSeasonHint': [
    'Fais glisser le mois : les lieux hors saison s’éteignent et la carte prend les couleurs de la saison.',
    'Slide the month\u00A0: off-season places fade out and the map takes on the mood of the season.',
    'حرّك الشهر\u00A0: تخفت الأماكن خارج موسمها وتتلوّن الخريطة بألوان الموسم.',
  ],

  // 2 · Rayon
  'fxRadiusCount': ['{n} lieux à moins de {a} km', '{n} places within {a} km', '{n} أماكن ضمن {a} كم'],
  'fxRadiusHint': [
    'Touche la carte pour poser ton départ, puis ajuste le rayon.',
    'Tap the map to set your starting point, then adjust the radius.',
    'المس الخريطة لتحديد نقطة انطلاقك ثم اضبط النطاق.',
  ],
  'fxNearest': ['Le plus proche : {a} · {b} de route', 'Closest\u00A0: {a} · {b} by road', 'الأقرب\u00A0: {a} · {b} بالسيارة'],
  'fxNoneIn': ['Aucun lieu dans ce rayon : agrandis-le.', 'No place within this radius\u00A0: widen it.', 'لا مكان ضمن هذا النطاق\u00A0: وسّعه.'],

  // 3 · Boucle
  'fxLoopInfo': [
    'Boucle de {a} km · environ {b} de route',
    'Loop of {a} km · about {b} of driving',
    'حلقة بطول {a} كم · نحو {b} بالسيارة',
  ],
  'fxLoopNone': [
    'Il faut au moins 2 lieux dans le rayon pour tracer une boucle.',
    'You need at least 2 places in the radius to draw a loop.',
    'تحتاج إلى مكانين على الأقل ضمن النطاق لرسم حلقة.',
  ],
  'fxLoopIsland': ['Les îles sont exclues de la boucle.', 'Islands are left out of the loop.', 'الجزر مستثناة من الحلقة.'],
  'fxLoopHint': [
    'Touche la carte pour déplacer le départ : la meilleure boucle est recalculée.',
    'Tap the map to move the start\u00A0: the best loop is recomputed.',
    'المس الخريطة لنقل الانطلاق\u00A0: تُعاد حساب أفضل حلقة.',
  ],

  // 4 · Voisins
  'fxNbTitle': ['Autour de {a}', 'Around {a}', 'حول {a}'],
  'fxNbHint': [
    'Choisis un lieu : ses 3 plus proches voisins s’illuminent.',
    'Pick a place\u00A0: its 3 nearest neighbors light up.',
    'اختر مكانًا\u00A0: يضيء أقرب 3 جيران له.',
  ],

  // 5 · Règle
  'fxRulerHint0': ['Touche deux lieux pour mesurer la distance.', 'Tap two places to measure the distance.', 'المس مكانين لقياس المسافة.'],
  'fxRulerHint1': ['Touche un second lieu.', 'Tap a second place.', 'المس مكانًا ثانيًا.'],
  'fxCar': ['Voiture', 'Car', 'سيارة'],
  'fxTrain': ['Train', 'Train', 'قطار'],
  'fxBike': ['Vélo', 'Bike', 'دراجة'],
  'fxWalk': ['À pied', 'On foot', 'مشيًا'],
  'fxAsCrow': ['à vol d’oiseau', 'as the crow flies', 'على خط مستقيم'],
  'fxIsland': [
    'Une île est concernée : prévois un bateau ou un vol.',
    'An island is involved\u00A0: plan for a boat or a flight.',
    'تتضمن الرحلة جزيرة\u00A0: خطّط لقارب أو رحلة جوية.',
  ],

  // 6 · Vol
  'fxTourStep': ['Étape {a} / {b}', 'Stop {a} / {b}', 'المحطة {a} / {b}'],
  'fxTourHint': [
    'La caméra survole tous les lieux, de proche en proche.',
    'The camera flies over every place, one after the other.',
    'تحلّق الكاميرا فوق كل الأماكن، واحدًا تلو الآخر.',
  ],

  // 7 · Relief
  'fxReliefHint': ['Hauteur du pilier = durée de la visite.', 'Pillar height = visit duration.', 'ارتفاع العمود = مدة الزيارة.'],

  // 8 · Humeur
  'fxMoodHint': [
    'Choisis une ambiance et un effort : les lieux qui collent se mettent à pulser.',
    'Pick a mood and an effort level\u00A0: matching places start to pulse.',
    'اختر مزاجًا ومستوى جهد\u00A0: تبدأ الأماكن المناسبة بالنبض.',
  ],
  'fxMoodCount': ['{n} lieux correspondent', '{n} places match', '{n} أماكن مطابقة'],
  'fxEffortAll': ['Tout effort', 'Any effort', 'أي جهد'],

  // 9 · Défi
  'fxGameTap': ['Touche la carte pour placer le lieu.', 'Tap the map to place the spot.', 'المس الخريطة لوضع المكان.'],
  'fxGameWhere': ['Où se trouve {a} ?', 'Where is {a} ?', 'أين يقع {a} ؟'],
  'fxGameRound': ['Manche {a} / {b}', 'Round {a} / {b}', 'الجولة {a} / {b}'],
  'fxGameKm': ['À {a} km de la bonne réponse', '{a} km from the right answer', 'على بُعد {a} كم من الإجابة الصحيحة'],
  'fxGamePts': ['+{a} pts', '+{a} pts', '+{a} نقطة'],
  'fxGameNext': ['Manche suivante', 'Next round', 'الجولة التالية'],
  'fxGameFinish': ['Voir mon score', 'See my score', 'عرض نتيجتي'],
  'fxGameEnd': ['Score final : {a} / {b}', 'Final score\u00A0: {a} / {b}', 'النتيجة النهائية\u00A0: {a} / {b}'],
  'fxGameAgain': ['Rejouer', 'Play again', 'العب مجددًا'],
  'fxRank0': ['Cartographe légendaire', 'Legendary cartographer', 'رسّام خرائط أسطوري'],
  'fxRank1': ['Grand explorateur', 'Great explorer', 'مستكشف كبير'],
  'fxRank2': ['Randonneur averti', 'Seasoned hiker', 'متجوّل متمرّس'],
  'fxRank3': ['Touriste égaré', 'Lost tourist', 'سائح تائه'],

  // 10 · Mon voyage + notes
  'fxTripInfo': ['{n} étapes · {a} km à vol d’oiseau', '{n} stops · {a} km as the crow flies', '{n} محطات · {a} كم على خط مستقيم'],
  'fxTripEmpty': [
    'Aucune étape pour l’instant : ajoute des lieux à ton voyage depuis leur menu (appui long).',
    'No stops yet\u00A0: add places to your trip from their menu (long press).',
    'لا محطات بعد\u00A0: أضف أماكن إلى رحلتك من قائمتها (ضغط مطوّل).',
  ],
  'fxNotesCount': ['{n} notes sur la carte', '{n} notes on the map', '{n} ملاحظات على الخريطة'],
};

const List<List<String>> _kMonths = <List<String>>[
  ['Janvier', 'January', 'يناير'],
  ['Février', 'February', 'فبراير'],
  ['Mars', 'March', 'مارس'],
  ['Avril', 'April', 'أبريل'],
  ['Mai', 'May', 'مايو'],
  ['Juin', 'June', 'يونيو'],
  ['Juillet', 'July', 'يوليو'],
  ['Août', 'August', 'أغسطس'],
  ['Septembre', 'September', 'سبتمبر'],
  ['Octobre', 'October', 'أكتوبر'],
  ['Novembre', 'November', 'نوفمبر'],
  ['Décembre', 'December', 'ديسمبر'],
];

const List<List<String>> _kDirs = <List<String>>[
  ['nord', 'north', 'شمال'],
  ['nord-est', 'north-east', 'شمال شرق'],
  ['est', 'east', 'شرق'],
  ['sud-est', 'south-east', 'جنوب شرق'],
  ['sud', 'south', 'جنوب'],
  ['sud-ouest', 'south-west', 'جنوب غرب'],
  ['ouest', 'west', 'غرب'],
  ['nord-ouest', 'north-west', 'شمال غرب'],
];

// Printemps · été · automne · hiver
const List<Color> _kSeasonColors = <Color>[
  Color(0xFF4ADE80),
  Color(0xFFFFC857),
  Color(0xFFFF8A4C),
  Color(0xFF8AB4FF),
];
const List<IconData> _kSeasonIcons = <IconData>[
  Icons.local_florist_rounded,
  Icons.wb_sunny_rounded,
  Icons.eco_rounded,
  Icons.ac_unit_rounded,
];

int _mapLangIdx(LabEnv env) => env.lang == 'en' ? 1 : (env.lang == 'ar' ? 2 : 0);

String _fx(LabEnv env, String key, {Object? n, Object? a, Object? b}) {
  final List<String>? v = _kFx[key];
  if (v == null) return key;
  return labTpl(v[_mapLangIdx(env)], n: n, a: a, b: b);
}

/// Mois (1-12) → saison (0 printemps · 1 été · 2 automne · 3 hiver).
int _mapSeasonOfMonth(int m) {
  if (m >= 3 && m <= 5) return 0;
  if (m >= 6 && m <= 8) return 1;
  if (m >= 9 && m <= 11) return 2;
  return 3;
}

/// Distance à vol d'oiseau (haversine) entre deux points, en km.
double _mapKm(double la1, double lo1, double la2, double lo2) {
  const double r = 6371.0;
  final double dLat = (la2 - la1) * math.pi / 180;
  final double dLng = (lo2 - lo1) * math.pi / 180;
  final double h = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(la1 * math.pi / 180) *
          math.cos(la2 * math.pi / 180) *
          math.sin(dLng / 2) *
          math.sin(dLng / 2);
  return 2 * r * math.asin(math.sqrt(h));
}

/// Cap (0° = nord, 90° = est) du point 1 vers le point 2.
double _mapBearing(double la1, double lo1, double la2, double lo2) {
  final double p1 = la1 * math.pi / 180;
  final double p2 = la2 * math.pi / 180;
  final double dl = (lo2 - lo1) * math.pi / 180;
  final double y = math.sin(dl) * math.cos(p2);
  final double x = math.cos(p1) * math.sin(p2) - math.sin(p1) * math.cos(p2) * math.cos(dl);
  return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
}

/// 75 → « 1 h 15 », 40 min → « 40 min ».
String _mapFmtDur(double hours) {
  final int m = (hours * 60).round();
  if (m < 60) return '$m min';
  final int h = m ~/ 60;
  final int r = m % 60;
  return r == 0 ? '$h h' : '$h h ${r.toString().padLeft(2, '0')}';
}

/// Meilleure boucle fermée : plus proche voisin, puis amélioration 2-opt.
List<String> _mapLoop(List<String> keys) {
  if (keys.length <= 3) return List<String>.from(keys);
  final List<String> left = List<String>.from(keys);
  final List<String> r = <String>[left.removeAt(0)];
  while (left.isNotEmpty) {
    final String last = r.last;
    int bi = 0;
    double bd = double.infinity;
    for (int i = 0; i < left.length; i++) {
      final double d = LabGeo.km(last, left[i]);
      if (d < bd) {
        bd = d;
        bi = i;
      }
    }
    r.add(left.removeAt(bi));
  }
  bool improved = true;
  int guard = 0;
  while (improved && guard < 40) {
    improved = false;
    guard++;
    for (int i = 0; i < r.length - 1; i++) {
      for (int j = i + 2; j < r.length; j++) {
        final String a = r[i];
        final String b = r[i + 1];
        final String c = r[j];
        final String d = r[(j + 1) % r.length];
        if (a == d) continue;
        final double delta =
            LabGeo.km(a, c) + LabGeo.km(b, d) - LabGeo.km(a, b) - LabGeo.km(c, d);
        if (delta < -1e-6) {
          final List<String> mid = r.sublist(i + 1, j + 1).reversed.toList();
          r.replaceRange(i + 1, j + 1, mid);
          improved = true;
        }
      }
    }
  }
  return r;
}

/// Un trait entre deux points de la carte (avec une étiquette au milieu).
class _MapLine {
  final double la1;
  final double lo1;
  final double la2;
  final double lo2;
  final Color color;
  final String? label;
  final bool dashed;
  const _MapLine(this.la1, this.lo1, this.la2, this.lo2, this.color, {this.label, this.dashed = false});
}

/// Une épingle libre (départ, réponse du défi…).
class _MapPin {
  final double lat;
  final double lng;
  final Color color;
  final String label;
  const _MapPin(this.lat, this.lng, this.color, this.label);
}

/// Tout ce que les nouveaux outils ajoutent par-dessus la carte.
class _MapFx {
  final Map<String, double> alpha; // opacité par lieu (1 = normal)
  final Set<String> halo; // lieux qui pulsent
  final Map<String, int> numbers; // étapes du voyage
  final Set<String> notes; // lieux avec une note
  final List<_MapLine> lines;
  final List<_MapPin> pins;
  final List<List<double>> route; // boucle : [lat, lng] à la suite
  final List<double>? origin; // [lat, lng] du départ
  final double ringKm;
  final Color? ambient; // teinte de la saison
  final int season; // -1 = aucune
  final bool hideDots; // défi : on cache les repères
  const _MapFx({
    this.alpha = const <String, double>{},
    this.halo = const <String>{},
    this.numbers = const <String, int>{},
    this.notes = const <String>{},
    this.lines = const <_MapLine>[],
    this.pins = const <_MapPin>[],
    this.route = const <List<double>>[],
    this.origin,
    this.ringKm = 0,
    this.ambient,
    this.season = -1,
    this.hideDots = false,
  });
}

/// Caméra : niveau de zoom + point du « monde » placé au centre de l'écran.
class _MapCam {
  final double z;
  final double x;
  final double y;
  const _MapCam(this.z, this.x, this.y);

  static _MapCam lerp(_MapCam a, _MapCam b, double t) => _MapCam(
    a.z + (b.z - a.z) * t,
    a.x + (b.x - a.x) * t,
    a.y + (b.y - a.y) * t,
  );
}

/// Zone dessinée par la carte : cadre, contours et réglages adaptés à sa taille.
/// Couleurs de la carte : fixes, elles ne suivent pas le thème choisi.
const Color _kSeaLight = Color(0xFF1E88C8);
const Color _kSeaDeep = Color(0xFF0B4F80);
const Color _kSeaFoam = Color(0xFF9FE3FF);
const Color _kLand = Color(0xFF2F5D50);
const Color _kNeighbourLand = Color(0xFF59645C);

class _MapRegion {
  final double minLat;
  final double maxLat;
  final double minLng;
  final double maxLng;
  final double lngScale; // cos(latitude moyenne)
  final List<List<double>> outlines; // côtes : latitude, longitude à plat
  final List<double> origin; // départ par défaut [lat, lng]
  final List<List<double>> neighbours; // pays voisins, simplement dessinés
  final double radiusMin;
  final double radiusMax;
  final double radiusStart;
  final double focusZoom; // zoom quand on vise un lieu
  final double gameFactor; // points perdus par km dans le défi

  const _MapRegion({
    required this.minLat,
    required this.maxLat,
    required this.minLng,
    required this.maxLng,
    required this.lngScale,
    required this.outlines,
    required this.origin,
    this.neighbours = const <List<double>>[],
    this.radiusMin = 5,
    this.radiusMax = 80,
    this.radiusStart = 25,
    this.focusZoom = 2.4,
    this.gameFactor = 25,
  });

  double get radiusStep => 5;
  double get worldW => (maxLng - minLng) * lngScale;
  double get worldH => maxLat - minLat;
  _MapCam get home => _MapCam(1.0, worldW / 2, worldH / 2);
}

const _MapRegion _kFranceRegion = _MapRegion(
  minLat: 41.2,
  maxLat: 51.3,
  minLng: -5.4,
  maxLng: 9.9,
  lngScale: 0.6884,
  outlines: <List<double>>[_kMapFrance, _kMapCorsica, ..._kMapIslands],
  neighbours: _kMapNeighbours,
  origin: <double>[48.8566, 2.3522], // Paris
  radiusMin: 25,
  radiusMax: 700,
  radiusStart: 150,
  focusZoom: 5.0,
  gameFactor: 3.2,
);

const Map<String, _MapRegion> _kOverseasRegions = <String, _MapRegion>{
  'guadeloupe': _MapRegion(
    minLat: 15.80,
    maxLat: 16.55,
    minLng: -61.85,
    maxLng: -60.96,
    lngScale: 0.960,
    outlines: _kMapGuadeloupe,
    origin: <double>[16.241, -61.533], // Pointe-à-Pitre
  ),
  'martinique': _MapRegion(
    minLat: 14.36,
    maxLat: 14.91,
    minLng: -61.27,
    maxLng: -60.77,
    lngScale: 0.968,
    outlines: _kMapMartinique,
    origin: <double>[14.616, -61.059], // Fort-de-France
  ),
  'reunion': _MapRegion(
    minLat: -21.43,
    maxLat: -20.83,
    minLng: 55.18,
    maxLng: 55.88,
    lngScale: 0.933,
    outlines: _kMapReunion,
    origin: <double>[-20.882, 55.450], // Saint-Denis
  ),
  'nouvelle_caledonie': _MapRegion(
    minLat: -22.80,
    maxLat: -19.50,
    minLng: 163.45,
    maxLng: 168.30,
    lngScale: 0.932,
    outlines: _kMapNouvelleCaledonie,
    origin: <double>[-22.276, 166.458], // Nouméa
    radiusMin: 25,
    radiusMax: 500,
    radiusStart: 100,
    focusZoom: 3.5,
    gameFactor: 6,
  ),
};

/// Passage latitude/longitude → pixels, selon la taille de la carte et la caméra.
/// `tilt` (en radians, 0 = à plat) incline la carte pour le relief 3D.
class _MapView {
  final Size size;
  final _MapCam cam;
  final double tilt;
  final _MapRegion region;
  const _MapView(this.size, this.cam, this.region, [this.tilt = 0.0]);

  static const double _maxTilt = 0.85;
  static const double _depth = 2.2;

  double get base => math.min(
    (size.width - 2 * _kMapPad) / region.worldW,
    (size.height - 2 * _kMapPad) / region.worldH,
  );

  double get scale => base * cam.z;

  Offset project(double lat, double lng) {
    final double wx = (lng - region.minLng) * region.lngScale;
    final double wy = region.maxLat - lat;
    final double fx = (wx - cam.x) * scale;
    final double fy = (wy - cam.y) * scale;
    if (tilt <= 0.0005) {
      return Offset(fx + size.width / 2, fy + size.height / 2);
    }
    final double t = tilt / _maxTilt;
    final double shrink = 1.0 - 0.1 * t;
    final double d = size.height * _depth;
    final double den = math.max(0.25, 1.0 - fy * math.sin(tilt) / d);
    final double k = 1.0 / den;
    return Offset(
      size.width / 2 + fx * k * shrink,
      size.height / 2 + fy * math.cos(tilt) * k * shrink - size.height * 0.02 * t,
    );
  }

  Offset toWorld(Offset p) {
    double sx = p.dx - size.width / 2;
    double sy = p.dy - size.height / 2;
    if (tilt > 0.0005) {
      final double t = tilt / _maxTilt;
      final double shrink = 1.0 - 0.1 * t;
      sy = (sy + size.height * 0.02 * t) / shrink;
      sx = sx / shrink;
      final double d = size.height * _depth;
      final double den = math.max(0.05, math.cos(tilt) + sy * math.sin(tilt) / d);
      final double fy = sy / den;
      final double k = 1.0 / math.max(0.25, 1.0 - fy * math.sin(tilt) / d);
      sx = sx / k;
      sy = fy;
    }
    return Offset(sx / scale + cam.x, sy / scale + cam.y);
  }

  /// Point touché → [latitude, longitude].
  List<double> toLatLng(Offset p) {
    final Offset w = toWorld(p);
    return <double>[region.maxLat - w.dy, w.dx / region.lngScale + region.minLng];
  }
}

/// Garde la carte dans le cadre (zoom 1 → zone entière, centrée).
_MapCam _mapClamp(_MapCam c, Size size, _MapRegion region) {
  final double z = c.z.clamp(1.0, _kMapMaxZoom).toDouble();
  final double s = _MapView(size, _MapCam(z, 0, 0), region).scale;
  final double hw = size.width / 2 / s;
  final double hh = size.height / 2 / s;
  final double x = hw * 2 >= region.worldW
      ? region.worldW / 2
      : c.x.clamp(hw, region.worldW - hw).toDouble();
  final double y = hh * 2 >= region.worldH
      ? region.worldH / 2
      : c.y.clamp(hh, region.worldH - hh).toDouble();
  return _MapCam(z, x, y);
}

/// Un repère sur la carte.
class _MapDot {
  final String key;
  final String name;
  final double lat;
  final double lng;
  final Color color;
  final bool visited;
  final bool fav;
  const _MapDot(this.key, this.name, this.lat, this.lng, this.color, this.visited, this.fav);
}

/// Page plein écran « Carte de France » (ouverte depuis la navbar).
class _LabMapPage extends StatelessWidget {
  final LabEnv env;
  final bool showTrip;
  final bool overseas; // true : carte d'Outre-mer
  const _LabMapPage({required this.env, this.showTrip = false, this.overseas = false});

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    // Couleur de l'outil « map » ou « overseas ».
    final Color color = overseas ? const Color(0xFF38BDF8) : const Color(0xFF2DD4BF);
    final String tool = overseas ? 'overseas' : 'map';
    return Directionality(
      textDirection: env.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: ModernTheme.background,
        body: Stack(
          children: [
            const Positioned.fill(child: ColoredBox(color: ModernTheme.background)),
            Positioned(
              top: -120,
              left: -80,
              right: -80,
              height: 360,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [color.withOpacity(0.20), Colors.transparent],
                    ),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(22, mq.padding.top + 10, 22, mq.padding.bottom + 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      LuxPress(
                        onTap: () => Navigator.of(context).pop(),
                        child: LuxGlass(
                          radius: 18,
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          child: Icon(env.rtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
                              color: ModernTheme.textMuted, size: 19),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: LuxText(env.tr('tool_$tool'), style: luxDisplay(22, rtl: env.rtl, letterSpacing: -0.4)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LuxText(env.tr('tool_${tool}_d'),
                      style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5)),
                  const SizedBox(height: 22),
                  // Se met à jour quand on marque un lieu « visité » ailleurs.
                  AnimatedBuilder(
                    animation: env.store,
                    builder: (context, _) => overseas
                        ? _LabOverseasMap(env: env)
                        : _LabMap(
                      env: env,
                      initialTrip: showTrip || env.store.trip.isNotEmpty,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LabMap extends StatefulWidget {
  final LabEnv env;
  final bool initialTrip;
  final _MapRegion region;
  final String? territory; // null : France métropolitaine
  const _LabMap({
    super.key,
    required this.env,
    this.initialTrip = false,
    this.region = _kFranceRegion,
    this.territory,
  });

  @override
  State<_LabMap> createState() => _LabMapState();
}

class _LabMapState extends State<_LabMap> with TickerProviderStateMixin {
  late final AnimationController _fly;
  late final AnimationController _pulse;
  late final AnimationController _trace;
  late final AnimationController _tiltCtl;
  Timer? _tourTimer;
  _MapRegion get _region => widget.region;
  late final ValueNotifier<_MapCam> _cam = ValueNotifier<_MapCam>(_region.home);
  final GlobalKey _mapKey = GlobalKey();
  late final List<LabPlace> _all;
  late _MapCam _from = _region.home;
  late _MapCam _to = _region.home;
  Size _size = const Size(340, 327);
  String _filter = 'all';
  bool _showAllMapTools = false;
  String? _selected;
  int _pointers = 0;

  // Nouveautés
  String _tool = 'none'; // season · radius · loop · ruler · tour · mood · game
  bool _relief = false;
  bool _neighbors = false;
  bool _trip = false;
  String _tripEditMode = ''; // '' · add · remove
  bool _mapFavOnly = false;
  int _mapVisitFilter = 0; // 0 tous · 1 visités · 2 à découvrir
  bool _tripDaysMode = false;
  int _tripDays = 2;
  int _month = DateTime.now().month;
  late List<double> _origin = _region.origin;
  late double _radiusKm = _region.radiusStart;
  List<String> _ruler = <String>[];
  List<String> _tourOrder = <String>[];
  int _tourIdx = -1;
  bool _tourPlay = true;
  String? _moodSel;
  int _effortSel = 0;
  final math.Random _rng = math.Random();
  List<String> _gTargets = <String>[];
  int _gRound = 0;
  int _gScore = 0;
  List<double>? _gGuess;
  double _gKm = 0;
  int _gPts = 0;
  bool _gDone = false;

  @override
  void initState() {
    super.initState();
    _trip = widget.initialTrip || widget.env.store.trip.isNotEmpty;
    _all = <LabPlace>[
      // Uniquement les lieux de la zone affichée (territoire null = métropole).
      for (final LabPlace p in widget.env.places)
        if (LabGeo.coords.containsKey(p.key) &&
            LabGeo.overseasTerritory[p.key] == widget.territory) p,
    ];
    _fly = AnimationController(vsync: this, duration: const Duration(milliseconds: 450))
      ..addListener(() {
        _cam.value = _MapCam.lerp(_from, _to, Curves.easeOutCubic.transform(_fly.value));
      });
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _trace = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();
    _tiltCtl = AnimationController(vsync: this, duration: const Duration(milliseconds: 650));
    if (_trip) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.env.store.trip.isNotEmpty) _fitTrip();
      });
    }
  }

  @override
  void didUpdateWidget(covariant _LabMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si un lieu est ajouté depuis une autre page pendant que la carte
    // reste ouverte, le parcours s'active sans devoir fermer/réouvrir la carte.
    if (!oldWidget.initialTrip && widget.initialTrip) {
      _trip = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.env.store.trip.isNotEmpty) _fitTrip();
      });
    }
  }

  @override
  void dispose() {
    _tourTimer?.cancel();
    _trace.dispose();
    _tiltCtl.dispose();
    _fly.dispose();
    _pulse.dispose();
    _cam.dispose();
    super.dispose();
  }

  List<String> get _cats {
    final List<String> out = <String>[];
    for (final LabPlace p in _all) {
      if (!out.contains(p.cat)) out.add(p.cat);
    }
    return out;
  }

  List<LabPlace> get _visible => <LabPlace>[
    for (final LabPlace p in _all)
      if ((_filter == 'all' || p.cat == _filter) &&
          (!_mapFavOnly || widget.env.favorites.contains(p.key)) &&
          (_mapVisitFilter == 0 ||
              (_mapVisitFilter == 1 && widget.env.store.visited.contains(p.key)) ||
              (_mapVisitFilter == 2 && !widget.env.store.visited.contains(p.key))))
        p,
  ];

  /// Ce lieu est-il sur la carte affichée ?
  bool _has(String key) => _all.any((p) => p.key == key);

  Offset _worldOf(String key) {
    final List<double> c = LabGeo.coords[key]!;
    return Offset((c[1] - _region.minLng) * _region.lngScale, _region.maxLat - c[0]);
  }

  void _flyTo(_MapCam target) {
    _from = _cam.value;
    _to = _mapClamp(target, _size, _region);
    _fly.forward(from: 0.0);
  }

  void _zoomBy(double factor) {
    final _MapCam c = _cam.value;
    final double z = (c.z * factor).clamp(1.0, _kMapMaxZoom).toDouble();
    if (z <= 1.0001) {
      _flyTo(_region.home);
      return;
    }
    Offset center = Offset(c.x, c.y);
    final String? sel = _selected;
    if (sel != null && factor > 1) center = _worldOf(sel);
    _flyTo(_MapCam(z, center.dx, center.dy));
  }

  void _setFilter(String f) {
    setState(() {
      _filter = f;
      final String? s = _selected;
      if (s != null && f != 'all') {
        final LabPlace? p = widget.env.place(s);
        if (p == null || p.cat != f) _selected = null;
      }
    });
  }

  /// Depuis la liste : sélectionne le lieu, remonte vers la carte et zoome dessus.
  void _focus(String key) {
    HapticFeedback.selectionClick();
    setState(() => _selected = key);
    final Offset w = _worldOf(key);
    _flyTo(_MapCam(math.max(_cam.value.z, _region.focusZoom), w.dx, w.dy));
    final BuildContext? ctx = _mapKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
        alignment: 0.02,
      );
    }
  }

  void _onTap(Offset p) {
    final _MapView v = _view();
    if (_tool == 'game') {
      _gameTap(v, p);
      return;
    }
    final List<String> near = <String>[];
    String? best;
    double bestD = 22.0;
    for (final LabPlace pl in _visible) {
      final List<double> c = LabGeo.coords[pl.key]!;
      final double d = (v.project(c[0], c[1]) - p).distance;
      if (d <= 22.0) near.add(pl.key);
      if (d < bestD) {
        bestD = d;
        best = pl.key;
      }
    }
    // Rayon / boucle : toucher une zone vide pose le point de départ.
    if ((_tool == 'radius' || _tool == 'loop') && best == null) {
      HapticFeedback.selectionClick();
      setState(() => _origin = v.toLatLng(p));
      return;
    }
    // Plusieurs repères collés l'un à l'autre (ex. Paris) : on zoome dessus
    // pour pouvoir les séparer, au lieu de choisir au hasard.
    if (near.length > 1 && _cam.value.z < _kMapMaxZoom - 0.05) {
      double maxGap = 0;
      for (int i = 0; i < near.length; i++) {
        for (int j = i + 1; j < near.length; j++) {
          final List<double> a = LabGeo.coords[near[i]]!;
          final List<double> b = LabGeo.coords[near[j]]!;
          final double gap = (v.project(a[0], a[1]) - v.project(b[0], b[1])).distance;
          if (gap > maxGap) maxGap = gap;
        }
      }
      if (maxGap < 16.0) {
        double cx = 0;
        double cy = 0;
        for (final String k in near) {
          final Offset w = _worldOf(k);
          cx += w.dx;
          cy += w.dy;
        }
        HapticFeedback.selectionClick();
        _flyTo(_MapCam(
          math.min(_kMapMaxZoom, _cam.value.z * 3.2),
          cx / near.length,
          cy / near.length,
        ));
        return;
      }
    }
    if (_tripEditMode.isNotEmpty && best != null) {
      HapticFeedback.mediumImpact();
      setState(() => _selected = best);
      if (_tripEditMode == 'add') {
        widget.env.store.addTrip(best);
      } else {
        widget.env.store.removeTrip(best);
      }
      return;
    }
    if (_tool == 'ruler' && best != null) {
      _rulerTap(best);
      return;
    }
    if (best != null) HapticFeedback.selectionClick();
    setState(() => _selected = best);
  }

  /// Carte zoomée : un doigt qui glisse la déplace (suivi direct des doigts,
  /// sans passer par l'arène de gestes pour ne pas être volé par le défilement).
  void _onPointerMove(PointerMoveEvent e) {
    if (_pointers != 1) return;
    final _MapCam c = _cam.value;
    if (c.z <= 1.001) return;
    _fly.stop();
    final double s = _MapView(_size, c, _region).scale;
    final double ky = math.max(0.5, math.cos(_tiltAngle));
    _cam.value = _mapClamp(
      _MapCam(c.z, c.x - e.delta.dx / s, c.y - e.delta.dy / (s * ky)),
      _size,
      _region,
    );
  }

  Widget _pill(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: LuxText(
              text,
              style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ctl(IconData icon, VoidCallback onTap) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ModernTheme.surfaceCard,
          border: Border.all(color: Colors.white.withOpacity(0.16)),
        ),
        child: Icon(icon, color: ModernTheme.textLight, size: 22),
      ),
    );
  }

  // =========================================================================
  //  NOUVEAUTÉS : état, calculs, interface
  // =========================================================================
  double get _tiltAngle => Curves.easeInOutCubic.transform(_tiltCtl.value) * 0.85;

  _MapView _view() => _MapView(_size, _cam.value, _region, _tiltAngle);

  void _setTool(String id) {
    HapticFeedback.selectionClick();
    final String prev = _tool;
    final String next = prev == id ? 'none' : id;
    _stopTour();
    setState(() {
      _tool = next;
      _ruler = <String>[];
      if (next == 'game') _gameStart();
      if (prev == 'game' && next != 'game') _gGuess = null;
    });
    if (next == 'tour') {
      _tourStart();
    } else if (prev == 'tour') {
      _flyTo(_region.home);
    }
  }

  void _toggleRelief() {
    HapticFeedback.selectionClick();
    setState(() => _relief = !_relief);
    if (_relief) {
      _tiltCtl.forward();
    } else {
      _tiltCtl.reverse();
    }
  }

  void _onToolChip(String id) {
    if (id == 'tripAdd') {
      setState(() { _tripEditMode = _tripEditMode == 'add' ? '' : 'add'; _trip = true; });
    } else if (id == 'tripRemove') {
      setState(() { _tripEditMode = _tripEditMode == 'remove' ? '' : 'remove'; _trip = true; });
    } else if (id == 'mapFav') {
      setState(() => _mapFavOnly = !_mapFavOnly);
    } else if (id == 'mapVisited') {
      setState(() => _mapVisitFilter = (_mapVisitFilter + 1) % 3);
    } else if (id == 'tripFit') {
      _fitTrip();
    } else if (id == 'tripOptimize') {
      _optimizeTrip();
    } else if (id == 'tripReverse') {
      _reverseTrip();
    } else if (id == 'tripClear') {
      _confirmClearTrip();
    } else if (id == 'tripNext') {
      _focusNextTripStop();
    } else if (id == 'tripDays') {
      setState(() { _tripDaysMode = !_tripDaysMode; _trip = true; });
    } else if (id == 'relief') {
      _toggleRelief();
    } else if (id == 'neighbors') {
      HapticFeedback.selectionClick();
      setState(() => _neighbors = !_neighbors);
    } else if (id == 'trip') {
      HapticFeedback.selectionClick();
      setState(() => _trip = !_trip);
    } else {
      _setTool(id);
    }
  }

  // ---- 10 nouveaux outils de voyage --------------------------------------
  void _fitTrip() {
    final List<String> keys = <String>[
      for (final String k in widget.env.store.trip)
        if (_has(k)) k,
    ];
    if (keys.isEmpty) return;
    double minX = double.infinity, maxX = -double.infinity;
    double minY = double.infinity, maxY = -double.infinity;
    for (final String k in keys) {
      final Offset w = _worldOf(k);
      minX = math.min(minX, w.dx); maxX = math.max(maxX, w.dx);
      minY = math.min(minY, w.dy); maxY = math.max(maxY, w.dy);
    }
    final double dx = math.max(_region.worldW / 10, maxX - minX);
    final double dy = math.max(_region.worldW / 10, maxY - minY);
    final double base = _MapView(_size, _cam.value, _region).base;
    final double z = math.min(_size.width / (dx * base), _size.height / (dy * base)) * 0.68;
    _flyTo(_MapCam(z.clamp(1.0, _kMapMaxZoom).toDouble(), (minX + maxX) / 2, (minY + maxY) / 2));
    setState(() => _trip = true);
  }

  Future<void> _optimizeTrip() async {
    final List<String> remaining = <String>[
      for (final String k in widget.env.store.trip)
        if (_has(k)) k,
    ];
    if (remaining.length < 3) return;
    final List<String> ordered = <String>[remaining.removeAt(0)];
    while (remaining.isNotEmpty) {
      final String last = ordered.last;
      remaining.sort((a, b) => LabGeo.km(last, a).compareTo(LabGeo.km(last, b)));
      ordered.add(remaining.removeAt(0));
    }
    // Les étapes situées sur une autre carte sont conservées à la suite.
    final List<String> others = <String>[
      for (final String k in widget.env.store.trip) if (!_has(k)) k,
    ];
    await widget.env.store.clearTrip();
    await widget.env.store.addManyTrip(<String>[...ordered, ...others]);
    setState(() { _trip = true; _tripEditMode = ''; });
    _fitTrip();
  }

  Future<void> _reverseTrip() async {
    final List<String> keys = widget.env.store.trip.reversed.toList();
    if (keys.length < 2) return;
    await widget.env.store.clearTrip();
    await widget.env.store.addManyTrip(keys);
    setState(() { _trip = true; _tripEditMode = ''; });
  }

  Future<void> _confirmClearTrip() async {
    if (widget.env.store.trip.isEmpty) return;
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        backgroundColor: ModernTheme.surface,
        title: Text(_fx(widget.env, 'fxClearTitle'), style: const TextStyle(color: ModernTheme.textLight)),
        content: Text(_fx(widget.env, 'fxClearAsk'), style: const TextStyle(color: ModernTheme.textMuted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(_fx(widget.env, 'fxCancel'))),
          TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(_fx(widget.env, 'fxClear'), style: const TextStyle(color: Color(0xFFFF9F1C)))),
        ],
      ),
    );
    if (ok == true) {
      await widget.env.store.clearTrip();
      setState(() { _trip = true; _tripEditMode = ''; });
    }
  }

  void _focusNextTripStop() {
    final List<String> keys = <String>[
      for (final String k in widget.env.store.trip)
        if (_has(k)) k,
    ];
    if (keys.isEmpty) return;
    String target = keys.first;
    if (_selected != null) {
      final List<String> candidates = keys.where((k) => k != _selected).toList();
      if (candidates.isNotEmpty) {
        candidates.sort((a, b) => LabGeo.km(_selected!, a).compareTo(LabGeo.km(_selected!, b)));
        target = candidates.first;
      }
    }
    setState(() { _selected = target; _trip = true; });
    final Offset w = _worldOf(target);
    _flyTo(_MapCam(math.max(_cam.value.z, _region.focusZoom), w.dx, w.dy));
  }

  // ---- Calculs ------------------------------------------------------------
  List<LabPlace> _inRadiusOf(List<LabPlace> vis) {
    return <LabPlace>[
      for (final LabPlace p in vis)
        if (_mapKm(_origin[0], _origin[1], LabGeo.coords[p.key]![0], LabGeo.coords[p.key]![1]) <= _radiusKm) p,
    ];
  }

  List<String> _loopOf(List<LabPlace> inR) {
    final List<String> keys = <String>[
      for (final LabPlace p in inR)
        if (!LabGeo.islands.contains(p.key)) p.key,
    ];
    if (keys.length < 2) return <String>[];
    return _mapLoop(keys);
  }

  List<String> _nearestOf(String key, List<LabPlace> vis, int n) {
    final List<String> keys = <String>[
      for (final LabPlace p in vis)
        if (p.key != key) p.key,
    ];
    keys.sort((a, b) => LabGeo.km(key, a).compareTo(LabGeo.km(key, b)));
    return keys.take(n).toList();
  }

  bool _matchesMood(String key) {
    final PlaceMeta m = LabData.of(key);
    if (_moodSel != null && !m.moods.contains(_moodSel)) return false;
    if (_effortSel != 0 && m.effort != _effortSel) return false;
    return true;
  }

  // ---- Règle magique ------------------------------------------------------
  void _rulerTap(String key) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_ruler.length >= 2) {
        _ruler = <String>[key];
      } else if (_ruler.contains(key)) {
        _ruler = <String>[];
      } else {
        _ruler = <String>[..._ruler, key];
      }
      _selected = key;
    });
  }

  // ---- Vol cinématique ----------------------------------------------------
  void _stopTour() {
    _tourTimer?.cancel();
    _tourTimer = null;
  }

  void _tourStart() {
    final List<String> keys = <String>[for (final LabPlace p in _visible) p.key];
    _tourOrder = _mapLoop(keys);
    _tourPlay = true;
    _tourGo(0);
    _tourSchedule();
  }

  void _tourGo(int i) {
    final int n = _tourOrder.length;
    if (n == 0) return;
    final int idx = ((i % n) + n) % n;
    final String k = _tourOrder[idx];
    final Offset w = _worldOf(k);
    setState(() {
      _tourIdx = idx;
      _selected = k;
    });
    _flyTo(_MapCam(_region.focusZoom, w.dx, w.dy));
  }

  void _tourSchedule() {
    _tourTimer?.cancel();
    _tourTimer = null;
    if (!_tourPlay) return;
    _tourTimer = Timer.periodic(const Duration(milliseconds: 3600), (_) {
      if (!mounted || _tool != 'tour' || !_tourPlay) return;
      _tourGo(_tourIdx + 1);
    });
  }

  void _tourStep(int d) {
    HapticFeedback.selectionClick();
    _tourGo(_tourIdx + d);
    _tourSchedule();
  }

  void _tourToggle() {
    HapticFeedback.selectionClick();
    setState(() => _tourPlay = !_tourPlay);
    _tourSchedule();
  }

  // ---- Défi « Place-le ! » ------------------------------------------------
  void _gameStart() {
    final List<String> pool = <String>[for (final LabPlace p in _all) p.key]..shuffle(_rng);
    _gTargets = pool.take(5).toList();
    _gRound = 0;
    _gScore = 0;
    _gGuess = null;
    _gDone = false;
    _gKm = 0;
    _gPts = 0;
    _selected = null;
    _flyTo(_region.home);
  }

  void _gameTap(_MapView v, Offset p) {
    if (_gDone || _gGuess != null || _gTargets.isEmpty) return;
    final List<double> ll = v.toLatLng(p);
    final List<double> t = LabGeo.coords[_gTargets[_gRound]]!;
    final double km = _mapKm(ll[0], ll[1], t[0], t[1]);
    final int pts = (1000 - km * _region.gameFactor).round().clamp(0, 1000).toInt();
    HapticFeedback.mediumImpact();
    setState(() {
      _gGuess = ll;
      _gKm = km;
      _gPts = pts;
      _gScore += pts;
    });
  }

  void _gameNext() {
    HapticFeedback.selectionClick();
    if (_gRound >= _gTargets.length - 1) {
      setState(() {
        _gDone = true;
        _gGuess = null;
      });
      return;
    }
    setState(() {
      _gRound++;
      _gGuess = null;
    });
  }

  // ---- Effets dessinés sur la carte --------------------------------------
  _MapFx _buildFx(LabEnv env, List<LabPlace> vis, String? sel) {
    final Map<String, double> alpha = <String, double>{};
    final Set<String> halo = <String>{};
    final Map<String, int> numbers = <String, int>{};
    final Set<String> notes = <String>{};
    final List<_MapLine> lines = <_MapLine>[];
    final List<_MapPin> pins = <_MapPin>[];
    List<List<double>> route = <List<double>>[];
    List<double>? origin;
    double ringKm = 0;
    Color? ambient;
    int season = -1;
    bool hide = false;

    if (_tool == 'season') {
      season = _mapSeasonOfMonth(_month);
      ambient = _kSeasonColors[season];
      for (final LabPlace p in vis) {
        alpha[p.key] = LabData.of(p.key).seasons.contains(season) ? 1.0 : 0.2;
      }
    } else if (_tool == 'radius' || _tool == 'loop') {
      origin = _origin;
      ringKm = _radiusKm;
      final List<LabPlace> inR = _inRadiusOf(vis);
      final Set<String> inside = <String>{for (final LabPlace p in inR) p.key};
      for (final LabPlace p in vis) {
        alpha[p.key] = inside.contains(p.key) ? 1.0 : 0.2;
      }
      pins.add(_MapPin(_origin[0], _origin[1], const Color(0xFF22D3EE), _fx(env, 'fxStart')));
      if (_tool == 'loop') {
        final List<String> r = _loopOf(inR);
        route = <List<double>>[for (final String k in r) LabGeo.coords[k]!];
      }
    } else if (_tool == 'ruler') {
      for (final LabPlace p in vis) {
        alpha[p.key] = _ruler.contains(p.key) ? 1.0 : 0.45;
      }
      if (_ruler.length == 2) {
        final List<double> a = LabGeo.coords[_ruler[0]]!;
        final List<double> b = LabGeo.coords[_ruler[1]]!;
        lines.add(_MapLine(
          a[0],
          a[1],
          b[0],
          b[1],
          const Color(0xFF4ADE80),
          label: '${LabGeo.km(_ruler[0], _ruler[1]).round()} ${env.tr('kmUnit')}',
        ));
      }
    } else if (_tool == 'mood') {
      final bool active = _moodSel != null || _effortSel != 0;
      for (final LabPlace p in vis) {
        final bool ok = _matchesMood(p.key);
        alpha[p.key] = (!active || ok) ? 1.0 : 0.2;
        if (active && ok) halo.add(p.key);
      }
    } else if (_tool == 'game') {
      hide = true;
      final List<double>? g = _gGuess;
      if (g != null && _gTargets.isNotEmpty && !_gDone) {
        final String t = _gTargets[_gRound];
        final List<double> c = LabGeo.coords[t]!;
        lines.add(_MapLine(
          g[0],
          g[1],
          c[0],
          c[1],
          const Color(0xFFFFC857),
          label: '${_gKm.round()} ${env.tr('kmUnit')}',
          dashed: true,
        ));
        pins.add(_MapPin(g[0], g[1], Colors.white, ''));
        final LabPlace? tp = env.place(t);
        pins.add(_MapPin(c[0], c[1], tp == null ? env.color : LuxCategory.color(tp.cat), tp?.name ?? ''));
      }
    }

    if (_neighbors && sel != null && _tool != 'game' && _has(sel)) {
      final List<double> a = LabGeo.coords[sel]!;
      for (final String k in _nearestOf(sel, vis, 3)) {
        final List<double> b = LabGeo.coords[k]!;
        lines.add(_MapLine(a[0], a[1], b[0], b[1], env.color, label: '${LabGeo.km(sel, k).round()} ${env.tr('kmUnit')}'));
      }
    }

    if (_trip && _tool != 'game') {
      final List<String> t = <String>[
        for (final String k in env.store.trip)
          if (_has(k)) k,
      ];
      for (int i = 0; i < t.length; i++) {
        numbers[t[i]] = i + 1;
        if (i > 0) {
          final List<double> a = LabGeo.coords[t[i - 1]]!;
          final List<double> b = LabGeo.coords[t[i]]!;
          lines.add(_MapLine(a[0], a[1], b[0], b[1], const Color(0xFFFF9F1C), dashed: true));
        }
      }
      for (final MapEntry<String, String> e in env.store.notes.entries) {
        if (_has(e.key) && e.value.trim().isNotEmpty) notes.add(e.key);
      }
    }

    return _MapFx(
      alpha: alpha,
      halo: halo,
      numbers: numbers,
      notes: notes,
      lines: lines,
      pins: pins,
      route: route,
      origin: origin,
      ringKm: ringKm,
      ambient: ambient,
      season: season,
      hideDots: hide,
    );
  }

  // ---- Interface : barre d'outils ----------------------------------------
  Widget _fxChip(IconData? icon, String label, bool selected, Color color, VoidCallback onTap) {
    return LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: selected ? color : Colors.white.withOpacity(0.1),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: selected ? color : ModernTheme.textMuted),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : ModernTheme.textMuted,
                fontSize: 12.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toolBar(LabEnv env) {
    final List<Map<String, Object>> items = <Map<String, Object>>[
      {'id': 'season', 'label': 'fxSeason', 'icon': Icons.wb_sunny_rounded, 'color': const Color(0xFFFFC857), 'on': _tool == 'season'},
      {'id': 'radius', 'label': 'fxRadius', 'icon': Icons.radar_rounded, 'color': const Color(0xFF22D3EE), 'on': _tool == 'radius'},
      {'id': 'loop', 'label': 'fxLoop', 'icon': Icons.loop_rounded, 'color': const Color(0xFFFF8A4C), 'on': _tool == 'loop'},
      {'id': 'neighbors', 'label': 'fxNear', 'icon': Icons.hub_rounded, 'color': const Color(0xFFB69CFF), 'on': _neighbors},
      {'id': 'ruler', 'label': 'fxRuler', 'icon': Icons.straighten_rounded, 'color': const Color(0xFF4ADE80), 'on': _tool == 'ruler'},
      {'id': 'tour', 'label': 'fxTour', 'icon': Icons.flight_rounded, 'color': const Color(0xFFFF5C8A), 'on': _tool == 'tour'},
      {'id': 'relief', 'label': 'fxRelief', 'icon': Icons.view_in_ar_rounded, 'color': const Color(0xFF2DD4BF), 'on': _relief},
      {'id': 'mood', 'label': 'fxMood', 'icon': Icons.mood_rounded, 'color': const Color(0xFFF472B6), 'on': _tool == 'mood'},
      {'id': 'game', 'label': 'fxGame', 'icon': Icons.emoji_events_rounded, 'color': const Color(0xFF8AB4FF), 'on': _tool == 'game'},
      {'id': 'trip', 'label': 'fxTrip', 'icon': Icons.route_rounded, 'color': const Color(0xFFFF9F1C), 'on': _trip},
      // 10 nouveaux outils complémentaires
      {'id': 'tripAdd', 'label': 'fxTripAdd', 'icon': Icons.add_location_alt_rounded, 'color': const Color(0xFF4ADE80), 'on': _tripEditMode == 'add'},
      {'id': 'tripRemove', 'label': 'fxTripRemove', 'icon': Icons.remove_circle_outline_rounded, 'color': const Color(0xFFFF7A7A), 'on': _tripEditMode == 'remove'},
      {'id': 'mapFav', 'label': 'fxMapFav', 'icon': Icons.favorite_rounded, 'color': const Color(0xFFF472B6), 'on': _mapFavOnly},
      {'id': 'mapVisited', 'label': _mapVisitFilter == 1 ? 'fxMapVisitedOnly' : (_mapVisitFilter == 2 ? 'fxMapToSee' : 'fxMapAll'), 'icon': Icons.filter_alt_rounded, 'color': const Color(0xFF8AB4FF), 'on': _mapVisitFilter != 0},
      {'id': 'tripFit', 'label': 'fxTripFit', 'icon': Icons.fit_screen_rounded, 'color': const Color(0xFF22D3EE), 'on': false},
      {'id': 'tripOptimize', 'label': 'fxTripOptimize', 'icon': Icons.auto_awesome_rounded, 'color': const Color(0xFFFFC857), 'on': false},
      {'id': 'tripReverse', 'label': 'fxTripReverse', 'icon': Icons.swap_vert_rounded, 'color': const Color(0xFFB69CFF), 'on': false},
      {'id': 'tripClear', 'label': 'fxTripClear', 'icon': Icons.delete_sweep_rounded, 'color': const Color(0xFFFF7A7A), 'on': false},
      {'id': 'tripNext', 'label': 'fxTripNext', 'icon': Icons.near_me_rounded, 'color': const Color(0xFF2DD4BF), 'on': false},
      {'id': 'tripDays', 'label': 'fxTripDays', 'icon': Icons.calendar_view_day_rounded, 'color': const Color(0xFFFF9F1C), 'on': _tripDaysMode},
    ];
    // Barre compacte par défaut : les outils secondaires restent accessibles
    // sans occuper plusieurs lignes au-dessus de la carte.
    final List<Map<String, Object>> visibleItems = _showAllMapTools
        ? items
        : items.take(5).toList();
    final bool rtl = env.rtl;
    final String moreLabel = rtl
        ? (_showAllMapTools ? 'أدوات أقل' : 'كل الأدوات')
        : (env.lang == 'en'
        ? (_showAllMapTools ? 'Fewer tools' : 'All tools')
        : (_showAllMapTools ? 'Moins d’outils' : 'Tous les outils'));
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.035),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.tune_rounded, size: 16, color: env.color),
            const SizedBox(width: 7),
            Text(
              rtl ? 'أدوات الخريطة' : (env.lang == 'en' ? 'Map tools' : 'Outils de la carte'),
              style: const TextStyle(color: ModernTheme.textLight, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            Text('${visibleItems.length}/${items.length}', style: const TextStyle(color: ModernTheme.textMuted, fontSize: 10.5)),
          ]),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              for (final Map<String, Object> it in visibleItems)
                _fxChip(
                  it['icon'] as IconData,
                  _fx(env, it['label'] as String),
                  it['on'] as bool,
                  it['color'] as Color,
                      () => _onToolChip(it['id'] as String),
                ),
              _fxChip(
                _showAllMapTools ? Icons.expand_less_rounded : Icons.more_horiz_rounded,
                moreLabel,
                _showAllMapTools,
                env.color,
                    () => setState(() => _showAllMapTools = !_showAllMapTools),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---- Interface : panneaux ----------------------------------------------
  Widget _fxBox(Color c, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: c.withOpacity(0.08),
        border: Border.all(color: c.withOpacity(0.30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }

  Widget _fxTitle(IconData icon, Color c, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: c),
        const SizedBox(width: 8),
        Expanded(
          child: LuxText(
            text,
            style: const TextStyle(
              color: ModernTheme.textLight,
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _fxHint(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: LuxText(
        text,
        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, height: 1.45),
      ),
    );
  }

  Widget _fxSlider(Color c, double value, double min, double max, int divisions, String label, ValueChanged<double> onChanged) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: c,
        inactiveTrackColor: Colors.white.withOpacity(0.12),
        thumbColor: c,
        overlayColor: c.withOpacity(0.16),
        valueIndicatorColor: c,
        trackHeight: 4,
      ),
      child: Slider(
        value: value,
        min: min,
        max: max,
        divisions: divisions,
        label: label,
        onChanged: onChanged,
      ),
    );
  }

  Widget _fxButton(IconData icon, String label, Color c, VoidCallback onTap) {
    return LuxPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: luxGradient(c),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fxMode(IconData icon, String label, String value, Color c) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: c),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(color: ModernTheme.textLight, fontSize: 13, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: ModernTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  List<Widget> _fxPanels(LabEnv env, List<LabPlace> vis, String? sel) {
    final List<Widget> out = <Widget>[];
    if (_tool == 'season') {
      out.add(_panelSeason(env, vis));
    } else if (_tool == 'radius' || _tool == 'loop') {
      out.add(_panelRadius(env, vis));
    } else if (_tool == 'ruler') {
      out.add(_panelRuler(env));
    } else if (_tool == 'tour') {
      out.add(_panelTour(env));
    } else if (_tool == 'mood') {
      out.add(_panelMood(env, vis));
    } else if (_tool == 'game') {
      out.add(_panelGame(env));
    }
    if (_neighbors && _tool != 'game') out.add(_panelNeighbors(env, vis, sel));
    if (_trip && _tool != 'game') out.add(_panelTrip(env));
    if (_relief) {
      const Color c = Color(0xFF2DD4BF);
      out.add(_fxBox(c, [_fxTitle(Icons.view_in_ar_rounded, c, _fx(env, 'fxReliefHint'))]));
    }
    return out;
  }

  Widget _panelSeason(LabEnv env, List<LabPlace> vis) {
    final int s = _mapSeasonOfMonth(_month);
    final Color c = _kSeasonColors[s];
    final int n = vis.where((p) => LabData.of(p.key).seasons.contains(s)).length;
    final String mname = _kMonths[_month - 1][_mapLangIdx(env)];
    return _fxBox(c, [
      Row(
        children: [
          Expanded(child: _fxTitle(_kSeasonIcons[s], c, mname)),
          LuxPress(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _month = DateTime.now().month);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: c.withOpacity(0.18),
              ),
              child: Text(
                _fx(env, 'fxToday'),
                style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
      _fxSlider(c, _month.toDouble(), 1, 12, 11, mname, (v) => setState(() => _month = v.round())),
      LuxText(
        _fx(env, 'fxSeasonCount', n: n, a: mname.toLowerCase()),
        style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w700),
      ),
      _fxHint(_fx(env, 'fxSeasonHint')),
    ]);
  }

  Widget _panelRadius(LabEnv env, List<LabPlace> vis) {
    final bool loop = _tool == 'loop';
    final Color c = loop ? const Color(0xFFFF8A4C) : const Color(0xFF22D3EE);
    final List<LabPlace> inR = _inRadiusOf(vis);
    final List<Widget> kids = <Widget>[
      _fxTitle(
        loop ? Icons.loop_rounded : Icons.radar_rounded,
        c,
        _fx(env, 'fxRadiusCount', n: inR.length, a: _radiusKm.round()),
      ),
      _fxSlider(
        c,
        _radiusKm,
        _region.radiusMin,
        _region.radiusMax,
        ((_region.radiusMax - _region.radiusMin) / _region.radiusStep).round(),
        '${_radiusKm.round()} ${widget.env.tr('kmUnit')}',
            (v) => setState(() => _radiusKm = (v / _region.radiusStep).round() * _region.radiusStep),
      ),
    ];
    if (loop) {
      final List<String> route = _loopOf(inR);
      if (route.length >= 2) {
        final double road = LabGeo.length(route, loop: true) * LabGeo.roadFactor;
        kids.add(LuxText(
          _fx(env, 'fxLoopInfo', a: road.round(), b: _mapFmtDur(road / LabGeo.avgSpeed)),
          style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w700),
        ));
        if (inR.any((p) => LabGeo.islands.contains(p.key))) {
          kids.add(_fxHint(_fx(env, 'fxLoopIsland')));
        }
      } else {
        kids.add(_fxHint(_fx(env, 'fxLoopNone')));
      }
      kids.add(_fxHint(_fx(env, 'fxLoopHint')));
    } else {
      LabPlace? nearest;
      double nd = double.infinity;
      for (final LabPlace p in inR) {
        final List<double> cc = LabGeo.coords[p.key]!;
        final double d = _mapKm(_origin[0], _origin[1], cc[0], cc[1]);
        if (d < nd) {
          nd = d;
          nearest = p;
        }
      }
      if (nearest != null) {
        kids.add(LuxText(
          _fx(env, 'fxNearest', a: nearest.name, b: _mapFmtDur(nd * LabGeo.roadFactor / LabGeo.avgSpeed)),
          style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w700),
        ));
      } else {
        kids.add(_fxHint(_fx(env, 'fxNoneIn')));
      }
      kids.add(_fxHint(_fx(env, 'fxRadiusHint')));
    }
    return _fxBox(c, kids);
  }

  Widget _panelRuler(LabEnv env) {
    const Color c = Color(0xFF4ADE80);
    if (_ruler.length < 2) {
      return _fxBox(c, [
        _fxTitle(Icons.straighten_rounded, c, _fx(env, _ruler.isEmpty ? 'fxRulerHint0' : 'fxRulerHint1')),
      ]);
    }
    final String ka = _ruler[0];
    final String kb = _ruler[1];
    final double km = LabGeo.km(ka, kb);
    final double road = km * LabGeo.roadFactor;
    final List<double> pa = LabGeo.coords[ka]!;
    final List<double> pb = LabGeo.coords[kb]!;
    final double brg = _mapBearing(pa[0], pa[1], pb[0], pb[1]);
    final String dir = _kDirs[((brg + 22.5) / 45).floor() % 8][_mapLangIdx(env)];
    final LabPlace? placeA = env.place(ka);
    final LabPlace? placeB = env.place(kb);
    final bool island = LabGeo.islands.contains(ka) || LabGeo.islands.contains(kb);
    return _fxBox(c, [
      _fxTitle(Icons.straighten_rounded, c, '${placeA?.name ?? ka} → ${placeB?.name ?? kb}'),
      const SizedBox(height: 10),
      Row(
        children: [
          Text(
            '${km.round()} ${widget.env.tr('kmUnit')}',
            style: const TextStyle(color: ModernTheme.textLight, fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LuxText(
              _fx(env, 'fxAsCrow'),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12),
            ),
          ),
          Transform.rotate(
            angle: brg * math.pi / 180,
            child: const Icon(Icons.navigation_rounded, size: 18, color: c),
          ),
          const SizedBox(width: 6),
          Text(
            dir,
            style: const TextStyle(color: c, fontSize: 12.5, fontWeight: FontWeight.w800),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          _fxMode(Icons.directions_car_rounded, _fx(env, 'fxCar'), _mapFmtDur(road / LabGeo.avgSpeed), c),
          _fxMode(Icons.train_rounded, _fx(env, 'fxTrain'), _mapFmtDur(road / 105), c),
          _fxMode(Icons.directions_bike_rounded, _fx(env, 'fxBike'), _mapFmtDur(road / 18), c),
          _fxMode(Icons.directions_walk_rounded, _fx(env, 'fxWalk'), _mapFmtDur(road / 4.8), c),
        ],
      ),
      if (island) _fxHint(_fx(env, 'fxIsland')),
    ]);
  }

  Widget _panelTour(LabEnv env) {
    const Color c = Color(0xFFFF5C8A);
    final int n = _tourOrder.length;
    final String? k = (_tourIdx >= 0 && _tourIdx < n) ? _tourOrder[_tourIdx] : null;
    final LabPlace? p = k == null ? null : env.place(k);
    return _fxBox(c, [
      _fxTitle(Icons.flight_rounded, c, p?.name ?? _fx(env, 'fxTour')),
      const SizedBox(height: 4),
      LuxText(
        _fx(env, 'fxTourStep', a: _tourIdx + 1, b: n),
        style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 10),
      labBar(n == 0 ? 0.0 : (_tourIdx + 1) / n, c),
      const SizedBox(height: 14),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ctl(Icons.skip_previous_rounded, () => _tourStep(-1)),
          const SizedBox(width: 14),
          _ctl(_tourPlay ? Icons.pause_rounded : Icons.play_arrow_rounded, _tourToggle),
          const SizedBox(width: 14),
          _ctl(Icons.skip_next_rounded, () => _tourStep(1)),
        ],
      ),
      _fxHint(_fx(env, 'fxTourHint')),
    ]);
  }

  Widget _panelMood(LabEnv env, List<LabPlace> vis) {
    const Color c = Color(0xFFF472B6);
    const List<String> moods = <String>['calm', 'romance', 'family', 'adventure', 'mystery'];
    final int n = vis.where((p) => _matchesMood(p.key)).length;
    return _fxBox(c, [
      _fxTitle(Icons.mood_rounded, c, _fx(env, 'fxMoodCount', n: n)),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final String m in moods)
            _fxChip(null, env.tr('mood_$m'), _moodSel == m, c, () => setState(() => _moodSel = _moodSel == m ? null : m)),
        ],
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _fxChip(null, _fx(env, 'fxEffortAll'), _effortSel == 0, c, () => setState(() => _effortSel = 0)),
          for (int e = 1; e <= 3; e++)
            _fxChip(null, env.tr('effort$e'), _effortSel == e, c, () => setState(() => _effortSel = e)),
        ],
      ),
      _fxHint(_fx(env, 'fxMoodHint')),
    ]);
  }

  Widget _panelGame(LabEnv env) {
    const Color c = Color(0xFF8AB4FF);
    if (_gTargets.isEmpty) return const SizedBox.shrink();
    if (_gDone) {
      final int rank = _gScore >= 4000 ? 0 : (_gScore >= 3000 ? 1 : (_gScore >= 1800 ? 2 : 3));
      return _fxBox(c, [
        _fxTitle(Icons.emoji_events_rounded, c, _fx(env, 'fxRank$rank')),
        const SizedBox(height: 6),
        LuxText(
          _fx(env, 'fxGameEnd', a: _gScore, b: _gTargets.length * 1000),
          style: const TextStyle(color: ModernTheme.textLight, fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        _fxButton(Icons.replay_rounded, _fx(env, 'fxGameAgain'), c, () {
          HapticFeedback.selectionClick();
          setState(_gameStart);
        }),
      ]);
    }
    final LabPlace? p = env.place(_gTargets[_gRound]);
    final bool revealed = _gGuess != null;
    final bool last = _gRound >= _gTargets.length - 1;
    return _fxBox(c, [
      Row(
        children: [
          Expanded(
            child: LuxText(
              _fx(env, 'fxGameRound', a: _gRound + 1, b: _gTargets.length),
              style: const TextStyle(color: ModernTheme.textMuted, fontSize: 12.5, fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            '$_gScore pts',
            style: const TextStyle(color: c, fontSize: 13, fontWeight: FontWeight.w800),
          ),
        ],
      ),
      const SizedBox(height: 8),
      _fxTitle(Icons.place_rounded, c, _fx(env, 'fxGameWhere', a: p?.name ?? '')),
      if (!revealed)
        _fxHint(_fx(env, 'fxGameTap'))
      else ...[
        const SizedBox(height: 10),
        LuxText(
          _fx(env, 'fxGameKm', a: _gKm.round()),
          style: const TextStyle(color: ModernTheme.textLight, fontSize: 13.5, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          _fx(env, 'fxGamePts', a: _gPts),
          style: const TextStyle(color: c, fontSize: 18, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        _fxButton(
          Icons.arrow_forward_rounded,
          _fx(env, last ? 'fxGameFinish' : 'fxGameNext'),
          c,
          _gameNext,
        ),
      ],
    ]);
  }

  Widget _panelNeighbors(LabEnv env, List<LabPlace> vis, String? sel) {
    const Color c = Color(0xFFB69CFF);
    final LabPlace? sp = sel == null ? null : env.place(sel);
    if (sel == null || sp == null) {
      return _fxBox(c, [
        _fxTitle(Icons.hub_rounded, c, _fx(env, 'fxNear')),
        _fxHint(_fx(env, 'fxNbHint')),
      ]);
    }
    final List<String> near = _nearestOf(sel, vis, 3);
    return _fxBox(c, [
      _fxTitle(Icons.hub_rounded, c, _fx(env, 'fxNbTitle', a: sp.name)),
      const SizedBox(height: 10),
      for (final String k in near)
        if (env.place(k) != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: LabPlaceRow(
              env: env,
              place: env.place(k)!,
              subtitle:
              '${LabGeo.km(sel, k).round()} km · ${_mapFmtDur(LabGeo.km(sel, k) * LabGeo.roadFactor / LabGeo.avgSpeed)}',
              trailing: const Icon(Icons.my_location_rounded, size: 18, color: ModernTheme.textMuted),
              onTap: () => _focus(k),
            ),
          ),
    ]);
  }

  Widget _panelTrip(LabEnv env) {
    const Color c = Color(0xFFFF9F1C);
    final List<String> t = <String>[
      for (final String k in env.store.trip)
        if (_has(k)) k,
    ];
    double km = 0;
    for (int i = 0; i < t.length - 1; i++) {
      km += LabGeo.km(t[i], t[i + 1]);
    }
    int notes = 0;
    for (final MapEntry<String, String> e in env.store.notes.entries) {
      if (_has(e.key) && e.value.trim().isNotEmpty) notes++;
    }
    final double hours = km * LabGeo.roadFactor / LabGeo.avgSpeed;
    final int dayCount = t.isEmpty ? 1 : _tripDays.clamp(1, t.length).toInt();
    final List<Widget> children = <Widget>[
      _fxTitle(
        Icons.route_rounded,
        c,
        t.isEmpty ? _fx(env, 'fxTrip') : _fx(env, 'fxTripInfo', n: t.length, a: km.round()),
      ),
      if (t.isEmpty) _fxHint(_fx(env, 'fxTripEmpty')),
      if (_tripEditMode == 'add') _fxHint(_fx(env, 'fxTripAddHint')),
      if (_tripEditMode == 'remove') _fxHint(_fx(env, 'fxTripRemoveHint')),
      if (t.length > 1) _fxHint(_fx(env, 'fxTripDuration', a: _mapFmtDur(hours))),
      if (notes > 0) _fxHint(_fx(env, 'fxNotesCount', n: notes)),
      if (t.isNotEmpty) ...[
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          _fxButton(Icons.fit_screen_rounded, _fx(env, 'fxTripFit'), c, _fitTrip),
          _fxButton(Icons.auto_awesome_rounded, _fx(env, 'fxTripOptimize'), c, _optimizeTrip),
          _fxButton(Icons.swap_vert_rounded, _fx(env, 'fxTripReverse'), c, _reverseTrip),
          _fxButton(Icons.near_me_rounded, _fx(env, 'fxTripNext'), c, _focusNextTripStop),
        ]),
        if (_tripDaysMode && t.length > 1) ...[
          const SizedBox(height: 12),
          _fxSlider(c, dayCount.toDouble(), 1, t.length.toDouble(), t.length - 1, '$dayCount', (v) => setState(() => _tripDays = v.round().clamp(1, t.length).toInt())),
          for (int day = 0; day < dayCount; day++)
            Padding(
              padding: const EdgeInsets.only(top: 7),
              child: Text(
                _fx(
                  env,
                  'fxTripDayCount',
                  a: day + 1,
                  n: ((day + 1) * t.length ~/ dayCount) - (day * t.length ~/ dayCount),
                ),
                style: const TextStyle(color: ModernTheme.textLight, fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ],
    ];
    return _fxBox(c, children);
  }

  Widget _legendMark({required bool visited}) {
    return Container(
      width: 15,
      height: 15,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ModernTheme.textMuted,
        border: Border.all(color: Colors.white.withOpacity(0.9), width: 1.2),
      ),
      child: Center(
        child: visited
            ? const Icon(Icons.check_rounded, size: 9, color: Colors.white)
            : Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        ),
      ),
    );
  }

  Widget _legendFav() {
    return Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ModernTheme.secondaryAccent,
        border: Border.all(color: Colors.white, width: 1),
      ),
    );
  }

  Widget _legendItem(Widget mark, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 6),
        Flexible(
          child: LuxText(
            text,
            style: const TextStyle(
              color: ModernTheme.textMuted,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    if (_all.isEmpty) return labNote(env.tr('mpEmpty'));

    final Set<String> favs = env.favorites.toSet();
    final List<LabPlace> vis = _visible;
    final int nFav = vis.where((p) => favs.contains(p.key)).length;
    final String? sel = _selected;
    final LabPlace? selPlace = sel == null ? null : env.place(sel);
    final List<_MapDot> dots = <_MapDot>[
      for (final LabPlace p in vis)
        _MapDot(
          p.key,
          p.name,
          LabGeo.coords[p.key]![0],
          LabGeo.coords[p.key]![1],
          LuxCategory.color(p.cat),
          env.store.visited.contains(p.key),
          favs.contains(p.key),
        ),
    ];
    final _MapFx fx = _buildFx(env, vis, sel);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LuxText(
          env.tr(widget.territory == null ? 'mpIntro' : 'mpIntroOm'),
          style: const TextStyle(color: ModernTheme.textMuted, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _pill(Icons.place_rounded, luxPlaces(vis.length, env.lang), env.color),
            _pill(
              Icons.favorite_rounded,
              labTpl(env.tr('mpFav'), n: nFav),
              ModernTheme.secondaryAccent,
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(children: [
          Icon(Icons.category_rounded, size: 16, color: env.color),
          const SizedBox(width: 7),
          Expanded(child: Text(
            env.rtl ? 'استكشف حسب الفئة' : (env.lang == 'en' ? 'Explore by category' : 'Explorer par catégorie'),
            style: const TextStyle(color: ModernTheme.textLight, fontSize: 12.5, fontWeight: FontWeight.w800),
          )),
          Text(
            _filter == 'all' ? (env.rtl ? 'الكل' : (env.lang == 'en' ? 'All' : 'Toutes')) : env.catLabel(_filter),
            style: TextStyle(color: env.color, fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ]),
        const SizedBox(height: 9),
        _mapChoice(
          label: env.tr('mpAll'),
          count: _all.length,
          selected: _filter == 'all',
          color: env.color,
          icon: Icons.apps_rounded,
          onTap: () => _setFilter('all'),
        ),
        for (final String cat in _cats)
          _mapChoice(
            label: env.catLabel(cat),
            count: _all.where((p) => p.cat == cat).length,
            selected: _filter == cat,
            color: LuxCategory.color(cat),
            icon: LuxCategory.icon(cat),
            onTap: () => _setFilter(cat),
          ),
        const SizedBox(height: 12),
        _toolBar(env),
        const SizedBox(height: 14),
        Stack(
          key: _mapKey,
          children: [
            AspectRatio(
              aspectRatio: 1.04,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.0, -0.2),
                      radius: 1.0,
                      // Mer et océan : couleur fixe, indépendante des paramètres.
                      colors: const <Color>[_kSeaLight, _kSeaDeep],
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: LayoutBuilder(
                    builder: (context, c) {
                      _size = Size(c.maxWidth, c.maxHeight);
                      return AnimatedBuilder(
                        animation: Listenable.merge(<Listenable>[_cam, _pulse, _trace, _tiltCtl]),
                        builder: (context, _) {
                          final _MapCam cam = _cam.value;
                          final bool zoomed = cam.z > 1.001;
                          // Déplacement au doigt seulement une fois zoomé : à zoom 1,
                          // le doigt continue de faire défiler la feuille.
                          return Listener(
                            onPointerDown: (_) => _pointers++,
                            onPointerUp: (_) => _pointers = math.max(0, _pointers - 1),
                            onPointerCancel: (_) => _pointers = math.max(0, _pointers - 1),
                            onPointerMove: zoomed ? _onPointerMove : null,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTapUp: (d) => _onTap(d.localPosition),
                              // Réclame le glissement vertical pour que la feuille
                              // ne défile pas pendant qu'on déplace la carte.
                              onVerticalDragStart: zoomed ? (_) {} : null,
                              child: CustomPaint(
                                size: _size,
                                painter: _LabMapPainter(
                                  region: _region,
                                  cam: cam,
                                  pulse: _pulse.value,
                                  trace: _trace.value,
                                  tilt: _tiltAngle,
                                  dots: dots,
                                  selected: sel,
                                  color: env.color,
                                  rtl: env.rtl,
                                  fx: fx,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Boutons de zoom placés sous la carte : ils ne cachent plus aucun repère.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _ctl(Icons.remove_rounded, () => _zoomBy(1 / 1.8)),
            const SizedBox(width: 14),
            _ctl(Icons.zoom_out_map_rounded, () => _flyTo(_region.home)),
            const SizedBox(width: 14),
            _ctl(Icons.add_rounded, () => _zoomBy(1.8)),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _fxPanels(env, vis, sel),
            ),
          ),
        ),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _legendItem(_legendFav(), env.tr('mpLegFav')),
          ],
        ),
        const SizedBox(height: 14),
        if (_tool == 'game')
          const SizedBox.shrink()
        else if (selPlace == null)
          labNote(env.tr('mpTap'))
        else
          LabPlaceRow(
            env: env,
            place: selPlace,
            subtitle: env.catLabel(selPlace.cat),
            trailing: labArrow(env),
            onTap: () => env.open(context, selPlace.key),
          ),
        if (_tool != 'game') ...[
          const SizedBox(height: 18),
          labLabel(
            Icons.format_list_bulleted_rounded,
            labTpl(env.tr('mpList'), n: vis.length),
            env.color,
          ),
          for (final LabPlace p in vis)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: LabPlaceRow(
                env: env,
                place: p,
                trailing: Icon(
                  Icons.my_location_rounded,
                  size: 18,
                  color: p.key == sel ? env.color : ModernTheme.textMuted,
                ),
                onTap: () => _focus(p.key),
              ),
            ),
        ],
      ],
    );
  }
}

class _LabMapPainter extends CustomPainter {
  final _MapRegion region;
  final _MapCam cam;
  final double pulse;
  final double trace;
  final double tilt;
  final List<_MapDot> dots;
  final String? selected;
  final Color color;
  final bool rtl;
  final _MapFx fx;

  const _LabMapPainter({
    required this.region,
    required this.cam,
    required this.pulse,
    required this.trace,
    required this.tilt,
    required this.dots,
    required this.selected,
    required this.color,
    required this.rtl,
    required this.fx,
  });

  static final Map<String, TextPainter> _nameCache = <String, TextPainter>{};

  static const List<(String, double, double)> _regionPoints = [
    ("nor", 49.15, 0.1),
    ("hdf", 49.95, 2.8),
    ("idf", 48.65, 2.55),
    ("ges", 48.7, 5.7),
    ("bre", 48.15, -2.9),
    ("pdl", 47.5, -0.8),
    ("cvl", 47.45, 1.7),
    ("bfc", 47.25, 4.8),
    ("naq", 45.2, 0.2),
    ("ara", 45.5, 4.5),
    ("occ", 43.8, 2.2),
    ("pac", 43.9, 6.0),
    ("cor", 42.15, 9.05),
    ("gua", 16.32, -61.45),
    ("mtq", 14.8, -61.05),
    ("reu", -20.98, 55.55),
    ("ncl", -21.3, 165.5),
  ];

  static const List<(String, double, double)> _cities = [
    ("Paris", 48.857, 2.352),
    ("Marseille", 43.296, 5.37),
    ("Lyon", 45.764, 4.836),
    ("Toulouse", 43.605, 1.444),
    ("Nice", 43.71, 7.262),
    ("Nantes", 47.218, -1.554),
    ("Strasbourg", 48.573, 7.752),
    ("Montpellier", 43.611, 3.877),
    ("Bordeaux", 44.838, -0.579),
    ("Lille", 50.629, 3.057),
    ("Rennes", 48.117, -1.678),
    ("Reims", 49.258, 4.032),
    ("Dijon", 47.322, 5.041),
    ("Orléans", 47.903, 1.909),
    ("Rouen", 49.443, 1.099),
    ("Caen", 49.183, -0.371),
    ("Brest", 48.39, -4.486),
    ("Clermont-Ferrand", 45.777, 3.087),
    ("Limoges", 45.834, 1.262),
    ("Grenoble", 45.188, 5.725),
    ("Besançon", 47.238, 6.024),
    ("Metz", 49.12, 6.176),
    ("Amiens", 49.894, 2.296),
    ("Tours", 47.394, 0.685),
    ("Poitiers", 46.58, 0.34),
    ("La Rochelle", 46.16, -1.151),
    ("Perpignan", 42.699, 2.895),
    ("Toulon", 43.124, 5.928),
    ("Avignon", 43.949, 4.806),
    ("Annecy", 45.899, 6.129),
    ("Bayonne", 43.493, -1.475),
    ("Ajaccio", 41.919, 8.739),
    ("Bastia", 42.697, 9.45),
    ("Basse-Terre", 15.996, -61.732),
    ("Pointe-à-Pitre", 16.241, -61.533),
    ("Fort-de-France", 14.616, -61.059),
    ("Le Marin", 14.47, -60.87),
    ("Saint-Pierre", 14.741, -61.176),
    ("Saint-Denis", -20.882, 55.45),
    ("Saint-Pierre", -21.339, 55.478),
    ("Saint-Paul", -21.01, 55.27),
    ("Nouméa", -22.276, 166.458),
    ("Koné", -21.06, 164.865),
    ("Bourail", -21.57, 165.49),
  ];

  static const List<(String, double, double)> _departments = [
    ("Ain", 46.1, 5.35),
    ("Aisne", 49.55, 3.6),
    ("Allier", 46.4, 3.2),
    ("Alpes-de-Haute-Provence", 44.1, 6.25),
    ("Hautes-Alpes", 44.65, 6.35),
    ("Alpes-Maritimes", 43.95, 7.1),
    ("Ardèche", 44.75, 4.4),
    ("Ardennes", 49.6, 4.65),
    ("Ariège", 42.9, 1.5),
    ("Aube", 48.3, 4.15),
    ("Aude", 43.05, 2.4),
    ("Aveyron", 44.3, 2.7),
    ("Bouches-du-Rhône", 43.55, 5.05),
    ("Calvados", 49.1, -0.35),
    ("Cantal", 45.05, 2.65),
    ("Charente", 45.7, 0.2),
    ("Charente-Maritime", 45.8, -0.7),
    ("Cher", 47.05, 2.5),
    ("Corrèze", 45.35, 1.85),
    ("Corse-du-Sud", 41.85, 9.0),
    ("Haute-Corse", 42.4, 9.2),
    ("Côte-d’Or", 47.4, 4.75),
    ("Côtes-d’Armor", 48.4, -2.85),
    ("Creuse", 46.1, 2.0),
    ("Dordogne", 45.1, 0.75),
    ("Doubs", 47.15, 6.35),
    ("Drôme", 44.7, 5.15),
    ("Eure", 49.1, 1.0),
    ("Eure-et-Loir", 48.4, 1.35),
    ("Finistère", 48.25, -4.05),
    ("Gard", 44.0, 4.2),
    ("Haute-Garonne", 43.4, 1.2),
    ("Gers", 43.7, 0.45),
    ("Gironde", 44.85, -0.55),
    ("Hérault", 43.6, 3.35),
    ("Ille-et-Vilaine", 48.15, -1.65),
    ("Indre", 46.8, 1.6),
    ("Indre-et-Loire", 47.25, 0.7),
    ("Isère", 45.25, 5.6),
    ("Jura", 46.75, 5.7),
    ("Landes", 43.95, -0.8),
    ("Loir-et-Cher", 47.6, 1.4),
    ("Loire", 45.75, 4.15),
    ("Haute-Loire", 45.15, 3.8),
    ("Loire-Atlantique", 47.35, -1.7),
    ("Loiret", 47.9, 2.3),
    ("Lot", 44.6, 1.6),
    ("Lot-et-Garonne", 44.35, 0.45),
    ("Lozère", 44.5, 3.5),
    ("Maine-et-Loire", 47.4, -0.55),
    ("Manche", 49.1, -1.3),
    ("Marne", 48.95, 4.25),
    ("Haute-Marne", 48.1, 5.25),
    ("Mayenne", 48.15, -0.65),
    ("Meurthe-et-Moselle", 48.8, 6.15),
    ("Meuse", 49.0, 5.4),
    ("Morbihan", 47.85, -2.85),
    ("Moselle", 49.05, 6.65),
    ("Nièvre", 47.1, 3.5),
    ("Nord", 50.45, 3.25),
    ("Oise", 49.4, 2.4),
    ("Orne", 48.6, 0.1),
    ("Pas-de-Calais", 50.5, 2.3),
    ("Puy-de-Dôme", 45.7, 3.15),
    ("Pyrénées-Atlantiques", 43.25, -0.75),
    ("Hautes-Pyrénées", 43.05, 0.15),
    ("Pyrénées-Orientales", 42.6, 2.5),
    ("Bas-Rhin", 48.7, 7.55),
    ("Haut-Rhin", 47.85, 7.3),
    ("Rhône", 45.85, 4.65),
    ("Haute-Saône", 47.65, 6.1),
    ("Saône-et-Loire", 46.65, 4.55),
    ("Sarthe", 48.0, 0.2),
    ("Savoie", 45.5, 6.45),
    ("Haute-Savoie", 46.05, 6.45),
    ("Paris", 48.857, 2.352),
    ("Seine-Maritime", 49.65, 1.0),
    ("Seine-et-Marne", 48.6, 2.95),
    ("Yvelines", 48.8, 1.85),
    ("Deux-Sèvres", 46.55, -0.3),
    ("Somme", 49.95, 2.25),
    ("Tarn", 43.8, 2.15),
    ("Tarn-et-Garonne", 44.1, 1.3),
    ("Var", 43.45, 6.25),
    ("Vaucluse", 44.0, 5.2),
    ("Vendée", 46.65, -1.3),
    ("Vienne", 46.55, 0.45),
    ("Haute-Vienne", 45.9, 1.25),
    ("Vosges", 48.2, 6.4),
    ("Yonne", 47.85, 3.6),
    ("Territoire de Belfort", 47.63, 6.93),
    ("Essonne", 48.52, 2.25),
    ("Hauts-de-Seine", 48.84, 2.24),
    ("Seine-Saint-Denis", 48.92, 2.48),
    ("Val-de-Marne", 48.77, 2.47),
    ("Val-d’Oise", 49.08, 2.13),
    ("Guadeloupe (971)", 16.15, -61.62),
    ("Martinique (972)", 14.68, -61.02),
    ("La Réunion (974)", -21.12, 55.55),
    ("Province Nord", -20.95, 165.0),
    ("Province Sud", -21.85, 166.2),
    ("Îles Loyauté", -21.0, 167.4),
  ];

  /// Noms des régions, villes et départements. Un nom n'est dessiné que s'il
  /// tient en entier sans en chevaucher un autre : zoomer en révèle davantage.
  void _geoNames(Canvas canvas, Size size, _MapView v) {
    final List<Rect> used = <Rect>[
      for (final _MapDot d in dots) Rect.fromCircle(center: v.project(d.lat, d.lng), radius: 7),
    ];
    final Rect view = Offset.zero & size;

    void draw(String text, double lat, double lng, int kind) {
      final Offset o = v.project(lat, lng);
      if (!view.contains(o)) return;
      final TextPainter tp = _nameCache.putIfAbsent('$kind$text', () => TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: kind == 0 ? ModernTheme.gold : (kind == 1 ? Colors.white : Colors.white70),
            fontSize: kind == 0 ? 11.5 : (kind == 1 ? 10.5 : 9),
            fontWeight: kind == 2 ? FontWeight.w500 : FontWeight.w800,
            shadows: const <Shadow>[Shadow(color: Color(0xFF000000), blurRadius: 3)],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout());
      for (final double dy in <double>[0, -14, 14, -26, 26]) {
        final Rect r = Rect.fromCenter(
            center: o + Offset(0, dy + (kind == 1 ? 9 : 0)), width: tp.width, height: tp.height);
        if (r.left < 2 || r.top < 2 || r.right > size.width - 2 || r.bottom > size.height - 2) continue;
        if (used.any((u) => u.overlaps(r))) continue;
        used.add(r);
        if (kind == 1) canvas.drawCircle(o, 2.2, Paint()..color = Colors.white);
        tp.paint(canvas, r.topLeft);
        return;
      }
    }

    for (final p in _regionPoints) {
      draw(_AccueilScreenState._regionNames[p.$1]![rtl ? 2 : 0], p.$2, p.$3, 0);
    }
    for (final p in _cities) {
      draw(p.$1, p.$2, p.$3, 1);
    }
    for (final p in _departments) {
      draw(p.$1, p.$2, p.$3, 2);
    }
  }

  Path _ring(_MapView v, List<double> flat) {
    final Path p = Path();
    for (int i = 0; i + 1 < flat.length; i += 2) {
      final Offset o = v.project(flat[i], flat[i + 1]);
      if (i == 0) {
        p.moveTo(o.dx, o.dy);
      } else {
        p.lineTo(o.dx, o.dy);
      }
    }
    p.close();
    return p;
  }

  /// Cercle de [km] kilomètres autour d'un point (reste juste même incliné).
  Path _circle(_MapView v, double la, double lo, double km) {
    final Path p = Path();
    const int n = 72;
    final double dLat = km / 111.19;
    final double dLng = km / (111.19 * math.cos(la * math.pi / 180));
    for (int i = 0; i <= n; i++) {
      final double a = i * 2 * math.pi / n;
      final Offset o = v.project(la + dLat * math.cos(a), lo + dLng * math.sin(a));
      if (i == 0) {
        p.moveTo(o.dx, o.dy);
      } else {
        p.lineTo(o.dx, o.dy);
      }
    }
    p.close();
    return p;
  }

  void _marker(Canvas canvas, Offset o, _MapDot d, bool isSel, double alpha, bool halo) {
    final Color c = d.color;
    canvas.drawCircle(
      o,
      12,
      Paint()
        ..color = c.withOpacity((isSel ? 0.40 : 0.26) * alpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    final double r = d.visited ? 7.5 : 6.0;
    canvas.drawCircle(o, r, Paint()..color = c.withOpacity(alpha));
    canvas.drawCircle(
      o,
      r,
      Paint()
        ..color = Colors.white.withOpacity(0.95 * alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    if (d.visited) {
      final Path tick = Path()
        ..moveTo(o.dx - 3.2, o.dy + 0.2)
        ..lineTo(o.dx - 0.8, o.dy + 2.6)
        ..lineTo(o.dx + 3.2, o.dy - 2.4);
      canvas.drawPath(
        tick,
        Paint()
          ..color = Colors.white.withOpacity(alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    } else {
      canvas.drawCircle(o, 2.1, Paint()..color = Colors.white.withOpacity(alpha));
    }
    if (d.fav) {
      final Offset f = o + const Offset(6.5, -6.5);
      canvas.drawCircle(f, 3.6, Paint()..color = ModernTheme.secondaryAccent.withOpacity(alpha));
      canvas.drawCircle(
        f,
        3.6,
        Paint()
          ..color = Colors.white.withOpacity(alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    if (halo) {
      canvas.drawCircle(
        o,
        14 + 12 * pulse,
        Paint()
          ..color = c.withOpacity(0.55 * (1 - pulse))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      canvas.drawCircle(
        o,
        11,
        Paint()
          ..color = c
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }
    if (isSel) {
      canvas.drawCircle(
        o,
        16,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      );
      canvas.drawCircle(
        o,
        16 + 5 * pulse,
        Paint()
          ..color = color.withOpacity(0.35 * (1 - pulse))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
  }

  void _glyph(Canvas canvas, IconData icon, Offset center, double size, Color c) {
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: size,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: c,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
    tp.dispose();
  }

  void _badge(Canvas canvas, Offset c, String text, Color bg) {
    canvas.drawCircle(c, 8.5, Paint()..color = bg);
    canvas.drawCircle(
      c,
      8.5,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w900),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, c - Offset(tp.width / 2, tp.height / 2));
    tp.dispose();
  }

  void _extras(Canvas canvas, Offset o, String key) {
    final int? step = fx.numbers[key];
    if (step != null) {
      _badge(canvas, o + const Offset(-10, -11), '$step', const Color(0xFFFF9F1C));
    }
    if (fx.notes.contains(key)) {
      final Offset c = o + const Offset(10, 10);
      canvas.drawCircle(c, 7.5, Paint()..color = ModernTheme.gold);
      canvas.drawCircle(
        c,
        7.5,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
      _glyph(canvas, Icons.edit_rounded, c, 9.5, const Color(0xFF10121F));
    }
  }

  void _label(Canvas canvas, Size size, Offset o, String text, Color c) {
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800),
      ),
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
    )..layout(maxWidth: 190);
    final double w = tp.width + 18;
    final double h = tp.height + 10;
    final double left = (o.dx - w / 2).clamp(4.0, math.max(4.0, size.width - w - 4)).toDouble();
    double top = o.dy - 24 - h;
    if (top < 4) top = o.dy + 20;
    final RRect rr = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, w, h),
      Radius.circular(h / 2),
    );
    canvas.drawRRect(rr, Paint()..color = const Color(0xFF10121F).withOpacity(0.94));
    canvas.drawRRect(
      rr,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    tp.paint(canvas, Offset(left + 9, top + 5));
    tp.dispose();
  }

  /// Petite étiquette centrée (distance au milieu d'un trait).
  void _lineTag(Canvas canvas, Offset mid, String text, Color c) {
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final double w = tp.width + 14;
    final double h = tp.height + 6;
    final RRect rr = RRect.fromRectAndRadius(
      Rect.fromCenter(center: mid, width: w, height: h),
      Radius.circular(h / 2),
    );
    canvas.drawRRect(rr, Paint()..color = const Color(0xFF10121F).withOpacity(0.92));
    canvas.drawRRect(
      rr,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
    tp.paint(canvas, mid - Offset(tp.width / 2, tp.height / 2));
    tp.dispose();
  }

  void _dashed(Canvas canvas, Offset a, Offset b, Paint p) {
    final double len = (b - a).distance;
    if (len < 1) return;
    if (len > 6000) {
      canvas.drawLine(a, b, p);
      return;
    }
    final Offset dir = (b - a) / len;
    double s = 0;
    while (s < len) {
      final double e = math.min(s + 7, len);
      canvas.drawLine(a + dir * s, a + dir * e, p);
      s += 12;
    }
  }

  /// Saisons vivantes : neige, pétales, feuilles ou lucioles.
  void _particles(Canvas canvas, Size size) {
    final Color? amb = fx.ambient;
    if (amb == null || fx.season < 0) return;
    for (int i = 0; i < 44; i++) {
      final double a = (i * 0.61803398875) % 1.0;
      final double b = (i * 0.38196601125 + 0.17) % 1.0;
      final int sp = 1 + (i % 3);
      final double ph = (trace * sp + a) % 1.0;
      final double sway = math.sin((trace * sp + b) * 2 * math.pi) * 10;
      if (fx.season == 1) {
        final double x = a * size.width + sway;
        final double y = b * size.height + math.cos((trace * sp + a) * 2 * math.pi) * 8;
        final double tw = 0.25 + 0.75 * math.sin((trace * sp + a) * math.pi).abs();
        canvas.drawCircle(Offset(x, y), 6, Paint()..color = const Color(0xFFFFC857).withOpacity(0.18 * tw));
        canvas.drawCircle(Offset(x, y), 1.7, Paint()..color = const Color(0xFFFFE08A).withOpacity(tw));
        continue;
      }
      final double x = a * size.width + sway;
      final double y = ph * (size.height + 20) - 10;
      if (fx.season == 3) {
        canvas.drawCircle(
          Offset(x, y),
          1.1 + b * 1.6,
          Paint()..color = Colors.white.withOpacity(0.55),
        );
      } else if (fx.season == 0) {
        canvas.drawCircle(
          Offset(x, y),
          1.8 + b * 1.4,
          Paint()..color = const Color(0xFFFF9EC7).withOpacity(0.5),
        );
      } else {
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate((trace * sp + b) * 2 * math.pi);
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: 7, height: 3.4),
          Paint()..color = (i.isEven ? const Color(0xFFFF8A4C) : const Color(0xFFE5533D)).withOpacity(0.6),
        );
        canvas.restore();
      }
    }
  }

  /// Rayon d'escapade : anneaux + balayage radar.
  void _ringFx(Canvas canvas, _MapView v) {
    final List<double>? o = fx.origin;
    if (o == null || fx.ringKm <= 0) return;
    const Color rc = Color(0xFF22D3EE);
    for (int k = 3; k >= 1; k--) {
      final Path ring = _circle(v, o[0], o[1], fx.ringKm * k / 3);
      if (k == 3) {
        canvas.drawPath(ring, Paint()..color = rc.withOpacity(0.10));
      }
      canvas.drawPath(
        ring,
        Paint()
          ..color = rc.withOpacity(k == 3 ? 0.9 : 0.32)
          ..style = PaintingStyle.stroke
          ..strokeWidth = k == 3 ? 1.8 : 1.0,
      );
    }
    final Offset c = v.project(o[0], o[1]);
    final double a0 = ((trace * 4) % 1.0) * 2 * math.pi;
    final double dLat = fx.ringKm / 111.19;
    final double dLng = fx.ringKm / (111.19 * math.cos(o[0] * math.pi / 180));
    for (int i = 0; i < 8; i++) {
      final double a = a0 - i * 0.08;
      final Offset e = v.project(o[0] + dLat * math.cos(a), o[1] + dLng * math.sin(a));
      canvas.drawLine(
        c,
        e,
        Paint()
          ..color = rc.withOpacity(0.5 - i * 0.06)
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  /// Boucle éclair : tracé fermé + point lumineux qui la parcourt.
  void _routeFx(Canvas canvas, _MapView v) {
    if (fx.route.length < 2) return;
    final List<Offset> pts = <Offset>[
      for (final List<double> r in fx.route) v.project(r[0], r[1]),
    ];
    const Color rc = Color(0xFFFF8A4C);
    final Path path = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (int i = 1; i < pts.length; i++) {
      path.lineTo(pts[i].dx, pts[i].dy);
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = rc.withOpacity(0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = rc
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );
    final List<Offset> loop = <Offset>[...pts, pts.first];
    double total = 0;
    for (int i = 0; i < loop.length - 1; i++) {
      total += (loop[i + 1] - loop[i]).distance;
    }
    if (total < 1) return;
    double target = ((trace * 3) % 1.0) * total;
    for (int i = 0; i < loop.length - 1; i++) {
      final double seg = (loop[i + 1] - loop[i]).distance;
      if (target <= seg || i == loop.length - 2) {
        final double f = seg < 0.001 ? 0 : (target / seg).clamp(0.0, 1.0).toDouble();
        final Offset p = Offset.lerp(loop[i], loop[i + 1], f)!;
        canvas.drawCircle(p, 10, Paint()..color = rc.withOpacity(0.35));
        canvas.drawCircle(p, 4.5, Paint()..color = Colors.white);
        break;
      }
      target -= seg;
    }
  }

  void _lineFx(Canvas canvas, _MapView v, _MapLine l) {
    final Offset a = v.project(l.la1, l.lo1);
    final Offset b = v.project(l.la2, l.lo2);
    canvas.drawLine(
      a,
      b,
      Paint()
        ..color = l.color.withOpacity(0.16)
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
    final Paint p = Paint()
      ..color = l.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    if (l.dashed) {
      _dashed(canvas, a, b, p);
    } else {
      canvas.drawLine(a, b, p);
    }
  }

  void _pin(Canvas canvas, Size size, _MapView v, _MapPin p) {
    final Offset o = v.project(p.lat, p.lng);
    canvas.drawCircle(
      o,
      13,
      Paint()
        ..color = p.color.withOpacity(0.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawCircle(o, 7, Paint()..color = Colors.white);
    canvas.drawCircle(
      o,
      7,
      Paint()
        ..color = p.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );
    canvas.drawCircle(
      o,
      10 + 5 * pulse,
      Paint()
        ..color = p.color.withOpacity(0.5 * (1 - pulse))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    if (p.label.isNotEmpty) _label(canvas, size, o, p.label, p.color);
  }

  /// Relief 3D : un pilier lumineux dont la hauteur suit la durée de visite.
  void _beam(Canvas canvas, Offset o, _MapDot d, double alpha) {
    final double t = (tilt / 0.85).clamp(0.0, 1.0).toDouble();
    final double h = (LabData.of(d.key).hours * 9.0 + 8.0) * t;
    if (h < 2) return;
    final Offset top = Offset(o.dx, o.dy - h);
    canvas.drawOval(
      Rect.fromCenter(center: o, width: 22, height: 8),
      Paint()..color = Colors.black.withOpacity(0.35 * alpha),
    );
    canvas.drawLine(
      o,
      top,
      Paint()
        ..shader = ui.Gradient.linear(
          o,
          top,
          <Color>[d.color.withOpacity(0.9 * alpha), d.color.withOpacity(0.0)],
        )
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(top, 2.6, Paint()..color = d.color.withOpacity(0.9 * alpha));
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final _MapView v = _MapView(size, cam, region, tilt);

    // Pays voisins, pour ne pas les confondre avec la mer.
    for (final List<double> ring in region.neighbours) {
      canvas.drawPath(_ring(v, ring), Paint()..color = _kNeighbourLand);
    }

    // Fond de carte : les côtes de la zone affichée.
    final Path land = Path();
    for (final List<double> ring in region.outlines) {
      land.addPath(_ring(v, ring), Offset.zero);
    }
    if (cam.z < 4) {
      canvas.drawPath(
        land,
        Paint()
          ..color = (fx.ambient ?? _kSeaFoam).withOpacity(0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeJoin = StrokeJoin.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
    canvas.drawPath(land, Paint()..color = _kLand);
    final Color? amb = fx.ambient;
    if (amb != null) {
      canvas.drawPath(land, Paint()..color = amb.withOpacity(0.18));
    }
    canvas.drawPath(
      land,
      Paint()
        ..color = Colors.white.withOpacity(0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeJoin = StrokeJoin.round,
    );

    _geoNames(canvas, size, v);
    _particles(canvas, size);
    _ringFx(canvas, v);
    for (final _MapLine l in fx.lines) {
      _lineFx(canvas, v, l);
    }
    _routeFx(canvas, v);

    // Repères : le lieu sélectionné est dessiné en dernier, par-dessus les autres.
    if (!fx.hideDots) {
      final Rect view = (Offset.zero & size).inflate(30);
      _MapDot? sel;
      final List<MapEntry<_MapDot, Offset>> shown = <MapEntry<_MapDot, Offset>>[];
      for (final _MapDot d in dots) {
        if (d.key == selected) {
          sel = d;
          continue;
        }
        final Offset o = v.project(d.lat, d.lng);
        if (!view.contains(o)) continue;
        shown.add(MapEntry<_MapDot, Offset>(d, o));
      }
      if (tilt > 0.02) {
        shown.sort((x, y) => x.value.dy.compareTo(y.value.dy));
        for (final MapEntry<_MapDot, Offset> e in shown) {
          _beam(canvas, e.value, e.key, fx.alpha[e.key.key] ?? 1.0);
        }
        if (sel != null) _beam(canvas, v.project(sel.lat, sel.lng), sel, 1.0);
      }
      for (final MapEntry<_MapDot, Offset> e in shown) {
        _marker(canvas, e.value, e.key, false, fx.alpha[e.key.key] ?? 1.0, fx.halo.contains(e.key.key));
        _extras(canvas, e.value, e.key.key);
      }
      if (sel != null) {
        final Offset o = v.project(sel.lat, sel.lng);
        _marker(canvas, o, sel, true, 1.0, fx.halo.contains(sel.key));
        _extras(canvas, o, sel.key);
      }
    }

    for (final _MapLine l in fx.lines) {
      final String? text = l.label;
      if (text == null) continue;
      final Offset a = v.project(l.la1, l.lo1);
      final Offset b = v.project(l.la2, l.lo2);
      _lineTag(canvas, Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2), text, l.color);
    }
    for (final _MapPin p in fx.pins) {
      _pin(canvas, size, v, p);
    }

    if (!fx.hideDots && selected != null) {
      for (final _MapDot d in dots) {
        if (d.key == selected) {
          _label(canvas, size, v.project(d.lat, d.lng), d.name, d.color);
          break;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LabMapPainter old) => true;
}

// Contour de la France métropolitaine : latitude, longitude, à plat (une paire = un point).
// Données ouvertes simplifiées à ≈ 1 km. Pour changer de fond de carte, remplace ces listes.
/// Pays voisins très simplifiés : latitude, longitude à plat.
const List<List<double>> _kMapNeighbours = <List<double>>[
  // Continent (Belgique, Allemagne, Suisse, Italie…)
  <double>[
    51.09, 2.55, 51.23, 2.92, 51.35, 3.20, 51.45, 3.55,
    51.70, 3.85, 51.98, 4.10, 52.45, 4.55, 52.95, 4.75,
    53.20, 5.40, 53.45, 6.20, 53.70, 7.20, 53.90, 8.60,
    54.90, 8.60, 57.00, 8.20, 57.50, 10.50, 55.50, 10.00,
    54.40, 10.20, 54.30, 13.00, 54.50, 18.00, 54.50, 22.00,
    42.00, 22.00, 42.00, 19.50, 42.60, 18.20, 43.50, 16.40,
    45.30, 14.40, 44.80, 13.90, 45.65, 13.70, 45.40, 12.30,
    44.40, 12.30, 43.60, 13.50, 42.00, 15.00, 41.90, 16.20,
    41.10, 16.90, 39.80, 18.40, 40.40, 16.90, 39.00, 17.10,
    38.00, 15.70, 40.00, 15.60, 40.60, 14.30, 41.20, 13.00,
    41.45, 12.63, 41.73, 12.28, 42.09, 11.79, 42.42, 11.15,
    42.93, 10.53, 43.55, 10.30, 44.04, 10.03, 44.07, 9.85,
    44.34, 9.23, 44.41, 8.93, 44.30, 8.48, 43.89, 8.03,
    43.78, 7.53, 44.50, 6.80, 46.00, 5.80, 48.00, 6.50,
    49.50, 4.50, 50.60, 2.80, 51.00, 2.40,
  ],
  // Péninsule ibérique
  <double>[
    43.38, -1.79, 43.32, -2.00, 43.43, -2.90, 43.42, -3.80,
    43.42, -4.80, 43.56, -5.70, 43.56, -6.50, 43.55, -7.05,
    43.77, -7.85, 43.30, -8.60, 42.90, -9.30, 40.00, -8.90,
    38.70, -9.50, 37.00, -9.00, 37.00, -7.40, 36.00, -5.60,
    36.70, -4.40, 36.70, -2.20, 37.60, -0.70, 38.70, 0.20,
    39.45, -0.35, 40.50, 0.50, 40.75, 0.85, 41.10, 1.25,
    41.35, 2.15, 41.70, 2.90, 41.95, 3.21, 42.25, 3.20,
    42.44, 3.17, 42.70, 2.50, 43.00, 0.50, 43.25, -1.40,
  ],
  // Grande-Bretagne
  <double>[
    50.07, -5.71, 49.96, -5.20, 50.33, -4.75, 50.33, -4.15,
    50.22, -3.64, 50.62, -3.40, 50.72, -2.95, 50.52, -2.45,
    50.60, -1.95, 50.72, -1.80, 50.75, -1.30, 50.83, -0.80,
    50.81, -0.25, 50.74, 0.25, 50.91, 0.97, 51.13, 1.35,
    51.38, 1.44, 51.45, 0.70, 51.80, 1.00, 52.50, 1.75,
    53.00, 1.70, 54.50, -0.50, 55.80, -2.00, 57.50, -1.90,
    58.60, -3.10, 58.60, -5.00, 56.00, -6.00, 55.00, -5.00,
    54.90, -3.40, 54.00, -3.00, 53.30, -3.20, 53.30, -4.60,
    52.80, -4.70, 52.10, -4.70, 51.70, -5.10, 51.55, -4.00,
    51.45, -3.20, 51.60, -2.65, 51.45, -2.70, 51.20, -3.10,
    51.20, -4.20, 50.80, -4.55,
  ],
  // Irlande
  <double>[
    52.20, -6.40, 53.30, -6.10, 54.20, -5.50, 55.30, -6.30,
    55.30, -8.00, 54.30, -10.00, 51.60, -10.20, 51.60, -8.50,
    52.20, -7.00,
  ],
  // Sardaigne
  <double>[
    41.25, 9.20, 40.90, 9.70, 39.90, 9.70, 39.10, 9.55,
    38.90, 8.65, 39.90, 8.40, 40.60, 8.20, 40.95, 8.20,
    40.90, 8.70,
  ],
];

const List<double> _kMapFrance = <double>[
  47.503, 7.130, 47.493, 6.983, 47.454, 7.002, 47.433, 6.941, 47.352, 6.879, 47.373, 7.016, 47.335, 7.057, 47.324, 7.010,
  47.296, 6.997, 47.287, 6.941, 47.243, 6.955, 47.171, 6.841, 47.157, 6.850, 47.082, 6.703, 47.067, 6.692, 47.051, 6.719,
  46.992, 6.617, 46.974, 6.497, 46.929, 6.433, 46.890, 6.465, 46.812, 6.431, 46.774, 6.452, 46.578, 6.112, 46.545, 6.156,
  46.466, 6.073, 46.416, 6.064, 46.366, 6.170, 46.285, 6.102, 46.251, 6.124, 46.215, 5.975, 46.197, 5.964, 46.183, 5.995,
  46.132, 5.956, 46.151, 6.052, 46.142, 6.136, 46.225, 6.294, 46.256, 6.310, 46.247, 6.267, 46.278, 6.238, 46.367, 6.305,
  46.370, 6.345, 46.340, 6.389, 46.405, 6.513, 46.394, 6.805, 46.350, 6.772, 46.280, 6.864, 46.204, 6.804, 46.139, 6.797,
  46.124, 6.900, 46.048, 6.876, 46.063, 6.938, 45.997, 7.010, 45.922, 7.045, 45.847, 6.941, 45.849, 6.879, 45.824, 6.867,
  45.836, 6.819, 45.725, 6.808, 45.686, 6.856, 45.681, 6.903, 45.652, 6.915, 45.640, 7.001, 45.587, 6.978, 45.504, 7.000,
  45.495, 7.055, 45.473, 7.048, 45.468, 7.103, 45.433, 7.114, 45.403, 7.186, 45.327, 7.111, 45.256, 7.138, 45.213, 7.080,
  45.226, 7.047, 45.208, 6.966, 45.171, 6.947, 45.167, 6.892, 45.137, 6.892, 45.127, 6.848, 45.160, 6.768, 45.137, 6.740,
  45.140, 6.680, 45.104, 6.627, 45.020, 6.674, 45.014, 6.745, 44.906, 6.751, 44.851, 6.863, 44.845, 6.913, 44.864, 6.931,
  44.823, 7.024, 44.790, 6.999, 44.681, 7.077, 44.678, 6.963, 44.654, 6.948, 44.620, 6.968, 44.559, 6.915, 44.529, 6.853,
  44.481, 6.877, 44.430, 6.948, 44.421, 6.893, 44.361, 6.887, 44.280, 6.996, 44.235, 7.009, 44.201, 7.186, 44.141, 7.281,
  44.145, 7.345, 44.116, 7.358, 44.112, 7.425, 44.130, 7.430, 44.150, 7.620, 44.177, 7.637, 44.174, 7.685, 44.131, 7.667,
  44.061, 7.714, 44.028, 7.662, 43.974, 7.652, 43.947, 7.569, 43.900, 7.562, 43.872, 7.498, 43.784, 7.529, 43.749, 7.487,
  43.758, 7.453, 43.719, 7.406, 43.712, 7.338, 43.675, 7.331, 43.707, 7.315, 43.685, 7.304, 43.698, 7.284, 43.688, 7.241,
  43.647, 7.212, 43.653, 7.157, 43.587, 7.122, 43.545, 7.136, 43.571, 7.096, 43.535, 7.038, 43.551, 7.017, 43.542, 6.963,
  43.450, 6.924, 43.428, 6.892, 43.433, 6.860, 43.412, 6.856, 43.418, 6.745, 43.347, 6.717, 43.277, 6.584, 43.262, 6.593,
  43.278, 6.676, 43.266, 6.698, 43.241, 6.664, 43.200, 6.681, 43.187, 6.643, 43.168, 6.647, 43.159, 6.618, 43.189, 6.562,
  43.151, 6.497, 43.144, 6.384, 43.086, 6.364, 43.121, 6.275, 43.116, 6.201, 43.080, 6.155, 43.037, 6.152, 43.033, 6.173,
  43.026, 6.149, 43.035, 6.091, 43.048, 6.132, 43.084, 6.114, 43.078, 6.022, 43.104, 6.005, 43.102, 5.926, 43.124, 5.921,
  43.105, 5.881, 43.068, 5.947, 43.078, 5.890, 43.048, 5.859, 43.049, 5.829, 43.069, 5.792, 43.115, 5.808, 43.116, 5.767,
  43.139, 5.771, 43.144, 5.695, 43.180, 5.687, 43.187, 5.624, 43.160, 5.604, 43.214, 5.536, 43.197, 5.500, 43.213, 5.342,
  43.255, 5.376, 43.282, 5.345, 43.294, 5.373, 43.360, 5.314, 43.329, 5.229, 43.325, 5.050, 43.425, 4.970, 43.431, 4.919,
  43.404, 4.894, 43.430, 4.903, 43.419, 4.882, 43.454, 4.861, 43.411, 4.877, 43.424, 4.824, 43.401, 4.861, 43.395, 4.839,
  43.390, 4.872, 43.376, 4.829, 43.356, 4.883, 43.380, 4.918, 43.333, 4.855, 43.346, 4.659, 43.374, 4.561, 43.410, 4.593,
  43.446, 4.555, 43.468, 4.184, 43.494, 4.123, 43.547, 4.122, 43.552, 4.007, 43.507, 3.886, 43.401, 3.726, 43.383, 3.643,
  43.272, 3.510, 43.289, 3.409, 43.242, 3.287, 43.089, 3.107, 42.959, 3.043, 42.917, 3.061, 42.704, 3.024, 42.544, 3.052,
  42.515, 3.141, 42.487, 3.128, 42.436, 3.174, 42.425, 3.086, 42.474, 3.040, 42.465, 2.967, 42.482, 2.947, 42.456, 2.918,
  42.459, 2.840, 42.412, 2.777, 42.424, 2.733, 42.405, 2.674, 42.386, 2.651, 42.342, 2.675, 42.358, 2.571, 42.333, 2.533,
  42.341, 2.481, 42.393, 2.432, 42.438, 2.257, 42.416, 2.202, 42.421, 2.151, 42.362, 2.085, 42.347, 2.015, 42.382, 1.965,
  42.454, 1.937, 42.448, 1.891, 42.486, 1.824, 42.493, 1.731, 42.549, 1.735, 42.574, 1.787, 42.590, 1.726, 42.617, 1.736,
  42.653, 1.494, 42.611, 1.474, 42.603, 1.438, 42.719, 1.357, 42.728, 1.229, 42.709, 1.166, 42.788, 1.079, 42.787, 0.986,
  42.806, 0.960, 42.789, 0.926, 42.826, 0.858, 42.861, 0.708, 42.839, 0.659, 42.805, 0.671, 42.784, 0.645, 42.775, 0.667,
  42.755, 0.642, 42.723, 0.680, 42.689, 0.668, 42.706, 0.597, 42.691, 0.423, 42.724, 0.360, 42.673, 0.295, 42.716, 0.260,
  42.737, 0.176, 42.685, -0.017, 42.721, -0.107, 42.798, -0.161, 42.787, -0.189, 42.849, -0.313, 42.799, -0.395, 42.796, -0.443,
  42.827, -0.505, 42.781, -0.567, 42.833, -0.604, 42.884, -0.678, 42.896, -0.732, 42.968, -0.753, 42.953, -0.944, 43.024, -1.115,
  43.008, -1.142, 43.035, -1.164, 43.055, -1.230, 43.043, -1.263, 43.069, -1.309, 43.119, -1.270, 43.094, -1.345, 43.028, -1.354,
  43.046, -1.441, 43.087, -1.473, 43.128, -1.415, 43.190, -1.382, 43.259, -1.389, 43.295, -1.535, 43.288, -1.565, 43.250, -1.577,
  43.252, -1.609, 43.306, -1.624, 43.315, -1.669, 43.296, -1.730, 43.378, -1.789, 43.388, -1.670, 43.430, -1.605, 43.646, -1.447,
  44.171, -1.306, 44.547, -1.259, 44.661, -1.192, 44.659, -1.142, 44.640, -1.149, 44.648, -1.004, 44.678, -1.019, 44.696, -1.069,
  44.692, -1.037, 44.706, -1.051, 44.776, -1.168, 44.693, -1.233, 44.623, -1.245, 44.632, -1.262, 45.476, -1.156, 45.562, -1.091,
  45.581, -0.989, 45.623, -1.022, 45.697, -1.209, 45.689, -1.230, 45.674, -1.196, 45.675, -1.228, 45.706, -1.237, 45.782, -1.243,
  45.803, -1.134, 45.856, -1.170, 45.859, -1.114, 45.914, -1.074, 45.944, -1.100, 45.950, -1.064, 46.003, -1.121, 45.994, -1.063,
  46.034, -1.056, 46.094, -1.101, 46.106, -1.143, 46.127, -1.128, 46.138, -1.173, 46.155, -1.161, 46.157, -1.242, 46.213, -1.199,
  46.261, -1.111, 46.292, -1.115, 46.324, -1.163, 46.316, -1.203, 46.267, -1.207, 46.324, -1.296, 46.289, -1.272, 46.289, -1.294,
  46.343, -1.343, 46.342, -1.466, 46.404, -1.515, 46.420, -1.648, 46.493, -1.777, 46.493, -1.812, 46.610, -1.857, 46.693, -1.943,
  46.819, -2.142, 46.890, -2.155, 46.896, -2.113, 47.010, -2.029, 47.029, -1.980, 47.114, -2.103, 47.132, -2.247, 47.166, -2.167,
  47.268, -2.170, 47.281, -2.187, 47.233, -2.298, 47.279, -2.375, 47.276, -2.420, 47.258, -2.432, 47.291, -2.546, 47.300, -2.512,
  47.329, -2.503, 47.376, -2.558, 47.421, -2.468, 47.416, -2.432, 47.424, -2.459, 47.447, -2.455, 47.448, -2.493, 47.493, -2.501,
  47.495, -2.421, 47.528, -2.534, 47.505, -2.632, 47.527, -2.609, 47.522, -2.576, 47.559, -2.574, 47.531, -2.604, 47.568, -2.611,
  47.531, -2.626, 47.549, -2.664, 47.533, -2.667, 47.525, -2.621, 47.519, -2.664, 47.492, -2.675, 47.506, -2.725, 47.484, -2.794,
  47.548, -2.920, 47.564, -2.879, 47.537, -2.853, 47.550, -2.827, 47.536, -2.824, 47.557, -2.824, 47.537, -2.800, 47.553, -2.788,
  47.536, -2.768, 47.542, -2.731, 47.587, -2.719, 47.577, -2.707, 47.605, -2.684, 47.648, -2.711, 47.593, -2.711, 47.619, -2.778,
  47.613, -2.734, 47.638, -2.755, 47.628, -2.778, 47.645, -2.794, 47.621, -2.783, 47.622, -2.863, 47.574, -2.890, 47.586, -2.926,
  47.603, -2.918, 47.586, -2.937, 47.626, -2.936, 47.659, -2.978, 47.612, -2.954, 47.588, -2.970, 47.555, -2.929, 47.559, -2.976,
  47.591, -2.994, 47.567, -2.989, 47.592, -3.025, 47.567, -3.019, 47.587, -3.045, 47.564, -3.095, 47.597, -3.129, 47.522, -3.130,
  47.469, -3.084, 47.484, -3.146, 47.580, -3.140, 47.643, -3.211, 47.670, -3.209, 47.702, -3.132, 47.697, -3.169, 47.716, -3.149,
  47.704, -3.131, 47.724, -3.106, 47.719, -3.153, 47.752, -3.147, 47.729, -3.160, 47.745, -3.201, 47.705, -3.166, 47.696, -3.216,
  47.645, -3.215, 47.689, -3.300, 47.686, -3.358, 47.702, -3.325, 47.690, -3.278, 47.710, -3.365, 47.794, -3.278, 47.742, -3.344,
  47.828, -3.389, 47.732, -3.356, 47.702, -3.387, 47.695, -3.453, 47.765, -3.529, 47.863, -3.542, 47.799, -3.521, 47.763, -3.539,
  47.775, -3.646, 47.789, -3.644, 47.777, -3.681, 47.803, -3.723, 47.828, -3.641, 47.831, -3.696, 47.803, -3.733, 47.847, -3.752,
  47.797, -3.742, 47.790, -3.856, 47.836, -3.902, 47.859, -3.881, 47.850, -3.909, 47.910, -3.977, 47.854, -3.977, 47.845, -4.040,
  47.862, -4.088, 47.852, -4.047, 47.877, -4.079, 47.862, -4.099, 47.909, -4.145, 47.942, -4.109, 47.937, -4.078, 47.952, -4.084,
  47.943, -4.109, 47.967, -4.095, 47.983, -4.117, 47.936, -4.111, 47.926, -4.141, 47.897, -4.146, 47.907, -4.176, 47.862, -4.113,
  47.839, -4.170, 47.879, -4.179, 47.859, -4.198, 47.866, -4.216, 47.832, -4.159, 47.800, -4.183, 47.812, -4.217, 47.792, -4.219,
  47.798, -4.374, 47.820, -4.381, 47.840, -4.346, 47.921, -4.384, 47.981, -4.451, 48.012, -4.537, 48.035, -4.531, 48.038, -4.488,
  48.038, -4.540, 48.000, -4.565, 48.029, -4.633, 48.041, -4.741, 48.044, -4.708, 48.064, -4.714, 48.107, -4.416, 48.089, -4.304,
  48.154, -4.273, 48.204, -4.316, 48.239, -4.464, 48.230, -4.502, 48.168, -4.554, 48.231, -4.572, 48.249, -4.543, 48.253, -4.623,
  48.281, -4.629, 48.282, -4.570, 48.319, -4.583, 48.342, -4.534, 48.306, -4.560, 48.284, -4.536, 48.311, -4.499, 48.281, -4.503,
  48.293, -4.419, 48.275, -4.385, 48.296, -4.272, 48.274, -4.289, 48.257, -4.266, 48.245, -4.114, 48.218, -4.117, 48.256, -4.097,
  48.249, -4.204, 48.278, -4.279, 48.295, -4.187, 48.312, -4.282, 48.327, -4.249, 48.313, -4.333, 48.358, -4.265, 48.339, -4.330,
  48.362, -4.318, 48.355, -4.347, 48.325, -4.378, 48.324, -4.415, 48.342, -4.397, 48.327, -4.457, 48.381, -4.408, 48.445, -4.270,
  48.390, -4.402, 48.397, -4.431, 48.338, -4.609, 48.356, -4.681, 48.331, -4.711, 48.330, -4.774, 48.359, -4.781, 48.366, -4.746,
  48.361, -4.786, 48.378, -4.761, 48.415, -4.795, 48.467, -4.765, 48.476, -4.720, 48.470, -4.759, 48.489, -4.776, 48.544, -4.753,
  48.579, -4.628, 48.555, -4.591, 48.546, -4.505, 48.578, -4.612, 48.608, -4.598, 48.593, -4.595, 48.598, -4.544, 48.573, -4.478,
  48.609, -4.568, 48.636, -4.544, 48.621, -4.501, 48.636, -4.399, 48.655, -4.437, 48.677, -4.330, 48.662, -4.294, 48.646, -4.318,
  48.633, -4.297, 48.650, -4.274, 48.652, -4.196, 48.658, -4.222, 48.683, -4.193, 48.697, -4.129, 48.693, -4.081, 48.671, -4.057,
  48.701, -4.057, 48.726, -4.007, 48.712, -4.001, 48.722, -3.965, 48.601, -3.939, 48.650, -3.951, 48.676, -3.922, 48.671, -3.891,
  48.657, -3.905, 48.607, -3.852, 48.627, -3.846, 48.629, -3.817, 48.629, -3.845, 48.671, -3.864, 48.660, -3.846, 48.689, -3.854,
  48.718, -3.821, 48.687, -3.680, 48.696, -3.643, 48.659, -3.659, 48.686, -3.624, 48.670, -3.610, 48.675, -3.573, 48.719, -3.584,
  48.747, -3.550, 48.757, -3.585, 48.777, -3.586, 48.839, -3.504, 48.824, -3.503, 48.838, -3.481, 48.817, -3.460, 48.820, -3.428,
  48.798, -3.441, 48.801, -3.398, 48.838, -3.322, 48.834, -3.264, 48.870, -3.224, 48.835, -3.203, 48.789, -3.237, 48.784, -3.220,
  48.844, -3.183, 48.882, -3.074, 48.867, -3.101, 48.858, -3.076, 48.832, -3.098, 48.831, -3.072, 48.760, -3.123, 48.820, -3.073,
  48.820, -3.009, 48.799, -3.005, 48.786, -3.046, 48.755, -2.928, 48.721, -2.945, 48.655, -2.827, 48.597, -2.824, 48.556, -2.714,
  48.531, -2.721, 48.492, -2.682, 48.532, -2.682, 48.526, -2.630, 48.600, -2.553, 48.623, -2.473, 48.645, -2.488, 48.653, -2.438,
  48.633, -2.417, 48.689, -2.318, 48.664, -2.285, 48.620, -2.336, 48.610, -2.315, 48.646, -2.247, 48.573, -2.213, 48.609, -2.195,
  48.576, -2.177, 48.619, -2.149, 48.604, -2.124, 48.635, -2.151, 48.638, -2.047, 48.544, -1.974, 48.492, -2.002, 48.526, -1.965,
  48.519, -1.948, 48.585, -1.987, 48.579, -1.954, 48.600, -2.013, 48.650, -2.029, 48.665, -1.989, 48.684, -1.988, 48.684, -1.938,
  48.691, -1.959, 48.702, -1.937, 48.690, -1.905, 48.712, -1.845, 48.680, -1.836, 48.638, -1.869, 48.614, -1.841, 48.602, -1.768,
  48.631, -1.544, 48.613, -1.512, 48.644, -1.425, 48.631, -1.352, 48.656, -1.400, 48.690, -1.376, 48.655, -1.446, 48.744, -1.571,
  48.822, -1.574, 48.834, -1.614, 48.854, -1.582, 48.932, -1.557, 48.896, -1.550, 49.027, -1.557, 49.020, -1.506, 49.037, -1.560,
  49.000, -1.576, 49.037, -1.599, 49.106, -1.609, 49.132, -1.581, 49.219, -1.614, 49.222, -1.569, 49.238, -1.615, 49.210, -1.626,
  49.280, -1.678, 49.282, -1.657, 49.325, -1.711, 49.332, -1.675, 49.325, -1.719, 49.375, -1.787, 49.373, -1.759, 49.372, -1.809,
  49.504, -1.848, 49.526, -1.887, 49.576, -1.839, 49.622, -1.846, 49.657, -1.872, 49.675, -1.947, 49.726, -1.942, 49.706, -1.883,
  49.718, -1.852, 49.690, -1.823, 49.658, -1.615, 49.643, -1.615, 49.661, -1.600, 49.669, -1.487, 49.697, -1.473, 49.695, -1.266,
  49.606, -1.229, 49.613, -1.254, 49.571, -1.272, 49.583, -1.296, 49.542, -1.307, 49.413, -1.171, 49.365, -1.178, 49.354, -1.136,
  49.390, -1.073, 49.396, -0.947, 49.349, -0.755, 49.333, -0.397, 49.282, -0.226, 49.298, -0.087, 49.403, 0.130, 49.434, 0.341,
  49.450, 0.339, 49.463, 0.121, 49.510, 0.067, 49.686, 0.164, 49.714, 0.206, 49.747, 0.337, 49.853, 0.584, 49.876, 0.791,
  49.920, 0.959, 49.917, 1.029, 49.968, 1.195, 50.100, 1.443, 50.184, 1.492, 50.215, 1.548, 50.185, 1.596, 50.181, 1.682,
  50.214, 1.663, 50.214, 1.623, 50.256, 1.592, 50.259, 1.551, 50.279, 1.538, 50.361, 1.556, 50.366, 1.624, 50.352, 1.642,
  50.398, 1.556, 50.535, 1.583, 50.508, 1.659, 50.572, 1.577, 50.724, 1.562, 50.722, 1.603, 50.768, 1.606, 50.871, 1.582,
  50.879, 1.642, 50.955, 1.781, 51.008, 2.078, 50.990, 2.122, 51.004, 2.108, 51.034, 2.150, 51.007, 2.180, 51.036, 2.196,
  51.044, 2.171, 51.032, 2.214, 51.061, 2.350, 51.050, 2.395, 51.089, 2.546, 51.004, 2.574, 50.946, 2.633, 50.919, 2.590,
  50.849, 2.599, 50.813, 2.635, 50.810, 2.724, 50.726, 2.790, 50.723, 2.848, 50.692, 2.906, 50.751, 2.950, 50.790, 3.151,
  50.712, 3.205, 50.701, 3.261, 50.659, 3.240, 50.526, 3.289, 50.491, 3.376, 50.507, 3.450, 50.534, 3.474, 50.523, 3.520,
  50.487, 3.501, 50.497, 3.608, 50.456, 3.662, 50.369, 3.657, 50.303, 3.710, 50.351, 3.747, 50.353, 3.847, 50.327, 3.900,
  50.359, 4.024, 50.310, 4.079, 50.304, 4.117, 50.257, 4.135, 50.260, 4.168, 50.289, 4.163, 50.273, 4.208, 50.252, 4.221,
  50.213, 4.152, 50.164, 4.156, 50.135, 4.127, 50.135, 4.197, 50.073, 4.231, 50.019, 4.136, 49.995, 4.163, 49.979, 4.141,
  49.955, 4.196, 49.970, 4.309, 49.938, 4.447, 49.984, 4.582, 49.996, 4.694, 50.085, 4.693, 50.169, 4.825, 50.138, 4.897,
  50.119, 4.867, 50.088, 4.872, 50.101, 4.851, 50.066, 4.819, 50.040, 4.841, 49.970, 4.790, 49.909, 4.890, 49.865, 4.851,
  49.819, 4.877, 49.794, 4.851, 49.801, 4.995, 49.780, 5.014, 49.764, 5.093, 49.693, 5.166, 49.695, 5.271, 49.655, 5.332,
  49.612, 5.312, 49.631, 5.352, 49.596, 5.429, 49.499, 5.465, 49.529, 5.556, 49.506, 5.611, 49.550, 5.643, 49.539, 5.747,
  49.563, 5.771, 49.542, 5.837, 49.501, 5.864, 49.500, 5.943, 49.491, 5.972, 49.453, 5.979, 49.448, 6.042, 49.466, 6.058,
  49.453, 6.101, 49.504, 6.155, 49.515, 6.241, 49.467, 6.334, 49.477, 6.428, 49.432, 6.542, 49.401, 6.541, 49.366, 6.602,
  49.347, 6.566, 49.280, 6.670, 49.257, 6.662, 49.250, 6.690, 49.215, 6.696, 49.219, 6.723, 49.189, 6.711, 49.164, 6.739,
  49.151, 6.835, 49.179, 6.862, 49.213, 6.838, 49.224, 6.925, 49.191, 7.035, 49.113, 7.054, 49.156, 7.101, 49.121, 7.159,
  49.130, 7.245, 49.115, 7.294, 49.143, 7.324, 49.145, 7.363, 49.172, 7.366, 49.184, 7.445, 49.164, 7.436, 49.170, 7.494,
  49.137, 7.490, 49.097, 7.529, 49.074, 7.629, 49.054, 7.635, 49.045, 7.758, 49.066, 7.795, 49.033, 7.866, 49.058, 7.934,
  48.989, 8.091, 48.975, 8.225, 48.898, 8.143, 48.806, 8.092, 48.758, 7.972, 48.721, 7.963, 48.641, 7.840, 48.585, 7.800,
  48.514, 7.805, 48.490, 7.768, 48.399, 7.734, 48.328, 7.745, 48.302, 7.693, 48.221, 7.666, 48.120, 7.577, 48.034, 7.569,
  47.972, 7.622, 47.880, 7.557, 47.779, 7.530, 47.730, 7.548, 47.697, 7.512, 47.605, 7.591, 47.576, 7.585, 47.540, 7.500,
  47.527, 7.531, 47.521, 7.498, 47.497, 7.511, 47.482, 7.487, 47.496, 7.432, 47.480, 7.421, 47.471, 7.456, 47.432, 7.386,
  47.442, 7.331, 47.420, 7.246, 47.439, 7.233, 47.443, 7.171, 47.494, 7.201, 47.502, 7.138,
];

const List<double> _kMapCorsica = <double>[
  41.859, 9.402, 41.646, 9.385, 41.638, 9.349, 41.617, 9.355, 41.628, 9.308, 41.597, 9.281, 41.591, 9.368, 41.531, 9.274,
  41.484, 9.288, 41.442, 9.224, 41.405, 9.220, 41.428, 9.265, 41.367, 9.220, 41.366, 9.180, 41.400, 9.133, 41.394, 9.094,
  41.441, 9.122, 41.445, 9.070, 41.477, 9.080, 41.457, 9.042, 41.485, 8.996, 41.474, 8.984, 41.489, 8.920, 41.524, 8.878,
  41.520, 8.841, 41.547, 8.853, 41.557, 8.789, 41.633, 8.794, 41.647, 8.872, 41.691, 8.914, 41.714, 8.813, 41.699, 8.783,
  41.741, 8.775, 41.722, 8.707, 41.739, 8.705, 41.740, 8.659, 41.774, 8.728, 41.801, 8.711, 41.811, 8.771, 41.831, 8.785,
  41.845, 8.751, 41.850, 8.788, 41.884, 8.779, 41.893, 8.803, 41.933, 8.752, 41.908, 8.719, 41.895, 8.607, 41.935, 8.623,
  41.964, 8.592, 41.968, 8.648, 42.012, 8.660, 42.049, 8.747, 42.112, 8.700, 42.101, 8.659, 42.135, 8.612, 42.129, 8.580,
  42.152, 8.585, 42.146, 8.559, 42.168, 8.593, 42.172, 8.561, 42.179, 8.585, 42.206, 8.581, 42.237, 8.540, 42.268, 8.693,
  42.302, 8.660, 42.309, 8.602, 42.332, 8.628, 42.350, 8.615, 42.333, 8.554, 42.375, 8.545, 42.386, 8.608, 42.416, 8.606,
  42.417, 8.657, 42.442, 8.648, 42.470, 8.680, 42.479, 8.650, 42.516, 8.667, 42.525, 8.720, 42.584, 8.725, 42.562, 8.727,
  42.571, 8.756, 42.557, 8.781, 42.603, 8.803, 42.608, 8.867, 42.645, 8.931, 42.641, 9.015, 42.660, 9.059, 42.695, 9.057,
  42.732, 9.125, 42.736, 9.221, 42.678, 9.301, 42.736, 9.345, 42.798, 9.342, 42.834, 9.310, 42.866, 9.340, 42.900, 9.322,
  42.925, 9.361, 42.993, 9.340, 43.007, 9.358, 43.011, 9.423, 42.986, 9.464, 42.806, 9.493, 42.674, 9.446, 42.548, 9.533,
  42.372, 9.532, 42.282, 9.560, 42.104, 9.550, 41.961, 9.417, 41.860, 9.402,
];

// Îles principales (Ouessant, Belle-Île, Groix, Noirmoutier, Yeu, Ré, Oléron, îles d'Hyères…).
const List<List<double>> _kMapIslands = <List<double>>[
  <double>[
    46.709, -2.305, 46.688, -2.284, 46.696, -2.312, 46.687, -2.331, 46.699, -2.379, 46.716, -2.399, 46.726, -2.400, 46.734, -2.374,
    46.711, -2.306,
  ],
  <double>[
    46.951, -2.198, 46.965, -2.223, 46.959, -2.262, 46.991, -2.302, 47.011, -2.292, 47.025, -2.308, 47.028, -2.254, 47.017, -2.226,
    46.992, -2.219, 46.996, -2.240, 46.974, -2.232, 46.955, -2.168, 46.938, -2.148, 46.894, -2.149, 46.946, -2.191,
  ],
  <double>[
    48.836, -3.002, 48.850, -3.014, 48.852, -2.999, 48.859, -3.012, 48.863, -2.985, 48.837, -3.001,
  ],
  <double>[
    48.436, -5.103, 48.439, -5.117, 48.450, -5.092, 48.456, -5.099, 48.448, -5.140, 48.472, -5.107, 48.482, -5.066, 48.476, -5.050,
    48.467, -5.059, 48.461, -5.035, 48.439, -5.101,
  ],
  <double>[
    47.620, -3.422, 47.629, -3.439, 47.620, -3.463, 47.647, -3.515, 47.653, -3.494, 47.643, -3.430, 47.632, -3.415, 47.622, -3.421,
  ],
  <double>[
    47.324, -3.235, 47.352, -3.264, 47.388, -3.247, 47.380, -3.220, 47.371, -3.219, 47.365, -3.157, 47.329, -3.139, 47.312, -3.058,
    47.286, -3.076, 47.278, -3.092, 47.290, -3.121, 47.286, -3.140, 47.302, -3.168, 47.292, -3.218, 47.313, -3.248, 47.325, -3.238,
  ],
  <double>[
    47.373, -2.948, 47.393, -2.994, 47.402, -2.990, 47.393, -2.968, 47.395, -2.939, 47.380, -2.950,
  ],
  <double>[
    47.560, -2.860, 47.601, -2.854, 47.607, -2.839, 47.594, -2.841, 47.589, -2.824, 47.590, -2.847, 47.561, -2.858,
  ],
  <double>[
    46.210, -1.481, 46.229, -1.458, 46.230, -1.413, 46.210, -1.439, 46.203, -1.404, 46.208, -1.365, 46.187, -1.321, 46.187, -1.293,
    46.163, -1.280, 46.164, -1.255, 46.144, -1.280, 46.155, -1.353, 46.202, -1.462, 46.194, -1.504, 46.202, -1.534, 46.244, -1.563,
    46.258, -1.501, 46.233, -1.475, 46.232, -1.514, 46.223, -1.513, 46.205, -1.494, 46.202, -1.484, 46.210, -1.483,
  ],
  <double>[
    45.846, -1.250, 45.882, -1.270, 45.952, -1.386, 45.977, -1.396, 46.000, -1.388, 46.047, -1.413, 46.039, -1.370, 45.994, -1.315,
    45.984, -1.238, 45.927, -1.234, 45.887, -1.187, 45.850, -1.208, 45.829, -1.195, 45.804, -1.226, 45.808, -1.239, 45.840, -1.249,
  ],
  <double>[
    43.277, 5.306, 43.261, 5.288, 43.276, 5.304, 43.280, 5.292, 43.286, 5.324, 43.277, 5.304,
  ],
  <double>[
    43.016, 6.435, 43.047, 6.473, 43.054, 6.505, 43.047, 6.511, 43.043, 6.488, 43.017, 6.471, 43.017, 6.450, 43.004, 6.438,
    43.015, 6.434,
  ],
  <double>[
    42.993, 6.397, 42.996, 6.374, 43.003, 6.372, 43.019, 6.409, 43.012, 6.420, 42.994, 6.398,
  ],
  <double>[
    43.020, 6.244, 43.000, 6.251, 42.982, 6.206, 42.999, 6.161, 43.009, 6.180, 43.003, 6.212, 43.023, 6.242,
  ],
];
// Contours d'Outre-mer (IGN via france-geojson ; Natural Earth pour la
// Nouvelle-Calédonie) : latitude, longitude, à plat.
const List<List<double>> _kMapGuadeloupe = <List<double>>[
  <double>[
    16.268, -61.806, 16.273, -61.810, 16.279, -61.802, 16.301, -61.802, 16.307, -61.795, 16.314, -61.802,
    16.322, -61.789, 16.333, -61.789, 16.343, -61.778, 16.350, -61.776, 16.356, -61.759, 16.354, -61.750,
    16.362, -61.743, 16.357, -61.735, 16.358, -61.729, 16.344, -61.716, 16.337, -61.714, 16.335, -61.694,
    16.330, -61.687, 16.325, -61.685, 16.328, -61.679, 16.325, -61.673, 16.318, -61.671, 16.321, -61.650,
    16.316, -61.641, 16.313, -61.645, 16.309, -61.643, 16.309, -61.637, 16.302, -61.626, 16.303, -61.602,
    16.283, -61.614, 16.283, -61.621, 16.288, -61.617, 16.292, -61.621, 16.287, -61.619, 16.281, -61.627,
    16.275, -61.624, 16.279, -61.612, 16.268, -61.614, 16.270, -61.606, 16.282, -61.599, 16.275, -61.597,
    16.269, -61.601, 16.266, -61.595, 16.270, -61.584, 16.284, -61.580, 16.282, -61.570, 16.287, -61.565,
    16.283, -61.562, 16.286, -61.559, 16.282, -61.553, 16.277, -61.556, 16.280, -61.560, 16.276, -61.561,
    16.273, -61.555, 16.277, -61.555, 16.278, -61.550, 16.256, -61.547, 16.250, -61.553, 16.242, -61.548,
    16.236, -61.551, 16.232, -61.549, 16.231, -61.542, 16.228, -61.547, 16.225, -61.545, 16.223, -61.548,
    16.225, -61.553, 16.235, -61.559, 16.232, -61.564, 16.236, -61.567, 16.237, -61.580, 16.233, -61.584,
    16.218, -61.588, 16.205, -61.583, 16.193, -61.590, 16.181, -61.586, 16.179, -61.580, 16.173, -61.580,
    16.168, -61.585, 16.156, -61.582, 16.150, -61.574, 16.143, -61.578, 16.137, -61.573, 16.134, -61.563,
    16.130, -61.561, 16.117, -61.570, 16.111, -61.569, 16.108, -61.563, 16.102, -61.561, 16.063, -61.561,
    16.055, -61.555, 16.043, -61.564, 16.034, -61.565, 16.022, -61.573, 15.991, -61.612, 15.982, -61.614,
    15.977, -61.620, 15.972, -61.619, 15.972, -61.627, 15.966, -61.635, 15.970, -61.649, 15.960, -61.659,
    15.964, -61.663, 15.962, -61.669, 15.951, -61.680, 15.947, -61.700, 15.948, -61.707, 15.971, -61.710,
    15.983, -61.715, 15.988, -61.726, 16.009, -61.746, 16.034, -61.751, 16.059, -61.770, 16.086, -61.769,
    16.089, -61.767, 16.091, -61.773, 16.095, -61.770, 16.104, -61.775, 16.125, -61.774, 16.131, -61.770,
    16.136, -61.772, 16.140, -61.780, 16.149, -61.775, 16.171, -61.776, 16.176, -61.784, 16.188, -61.782,
    16.195, -61.788, 16.214, -61.782, 16.227, -61.786, 16.243, -61.802, 16.268, -61.806,
  ],
  <double>[
    16.218, -61.530, 16.222, -61.532, 16.217, -61.526, 16.221, -61.523, 16.220, -61.529, 16.223, -61.527,
    16.225, -61.533, 16.227, -61.530, 16.229, -61.534, 16.234, -61.533, 16.237, -61.540, 16.244, -61.541,
    16.252, -61.550, 16.254, -61.547, 16.280, -61.547, 16.288, -61.554, 16.287, -61.551, 16.292, -61.546,
    16.290, -61.541, 16.301, -61.547, 16.306, -61.537, 16.316, -61.534, 16.331, -61.536, 16.337, -61.528,
    16.339, -61.530, 16.345, -61.523, 16.342, -61.508, 16.345, -61.504, 16.350, -61.506, 16.354, -61.494,
    16.355, -61.500, 16.361, -61.496, 16.364, -61.501, 16.370, -61.496, 16.377, -61.495, 16.382, -61.498,
    16.389, -61.506, 16.386, -61.509, 16.393, -61.524, 16.400, -61.529, 16.424, -61.533, 16.437, -61.538,
    16.438, -61.541, 16.455, -61.535, 16.471, -61.518, 16.474, -61.508, 16.484, -61.504, 16.491, -61.486,
    16.511, -61.473, 16.510, -61.467, 16.514, -61.465, 16.507, -61.467, 16.505, -61.461, 16.499, -61.461,
    16.498, -61.452, 16.500, -61.444, 16.489, -61.441, 16.491, -61.439, 16.488, -61.434, 16.476, -61.425,
    16.476, -61.420, 16.467, -61.410, 16.448, -61.407, 16.445, -61.403, 16.430, -61.398, 16.411, -61.400,
    16.407, -61.405, 16.385, -61.405, 16.360, -61.393, 16.341, -61.376, 16.339, -61.368, 16.335, -61.369,
    16.338, -61.365, 16.334, -61.352, 16.336, -61.347, 16.330, -61.342, 16.333, -61.340, 16.334, -61.334,
    16.332, -61.313, 16.325, -61.305, 16.328, -61.297, 16.323, -61.297, 16.322, -61.286, 16.309, -61.266,
    16.305, -61.266, 16.304, -61.260, 16.273, -61.243, 16.255, -61.207, 16.255, -61.199, 16.258, -61.199,
    16.254, -61.186, 16.248, -61.179, 16.249, -61.176, 16.243, -61.175, 16.250, -61.191, 16.256, -61.256,
    16.251, -61.264, 16.253, -61.268, 16.250, -61.266, 16.251, -61.279, 16.243, -61.294, 16.240, -61.317,
    16.244, -61.323, 16.241, -61.324, 16.242, -61.339, 16.237, -61.348, 16.232, -61.370, 16.222, -61.379,
    16.224, -61.390, 16.217, -61.394, 16.218, -61.403, 16.213, -61.407, 16.208, -61.425, 16.210, -61.427,
    16.209, -61.438, 16.203, -61.444, 16.201, -61.458, 16.197, -61.464, 16.205, -61.486, 16.206, -61.507,
    16.216, -61.510, 16.213, -61.522, 16.218, -61.530,
  ],
  <double>[
    15.950, -61.323, 15.954, -61.319, 15.976, -61.319, 15.979, -61.307, 15.986, -61.306, 15.988, -61.302,
    16.003, -61.291, 16.003, -61.282, 16.007, -61.276, 15.992, -61.253, 15.992, -61.242, 15.987, -61.243,
    15.986, -61.233, 15.971, -61.230, 15.968, -61.223, 15.964, -61.224, 15.962, -61.219, 15.957, -61.217,
    15.949, -61.205, 15.930, -61.195, 15.916, -61.197, 15.901, -61.205, 15.895, -61.218, 15.888, -61.222,
    15.874, -61.243, 15.867, -61.279, 15.881, -61.315, 15.898, -61.331, 15.904, -61.329, 15.941, -61.337,
    15.950, -61.323,
  ],
  <double>[
    16.350, -61.010, 16.336, -61.002, 16.332, -61.005, 16.328, -61.019, 16.307, -61.051, 16.303, -61.074,
    16.296, -61.091, 16.290, -61.096, 16.295, -61.098, 16.303, -61.098, 16.312, -61.091, 16.312, -61.079,
    16.319, -61.075, 16.320, -61.065, 16.332, -61.049, 16.331, -61.046, 16.341, -61.031, 16.344, -61.020,
    16.349, -61.017, 16.350, -61.010,
  ],
  <double>[
    15.853, -61.593, 15.857, -61.607, 15.859, -61.605, 15.860, -61.600, 15.865, -61.600, 15.864, -61.584,
    15.869, -61.582, 15.876, -61.585, 15.881, -61.582, 15.873, -61.578, 15.884, -61.574, 15.879, -61.568,
    15.872, -61.571, 15.872, -61.566, 15.867, -61.577, 15.856, -61.577, 15.859, -61.589, 15.853, -61.593,
  ],
  <double>[
    15.840, -61.634, 15.849, -61.651, 15.861, -61.647, 15.863, -61.640, 15.870, -61.636, 15.867, -61.629,
    15.866, -61.623, 15.859, -61.624, 15.855, -61.614, 15.852, -61.618, 15.855, -61.620, 15.840, -61.634,
  ],
  <double>[
    16.345, -61.587, 16.346, -61.592, 16.342, -61.597, 16.353, -61.590, 16.349, -61.579, 16.345, -61.581,
    16.345, -61.587,
  ],
  <double>[
    16.167, -61.120, 16.172, -61.131, 16.174, -61.110, 16.171, -61.107, 16.169, -61.109, 16.167, -61.120,
  ],
  <double>[
    15.832, -61.586, 15.835, -61.597, 15.840, -61.594, 15.843, -61.592, 15.839, -61.587, 15.832, -61.586,
  ],
  <double>[
    15.872, -61.594, 15.877, -61.602, 15.877, -61.597, 15.877, -61.591, 15.872, -61.594,
  ],
  <double>[
    16.176, -61.106, 16.176, -61.114, 16.180, -61.106, 16.180, -61.103, 16.176, -61.106,
  ],
];

const List<List<double>> _kMapMartinique = <List<double>>[
  <double>[
    14.628, -61.118, 14.633, -61.130, 14.633, -61.136, 14.643, -61.140, 14.650, -61.152, 14.655, -61.153,
    14.657, -61.157, 14.664, -61.159, 14.689, -61.177, 14.709, -61.185, 14.738, -61.177, 14.746, -61.177,
    14.757, -61.185, 14.767, -61.198, 14.780, -61.205, 14.783, -61.215, 14.798, -61.223, 14.803, -61.227,
    14.807, -61.226, 14.812, -61.229, 14.822, -61.229, 14.831, -61.226, 14.846, -61.219, 14.848, -61.215,
    14.854, -61.213, 14.862, -61.207, 14.868, -61.188, 14.875, -61.181, 14.878, -61.160, 14.878, -61.139,
    14.863, -61.098, 14.854, -61.090, 14.852, -61.081, 14.847, -61.078, 14.844, -61.071, 14.843, -61.064,
    14.834, -61.057, 14.833, -61.050, 14.837, -61.043, 14.831, -61.038, 14.830, -61.029, 14.823, -61.032,
    14.822, -61.023, 14.813, -61.021, 14.808, -61.017, 14.807, -61.011, 14.811, -61.007, 14.809, -61.007,
    14.809, -61.002, 14.798, -61.004, 14.794, -60.998, 14.788, -60.997, 14.786, -60.991, 14.778, -60.987,
    14.779, -60.981, 14.778, -60.980, 14.774, -60.983, 14.769, -60.979, 14.768, -60.974, 14.763, -60.973,
    14.761, -60.968, 14.753, -60.967, 14.748, -60.965, 14.748, -60.962, 14.745, -60.963, 14.738, -60.961,
    14.737, -60.955, 14.748, -60.952, 14.757, -60.944, 14.760, -60.935, 14.762, -60.935, 14.763, -60.925,
    14.758, -60.920, 14.762, -60.912, 14.769, -60.909, 14.766, -60.908, 14.770, -60.897, 14.780, -60.888,
    14.780, -60.886, 14.777, -60.885, 14.775, -60.875, 14.774, -60.877, 14.772, -60.873, 14.770, -60.875,
    14.768, -60.873, 14.766, -60.876, 14.758, -60.873, 14.758, -60.879, 14.768, -60.884, 14.765, -60.886,
    14.767, -60.892, 14.762, -60.893, 14.761, -60.897, 14.758, -60.897, 14.753, -60.888, 14.748, -60.891,
    14.749, -60.895, 14.744, -60.899, 14.740, -60.891, 14.736, -60.892, 14.737, -60.896, 14.733, -60.896,
    14.737, -60.903, 14.736, -60.910, 14.744, -60.912, 14.751, -60.926, 14.751, -60.936, 14.743, -60.941,
    14.743, -60.943, 14.738, -60.944, 14.734, -60.938, 14.733, -60.944, 14.728, -60.946, 14.723, -60.945,
    14.721, -60.940, 14.718, -60.939, 14.716, -60.934, 14.721, -60.931, 14.721, -60.925, 14.719, -60.929,
    14.715, -60.929, 14.712, -60.934, 14.708, -60.933, 14.708, -60.925, 14.712, -60.919, 14.716, -60.918,
    14.716, -60.914, 14.703, -60.914, 14.700, -60.909, 14.702, -60.903, 14.700, -60.903, 14.699, -60.901,
    14.695, -60.902, 14.696, -60.907, 14.688, -60.911, 14.692, -60.913, 14.687, -60.929, 14.683, -60.929,
    14.679, -60.925, 14.679, -60.930, 14.684, -60.937, 14.675, -60.938, 14.672, -60.943, 14.669, -60.943,
    14.665, -60.939, 14.665, -60.935, 14.653, -60.929, 14.655, -60.920, 14.663, -60.917, 14.666, -60.912,
    14.662, -60.909, 14.662, -60.906, 14.667, -60.906, 14.666, -60.903, 14.662, -60.902, 14.665, -60.897,
    14.661, -60.899, 14.661, -60.895, 14.659, -60.894, 14.660, -60.891, 14.666, -60.890, 14.665, -60.883,
    14.653, -60.886, 14.657, -60.889, 14.651, -60.890, 14.649, -60.896, 14.653, -60.903, 14.650, -60.902,
    14.648, -60.906, 14.641, -60.896, 14.641, -60.889, 14.639, -60.895, 14.636, -60.895, 14.636, -60.891,
    14.631, -60.891, 14.632, -60.895, 14.628, -60.895, 14.629, -60.898, 14.621, -60.899, 14.619, -60.889,
    14.621, -60.887, 14.615, -60.887, 14.619, -60.884, 14.618, -60.881, 14.621, -60.877, 14.620, -60.870,
    14.617, -60.869, 14.616, -60.876, 14.612, -60.878, 14.601, -60.868, 14.600, -60.872, 14.596, -60.872,
    14.594, -60.868, 14.590, -60.868, 14.589, -60.859, 14.595, -60.852, 14.590, -60.852, 14.588, -60.848,
    14.585, -60.850, 14.583, -60.846, 14.583, -60.852, 14.580, -60.852, 14.579, -60.844, 14.575, -60.854,
    14.568, -60.852, 14.571, -60.843, 14.567, -60.849, 14.565, -60.848, 14.567, -60.841, 14.559, -60.845,
    14.560, -60.841, 14.570, -60.830, 14.568, -60.825, 14.550, -60.839, 14.543, -60.829, 14.537, -60.827,
    14.535, -60.829, 14.536, -60.834, 14.533, -60.837, 14.531, -60.833, 14.534, -60.827, 14.530, -60.824,
    14.521, -60.826, 14.524, -60.830, 14.523, -60.835, 14.518, -60.833, 14.516, -60.836, 14.512, -60.837,
    14.510, -60.835, 14.515, -60.828, 14.513, -60.824, 14.496, -60.823, 14.493, -60.821, 14.495, -60.818,
    14.480, -60.811, 14.473, -60.814, 14.472, -60.819, 14.476, -60.820, 14.472, -60.824, 14.469, -60.819,
    14.460, -60.814, 14.460, -60.809, 14.460, -60.816, 14.452, -60.824, 14.446, -60.823, 14.437, -60.825,
    14.433, -60.834, 14.423, -60.835, 14.422, -60.841, 14.427, -60.843, 14.427, -60.849, 14.422, -60.850,
    14.423, -60.847, 14.419, -60.847, 14.421, -60.843, 14.416, -60.845, 14.415, -60.838, 14.411, -60.839,
    14.413, -60.846, 14.404, -60.855, 14.397, -60.856, 14.395, -60.869, 14.397, -60.878, 14.401, -60.877,
    14.405, -60.884, 14.410, -60.887, 14.414, -60.885, 14.421, -60.893, 14.427, -60.886, 14.438, -60.880,
    14.448, -60.885, 14.452, -60.884, 14.446, -60.878, 14.449, -60.876, 14.448, -60.872, 14.457, -60.873,
    14.455, -60.864, 14.458, -60.867, 14.463, -60.862, 14.470, -60.866, 14.469, -60.872, 14.472, -60.877,
    14.468, -60.878, 14.466, -60.883, 14.448, -60.899, 14.452, -60.900, 14.461, -60.911, 14.469, -60.910,
    14.468, -60.916, 14.472, -60.917, 14.467, -60.919, 14.462, -60.934, 14.466, -60.943, 14.465, -60.956,
    14.473, -60.965, 14.468, -60.974, 14.471, -60.978, 14.476, -60.976, 14.482, -60.980, 14.479, -60.985,
    14.473, -60.985, 14.479, -60.992, 14.468, -60.990, 14.466, -60.992, 14.469, -60.999, 14.479, -61.004,
    14.474, -61.008, 14.471, -61.006, 14.481, -61.019, 14.477, -61.033, 14.471, -61.044, 14.458, -61.049,
    14.454, -61.056, 14.458, -61.065, 14.468, -61.070, 14.468, -61.077, 14.470, -61.082, 14.476, -61.083,
    14.480, -61.079, 14.489, -61.080, 14.492, -61.083, 14.493, -61.091, 14.498, -61.090, 14.499, -61.084,
    14.505, -61.085, 14.508, -61.101, 14.514, -61.097, 14.525, -61.094, 14.525, -61.090, 14.528, -61.090,
    14.527, -61.088, 14.534, -61.088, 14.537, -61.081, 14.542, -61.077, 14.540, -61.068, 14.542, -61.065,
    14.551, -61.061, 14.552, -61.054, 14.562, -61.052, 14.557, -61.051, 14.560, -61.049, 14.551, -61.052,
    14.552, -61.045, 14.557, -61.038, 14.550, -61.037, 14.547, -61.044, 14.541, -61.041, 14.541, -61.030,
    14.537, -61.032, 14.537, -61.028, 14.535, -61.027, 14.540, -61.023, 14.539, -61.018, 14.534, -61.017,
    14.535, -61.014, 14.542, -61.008, 14.541, -61.006, 14.536, -61.007, 14.544, -61.001, 14.547, -60.994,
    14.551, -60.997, 14.552, -60.993, 14.547, -60.991, 14.550, -60.990, 14.554, -60.992, 14.555, -60.996,
    14.559, -60.995, 14.561, -60.998, 14.560, -61.001, 14.562, -61.004, 14.561, -61.011, 14.568, -61.011,
    14.571, -61.014, 14.578, -61.010, 14.579, -61.014, 14.583, -61.016, 14.585, -61.024, 14.592, -61.024,
    14.596, -61.016, 14.601, -61.020, 14.602, -61.014, 14.603, -61.022, 14.612, -61.019, 14.613, -61.024,
    14.606, -61.032, 14.606, -61.040, 14.593, -61.037, 14.596, -61.041, 14.594, -61.047, 14.598, -61.049,
    14.595, -61.060, 14.604, -61.057, 14.604, -61.059, 14.600, -61.061, 14.603, -61.066, 14.597, -61.066,
    14.601, -61.068, 14.603, -61.071, 14.599, -61.090, 14.619, -61.105, 14.626, -61.111, 14.628, -61.118,
  ],
  <double>[
    14.608, -60.862, 14.613, -60.857, 14.614, -60.853, 14.612, -60.852, 14.610, -60.850, 14.611, -60.857,
    14.608, -60.862,
  ],
  <double>[
    14.690, -60.889, 14.696, -60.899, 14.697, -60.889, 14.693, -60.879, 14.692, -60.888, 14.690, -60.889,
  ],
];

const List<List<double>> _kMapReunion = <List<double>>[
  <double>[
    -21.110, 55.254, -21.091, 55.231, -21.077, 55.221, -21.058, 55.222, -21.053, 55.226, -21.055, 55.224,
    -21.050, 55.221, -21.038, 55.217, -21.018, 55.235, -21.020, 55.246, -21.016, 55.257, -21.001, 55.277,
    -20.978, 55.283, -20.955, 55.277, -20.949, 55.281, -20.937, 55.281, -20.938, 55.284, -20.945, 55.282,
    -20.939, 55.284, -20.941, 55.286, -20.935, 55.287, -20.933, 55.290, -20.931, 55.286, -20.936, 55.286,
    -20.935, 55.283, -20.926, 55.284, -20.923, 55.290, -20.929, 55.304, -20.928, 55.318, -20.931, 55.319,
    -20.933, 55.315, -20.935, 55.325, -20.930, 55.325, -20.926, 55.322, -20.929, 55.324, -20.928, 55.330,
    -20.922, 55.345, -20.911, 55.352, -20.908, 55.360, -20.899, 55.370, -20.882, 55.395, -20.874, 55.421,
    -20.877, 55.439, -20.872, 55.451, -20.885, 55.471, -20.886, 55.490, -20.882, 55.503, -20.891, 55.537,
    -20.893, 55.535, -20.895, 55.542, -20.895, 55.551, -20.892, 55.559, -20.894, 55.574, -20.898, 55.582,
    -20.896, 55.592, -20.911, 55.621, -20.911, 55.629, -20.917, 55.651, -20.925, 55.665, -20.944, 55.683,
    -20.972, 55.699, -21.011, 55.701, -21.027, 55.707, -21.032, 55.718, -21.045, 55.726, -21.048, 55.731,
    -21.060, 55.731, -21.069, 55.737, -21.089, 55.756, -21.101, 55.763, -21.107, 55.771, -21.122, 55.780,
    -21.126, 55.786, -21.124, 55.792, -21.127, 55.800, -21.137, 55.810, -21.144, 55.826, -21.153, 55.828,
    -21.160, 55.835, -21.171, 55.833, -21.183, 55.837, -21.186, 55.832, -21.186, 55.826, -21.203, 55.825,
    -21.209, 55.819, -21.228, 55.809, -21.239, 55.808, -21.260, 55.802, -21.279, 55.804, -21.287, 55.808,
    -21.310, 55.804, -21.326, 55.806, -21.331, 55.809, -21.351, 55.797, -21.366, 55.775, -21.363, 55.756,
    -21.368, 55.751, -21.370, 55.727, -21.377, 55.709, -21.375, 55.682, -21.384, 55.671, -21.383, 55.659,
    -21.389, 55.647, -21.384, 55.642, -21.383, 55.633, -21.387, 55.609, -21.379, 55.598, -21.376, 55.590,
    -21.372, 55.587, -21.376, 55.572, -21.371, 55.555, -21.374, 55.551, -21.371, 55.550, -21.364, 55.539,
    -21.361, 55.524, -21.351, 55.501, -21.350, 55.488, -21.352, 55.484, -21.344, 55.479, -21.345, 55.470,
    -21.341, 55.460, -21.335, 55.454, -21.332, 55.455, -21.328, 55.449, -21.326, 55.430, -21.322, 55.420,
    -21.314, 55.412, -21.305, 55.406, -21.292, 55.391, -21.285, 55.367, -21.281, 55.339, -21.273, 55.332,
    -21.270, 55.335, -21.259, 55.331, -21.253, 55.320, -21.249, 55.321, -21.240, 55.311, -21.230, 55.293,
    -21.207, 55.285, -21.202, 55.281, -21.183, 55.287, -21.161, 55.287, -21.153, 55.281, -21.150, 55.273,
    -21.144, 55.270, -21.132, 55.271, -21.114, 55.253, -21.110, 55.254,
  ],
];

const List<List<double>> _kMapNouvelleCaledonie = <List<double>>[
  <double>[
    -22.238, 167.033, -22.255, 167.015, -22.285, 167.025, -22.329, 167.007, -22.344, 166.993, -22.334, 166.989,
    -22.348, 166.964, -22.365, 166.968, -22.395, 166.917, -22.392, 166.892, -22.371, 166.925, -22.373, 166.903,
    -22.322, 166.874, -22.351, 166.860, -22.338, 166.845, -22.316, 166.835, -22.311, 166.849, -22.297, 166.842,
    -22.314, 166.824, -22.343, 166.820, -22.366, 166.824, -22.378, 166.842, -22.375, 166.802, -22.392, 166.777,
    -22.375, 166.741, -22.344, 166.759, -22.344, 166.719, -22.334, 166.705, -22.316, 166.712, -22.307, 166.669,
    -22.277, 166.633, -22.289, 166.601, -22.272, 166.557, -22.250, 166.565, -22.238, 166.547, -22.235, 166.507,
    -22.287, 166.478, -22.289, 166.453, -22.307, 166.460, -22.307, 166.435, -22.248, 166.446, -22.246, 166.417,
    -22.226, 166.399, -22.228, 166.431, -22.214, 166.453, -22.204, 166.428, -22.172, 166.431, -22.172, 166.392,
    -22.201, 166.381, -22.228, 166.345, -22.221, 166.338, -22.201, 166.349, -22.172, 166.316, -22.145, 166.327,
    -22.155, 166.313, -22.149, 166.287, -22.165, 166.269, -22.152, 166.219, -22.118, 166.208, -22.086, 166.158,
    -22.105, 166.129, -22.091, 166.107, -22.062, 166.118, -22.073, 166.151, -22.056, 166.151, -22.029, 166.118,
    -22.035, 166.165, -22.025, 166.165, -22.008, 166.136, -21.958, 166.136, -21.943, 166.071, -21.926, 166.082,
    -21.914, 166.064, -21.892, 166.061, -21.910, 166.039, -21.941, 166.035, -21.939, 166.007, -21.964, 166.003,
    -21.861, 165.873, -21.858, 165.812, -21.843, 165.809, -21.851, 165.830, -21.816, 165.794, -21.792, 165.801,
    -21.791, 165.780, -21.816, 165.780, -21.811, 165.765, -21.720, 165.733, -21.762, 165.679, -21.730, 165.679,
    -21.726, 165.650, -21.742, 165.643, -21.677, 165.506, -21.652, 165.474, -21.623, 165.485, -21.627, 165.463,
    -21.617, 165.477, -21.606, 165.463, -21.623, 165.413, -21.576, 165.290, -21.515, 165.258, -21.483, 165.175,
    -21.460, 165.153, -21.372, 165.110, -21.395, 165.074, -21.377, 165.063, -21.389, 165.045, -21.384, 165.027,
    -21.365, 165.045, -21.348, 165.042, -21.343, 165.006, -21.318, 165.009, -21.303, 164.984, -21.350, 164.973,
    -21.346, 164.945, -21.336, 164.937, -21.303, 164.952, -21.286, 164.919, -21.183, 164.833, -21.115, 164.826,
    -21.103, 164.819, -21.110, 164.801, -21.083, 164.808, -21.076, 164.786, -21.064, 164.790, -21.083, 164.757,
    -21.059, 164.747, -21.061, 164.729, -21.090, 164.711, -21.024, 164.682, -21.014, 164.664, -21.002, 164.682,
    -20.973, 164.635, -20.965, 164.660, -20.946, 164.657, -20.933, 164.624, -20.918, 164.621, -20.928, 164.599,
    -20.897, 164.559, -20.891, 164.520, -20.864, 164.502, -20.848, 164.462, -20.788, 164.390, -20.759, 164.365,
    -20.754, 164.401, -20.739, 164.412, -20.725, 164.405, -20.703, 164.358, -20.576, 164.286, -20.583, 164.268,
    -20.565, 164.257, -20.526, 164.192, -20.433, 164.160, -20.411, 164.124, -20.391, 164.120, -20.397, 164.156,
    -20.370, 164.171, -20.338, 164.171, -20.306, 164.145, -20.294, 164.073, -20.261, 164.073, -20.301, 164.041,
    -20.264, 163.994, -20.230, 164.016, -20.239, 164.048, -20.227, 164.055, -20.193, 164.034, -20.178, 164.052,
    -20.151, 164.048, -20.141, 164.034, -20.151, 163.991, -20.124, 164.005, -20.110, 163.987, -20.083, 163.991,
    -20.083, 164.012, -20.109, 164.052, -20.149, 164.077, -20.164, 164.109, -20.247, 164.181, -20.286, 164.243,
    -20.281, 164.293, -20.320, 164.318, -20.321, 164.336, -20.276, 164.311, -20.242, 164.304, -20.235, 164.315,
    -20.300, 164.495, -20.404, 164.595, -20.485, 164.739, -20.583, 164.829, -20.646, 164.919, -20.685, 164.948,
    -20.685, 164.988, -20.733, 165.060, -20.754, 165.168, -20.769, 165.186, -20.764, 165.218, -20.813, 165.265,
    -20.884, 165.279, -20.928, 165.330, -20.950, 165.413, -21.019, 165.395, -21.056, 165.405, -21.181, 165.600,
    -21.206, 165.614, -21.186, 165.557, -21.206, 165.567, -21.227, 165.603, -21.269, 165.621, -21.292, 165.708,
    -21.309, 165.726, -21.303, 165.755, -21.316, 165.780, -21.363, 165.809, -21.360, 165.827, -21.402, 165.837,
    -21.419, 165.855, -21.384, 165.848, -21.379, 165.870, -21.397, 165.884, -21.379, 165.891, -21.357, 165.877,
    -21.362, 165.895, -21.456, 165.949, -21.460, 165.924, -21.493, 165.971, -21.503, 165.967, -21.497, 165.992,
    -21.436, 165.963, -21.411, 165.971, -21.453, 166.021, -21.463, 166.064, -21.480, 166.050, -21.487, 166.068,
    -21.529, 166.075, -21.517, 166.118, -21.618, 166.255, -21.659, 166.370, -21.666, 166.341, -21.693, 166.356,
    -21.713, 166.424, -21.875, 166.572, -21.939, 166.662, -21.926, 166.673, -21.953, 166.719, -21.981, 166.683,
    -21.986, 166.759, -22.015, 166.777, -22.035, 166.874, -22.079, 166.939, -22.111, 166.961, -22.145, 166.961,
    -22.164, 166.946, -22.170, 166.971, -22.238, 167.033,
  ],
  <double>[
    -21.027, 167.432, -21.064, 167.465, -21.075, 167.432, -21.147, 167.425, -21.179, 167.389, -21.164, 167.331,
    -21.134, 167.321, -21.124, 167.281, -21.091, 167.267, -21.083, 167.177, -21.053, 167.119, -20.987, 167.061,
    -20.960, 167.069, -20.912, 167.022, -20.916, 167.083, -20.902, 167.123, -20.809, 167.191, -20.788, 167.184,
    -20.761, 167.119, -20.769, 167.043, -20.737, 167.047, -20.706, 167.079, -20.710, 167.166, -20.683, 167.180,
    -20.673, 167.213, -20.713, 167.303, -20.730, 167.310, -20.784, 167.281, -20.850, 167.303, -20.894, 167.281,
    -20.929, 167.331, -20.941, 167.385, -20.973, 167.403, -21.009, 167.389, -21.027, 167.432,
  ],
  <double>[
    -21.433, 168.138, -21.488, 168.145, -21.556, 168.123, -21.622, 168.127, -21.632, 168.113, -21.659, 168.037,
    -21.655, 167.994, -21.639, 167.958, -21.610, 167.961, -21.596, 167.911, -21.603, 167.864, -21.590, 167.857,
    -21.559, 167.889, -21.534, 167.886, -21.500, 167.857, -21.422, 167.835, -21.384, 167.807, -21.373, 167.835,
    -21.392, 167.904, -21.336, 167.987, -21.394, 167.965, -21.453, 168.008, -21.456, 168.073, -21.433, 168.138,
  ],
  <double>[
    -20.424, 166.637, -20.453, 166.680, -20.470, 166.622, -20.487, 166.604, -20.549, 166.579, -20.593, 166.583,
    -20.597, 166.629, -20.666, 166.590, -20.695, 166.561, -20.712, 166.514, -20.713, 166.493, -20.700, 166.478,
    -20.683, 166.511, -20.637, 166.550, -20.531, 166.565, -20.477, 166.601, -20.440, 166.601, -20.406, 166.572,
    -20.411, 166.561, -20.403, 166.565, -20.384, 166.604, -20.424, 166.637,
  ],
  <double>[
    -22.569, 167.522, -22.613, 167.555, -22.638, 167.555, -22.606, 167.529, -22.611, 167.515, -22.648, 167.522,
    -22.670, 167.508, -22.645, 167.418, -22.542, 167.432, -22.544, 167.475, -22.569, 167.522,
  ],
  <double>[
    -22.398, 166.802, -22.395, 166.824, -22.412, 166.842, -22.431, 166.842, -22.425, 166.827, -22.446, 166.802,
    -22.449, 166.820, -22.463, 166.809, -22.451, 166.770, -22.398, 166.802,
  ],
  <double>[
    -19.741, 163.681, -19.764, 163.695, -19.788, 163.670, -19.724, 163.641, -19.646, 163.631, -19.636, 163.616,
    -19.624, 163.623, -19.646, 163.649, -19.741, 163.681,
  ],
  <double>[
    -20.720, 166.424, -20.720, 166.460, -20.728, 166.453, -20.740, 166.417, -20.732, 166.406, -20.727, 166.392,
    -20.722, 166.399, -20.720, 166.424,
  ],
  <double>[
    -20.048, 163.983, -20.083, 163.980, -20.068, 163.973, -20.066, 163.947, -20.041, 163.937, -20.001, 163.958,
    -20.048, 163.983,
  ],
  <double>[
    -20.137, 164.225, -20.158, 164.239, -20.154, 164.221, -20.124, 164.171, -20.105, 164.163, -20.061, 164.171,
    -20.137, 164.225,
  ],
];

// ===========================================================================
//  CARTE D'OUTRE-MER
//  Même moteur que la carte de France (zoom, outils, liste, voyage…), avec un
//  contour et un cadre propres à chaque territoire.
// ===========================================================================
/// Un choix sur toute la largeur (catégorie ou territoire).
Widget _mapChoice({
  required String label,
  required int count,
  required bool selected,
  required Color color,
  required VoidCallback onTap,
  IconData? icon,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: LuxPress(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: selected ? color : Colors.white.withOpacity(0.1),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: selected ? color : ModernTheme.textMuted),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: LuxText(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : ModernTheme.textMuted,
                  fontSize: 13.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$count',
              style: TextStyle(
                color: selected ? color : ModernTheme.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _LabOverseasMap extends StatefulWidget {
  final LabEnv env;
  const _LabOverseasMap({required this.env});

  @override
  State<_LabOverseasMap> createState() => _LabOverseasMapState();
}

class _LabOverseasMapState extends State<_LabOverseasMap> {
  String? _territory; // null : « Tout », les quatre territoires ensemble
  String _cat = 'all'; // catégorie affichée dans la vue « Tout »

  String _label(String terr) =>
      LabGeo.territoryLabel[terr]![widget.env.lang] ?? LabGeo.territoryLabel[terr]!['fr']!;

  List<LabPlace> _placesOf(String terr) => <LabPlace>[
    for (final LabPlace p in widget.env.places)
      if (LabGeo.coords.containsKey(p.key) && LabGeo.overseasTerritory[p.key] == terr) p,
  ];

  @override
  Widget build(BuildContext context) {
    final LabEnv env = widget.env;
    final String? terr = _territory;
    final int total =
    LabGeo.territoryOrder.fold<int>(0, (n, t) => n + _placesOf(t).length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          env.rtl ? 'اختر الإقليم' : (env.lang == 'en' ? 'Choose a territory' : 'Choisir un territoire'),
          style: const TextStyle(color: ModernTheme.textLight, fontSize: 12.5, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 9),
        _mapChoice(
          label: env.rtl ? 'الكل' : (env.lang == 'en' ? 'All' : 'Tout'),
          count: total,
          selected: terr == null,
          color: env.color,
          icon: Icons.public_rounded,
          onTap: () => setState(() => _territory = null),
        ),
        for (final String t in LabGeo.territoryOrder)
          _mapChoice(
            label: _label(t),
            count: _placesOf(t).length,
            selected: terr == t,
            color: env.color,
            onTap: () => setState(() => _territory = t),
          ),
        const SizedBox(height: 8),
        if (terr == null)
          ..._overview()
        else
          _LabMap(
            key: ValueKey<String>(terr),
            env: env,
            region: _kOverseasRegions[terr]!,
            territory: terr,
            initialTrip: env.store.trip.isNotEmpty,
          ),
      ],
    );
  }

  /// Vue « Tout » : les quatre cartes l'une sous l'autre, avec leurs lieux.
  List<Widget> _overview() {
    final LabEnv env = widget.env;
    final List<LabPlace> all = <LabPlace>[
      for (final String t in LabGeo.territoryOrder) ..._placesOf(t),
    ];
    final List<String> cats = <String>[];
    for (final LabPlace p in all) {
      if (!cats.contains(p.cat)) cats.add(p.cat);
    }
    return <Widget>[
      Text(
        env.rtl ? 'استكشف حسب الفئة' : (env.lang == 'en' ? 'Explore by category' : 'Explorer par catégorie'),
        style: const TextStyle(color: ModernTheme.textLight, fontSize: 12.5, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 9),
      _mapChoice(
        label: env.tr('mpAll'),
        count: all.length,
        selected: _cat == 'all',
        color: env.color,
        icon: Icons.apps_rounded,
        onTap: () => setState(() => _cat = 'all'),
      ),
      for (final String cat in cats)
        _mapChoice(
          label: env.catLabel(cat),
          count: all.where((p) => p.cat == cat).length,
          selected: _cat == cat,
          color: LuxCategory.color(cat),
          icon: LuxCategory.icon(cat),
          onTap: () => setState(() => _cat = cat),
        ),
      for (final String t in LabGeo.territoryOrder) ..._territoryBlock(t),
    ];
  }

  List<Widget> _territoryBlock(String terr) {
    final LabEnv env = widget.env;
    final List<LabPlace> places = <LabPlace>[
      for (final LabPlace p in _placesOf(terr))
        if (_cat == 'all' || p.cat == _cat) p,
    ];
    if (places.isEmpty) return const <Widget>[];
    final _MapRegion region = _kOverseasRegions[terr]!;
    return <Widget>[
      const SizedBox(height: 18),
      labLabel(Icons.place_rounded, '${_label(terr)} · ${luxPlaces(places.length, env.lang)}', env.color),
      // Toucher la carte ouvre le territoire avec zoom et outils.
      LuxPress(
        onTap: () => setState(() => _territory = terr),
        child: AspectRatio(
          aspectRatio: 1.3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: RadialGradient(colors: <Color>[_kSeaLight, _kSeaDeep]),
              ),
              child: CustomPaint(
                size: Size.infinite,
                painter: _LabMapPainter(
                  region: region,
                  cam: region.home,
                  pulse: 0,
                  trace: 0,
                  tilt: 0,
                  dots: <_MapDot>[
                    for (final LabPlace p in places)
                      _MapDot(
                        p.key,
                        p.name,
                        LabGeo.coords[p.key]![0],
                        LabGeo.coords[p.key]![1],
                        LuxCategory.color(p.cat),
                        env.store.visited.contains(p.key),
                        env.favorites.contains(p.key),
                      ),
                  ],
                  selected: null,
                  color: env.color,
                  rtl: env.rtl,
                  fx: const _MapFx(),
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 10),
      for (final LabPlace p in places)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: LabPlaceRow(
            env: env,
            place: p,
            subtitle: env.catLabel(p.cat),
            trailing: labArrow(env),
            onTap: () => env.open(context, p.key),
          ),
        ),
    ];
  }
}

// ---------------------------------------------------------------------------
//  ACCÈS AUX CARTES DEPUIS LA PAGE FAVORIS
//  Réutilise les cartes natives de l'accueil : mêmes repères, zoom et filtres.
// ---------------------------------------------------------------------------
Future<void> openFavorisFranceMap(BuildContext context, LabEnv env) async {
  await Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => _LabMapPage(env: env),
    ),
  );
}

Future<void> openFavorisOverseasMap(BuildContext context, LabEnv env) async {
  await Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => _LabMapPage(env: env, overseas: true),
    ),
  );
}

/// Commandes vocales superposées aux fiches de destination, sans modifier leur contenu.
class VoiceDestinationShell extends StatelessWidget {
  final Widget child;
  final String languageCode;
  final VoidCallback onListen;
  final VoidCallback onStop;

  const VoiceDestinationShell({
    super.key,
    required this.child,
    required this.languageCode,
    required this.onListen,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    final bool rtl = languageCode == 'ar';
    final String listen = languageCode == 'en' ? 'Listen to this place' : (rtl ? 'استمع إلى المكان' : 'Écouter ce lieu');
    final String stop = languageCode == 'en' ? 'Stop' : (rtl ? 'إيقاف' : 'Arrêter');
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Stack(
        fit: StackFit.expand,
        children: [
          child,
          Positioned(
            right: rtl ? null : 16,
            left: rtl ? 16 : null,
            bottom: 20,
            child: SafeArea(
              child: Material(
                color: Colors.transparent,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FloatingActionButton.small(
                      heroTag: 'destination_voice_listen',
                      backgroundColor: const Color(0xFF172333),
                      foregroundColor: Colors.white,
                      tooltip: listen,
                      onPressed: onListen,
                      child: const Icon(Icons.volume_up_rounded),
                    ),
                    const SizedBox(width: 8),
                    FloatingActionButton.small(
                      heroTag: 'destination_voice_stop',
                      backgroundColor: const Color(0xFF172333),
                      foregroundColor: Colors.white,
                      tooltip: stop,
                      onPressed: onStop,
                      child: const Icon(Icons.stop_rounded),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
