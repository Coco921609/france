import 'package:flutter/material.dart';

/// Page vitrine du site web : présente France Secrète avant d'ouvrir l'application.
/// L'application mobile conserve son parcours de démarrage habituel.
class VitrineScreen extends StatelessWidget {
  final Widget appScreen;

  const VitrineScreen({super.key, required this.appScreen});

  static const Color _bg = Color(0xFF080A12);
  static const Color _panel = Color(0xFF121624);
  static const Color _accent = Color(0xFF8B78FF);

  static const List<_PlacePhoto> _places = [
    _PlacePhoto('Pic du Canigou', 'assets/images/pic_du_canigou/1.jpg'),
    _PlacePhoto('Côte de Granit Rose', 'assets/images/cote_de_granit_rose/2.webp'),
    _PlacePhoto('Massif de l’Estérel', 'assets/images/massif_de_l_esterel/1.webp'),
    _PlacePhoto('Sainte-Victoire', 'assets/images/montagne_sainte_victoire/1.png'),
    _PlacePhoto('Aiguilles de Bavella', 'assets/images/aiguilles_de_bavella/1.webp'),
    _PlacePhoto('Terrils jumeaux', 'assets/images/terrils_jumeaux_haillicourt/2.webp'),
    _PlacePhoto('Cirque de Navacelles', 'assets/images/cirque_de_navacelles/1.jpg'),
    _PlacePhoto('Mont Blanc', 'assets/images/mont_blanc/1.jpeg'),
  ];

  void _openApp(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => appScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          final contentWidth = constraints.maxWidth > 1440 ? 1240.0 : constraints.maxWidth;
          return Center(
            child: SizedBox(
              width: contentWidth,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _header(context, wide)),
                  SliverToBoxAdapter(child: _hero(context, wide)),
                  SliverToBoxAdapter(child: _sectionIntro()),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(wide ? 42 : 20, 12, wide ? 42 : 20, 12),
                    sliver: SliverLayoutBuilder(
                      builder: (context, sliver) {
                        final width = sliver.crossAxisExtent;
                        final columns = width >= 1050 ? 4 : width >= 650 ? 2 : 1;
                        return SliverGrid(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: columns == 1 ? 1.55 : 1.12,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => _photoCard(_places[index]),
                            childCount: _places.length,
                          ),
                        );
                      },
                    ),
                  ),
                  SliverToBoxAdapter(child: _howItWorks(context, wide)),
                  SliverToBoxAdapter(child: _finalCall(context)),
                  const SliverToBoxAdapter(child: SizedBox(height: 48)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, bool wide) {
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 42 : 20, 22, wide ? 42 : 20, 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(colors: [_accent, Color(0xFF4F46E5)]),
            ),
            child: const Icon(Icons.explore_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('FRANCE SECRÈTE',
              style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 2.0)),
          ),
          TextButton(
            onPressed: () => _openApp(context),
            child: const Text('Découvrir l’application', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context, bool wide) {
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 42 : 20, 28, wide ? 42 : 20, 36),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: wide ? 48 : 24, vertical: wide ? 58 : 38),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF242044), Color(0xFF111827), Color(0xFF10131D)],
          ),
          border: Border.all(color: Colors.white.withOpacity(.09)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('LE GUIDE POUR VOIR LA FRANCE AUTREMENT',
              style: TextStyle(color: Color(0xFFC1B7FF), fontSize: 11, letterSpacing: 2.1, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text('La France regorge de lieux\nqui ne demandent qu’à être découverts.',
                style: TextStyle(color: Colors.white, fontSize: wide ? 48 : 34, height: 1.12, fontWeight: FontWeight.w900, letterSpacing: -1.4)),
            ),
            const SizedBox(height: 18),
            const ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 650),
              child: Text(
                'France Secrète vous accompagne à la découverte de paysages, monuments, châteaux et trésors cachés, avec des informations pratiques pour préparer vos visites.',
                style: TextStyle(color: Color(0xFFB7BDCC), fontSize: 16, height: 1.7),
              ),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () => _openApp(context),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                child: Text('Cliquer pour découvrir la France', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionIntro() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(42, 12, 42, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('UN AVANT-GOÛT DE VOS DÉCOUVERTES',
            style: TextStyle(color: Color(0xFFC1B7FF), fontSize: 11, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
          SizedBox(height: 9),
          Text('Des lieux à explorer', style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900)),
          SizedBox(height: 8),
          Text('Quelques paysages et sites à retrouver dans l’application.',
            style: TextStyle(color: Color(0xFF9CA3B4), fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }

  Widget _photoCard(_PlacePhoto place) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(19),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(place.image, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(color: _panel, child: Icon(Icons.image_not_supported_outlined, color: Colors.white38, size: 34))),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xD9000000)], stops: [0.42, 1]),
            ),
          ),
          Positioned(
            left: 16, right: 12, bottom: 15,
            child: Text(place.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800, shadows: [Shadow(color: Colors.black87, blurRadius: 8)])),
          ),
        ],
      ),
    );
  }

  Widget _howItWorks(BuildContext context, bool wide) {
    final steps = [
      ('01', 'Choisissez un lieu', 'Parcourez les catégories et recherchez une destination qui vous donne envie.'),
      ('02', 'Explorez sa fiche', 'Retrouvez son histoire, ses particularités, les périodes conseillées et les informations utiles à la visite.'),
      ('03', 'Préparez vos découvertes', 'Ajoutez vos endroits aux favoris, consultez les cartes et utilisez Atelier Voyage pour organiser vos idées.'),
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 42 : 20, 54, wide ? 42 : 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('COMMENT ÇA FONCTIONNE ?',
            style: TextStyle(color: Color(0xFFC1B7FF), fontSize: 11, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          const Text('Votre découverte, en quelques étapes',
            style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900)),
          const SizedBox(height: 22),
          Wrap(
            spacing: 14, runSpacing: 14,
            children: steps.map((step) => SizedBox(
              width: wide ? 370 : MediaQuery.of(context).size.width - 40,
              child: Container(
                padding: const EdgeInsets.all(21),
                decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(.07))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(step.$1, style: const TextStyle(color: _accent, fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  const SizedBox(height: 12),
                  Text(step.$2, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(step.$3, style: const TextStyle(color: Color(0xFFADB4C4), fontSize: 14, height: 1.6)),
                ]),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _finalCall(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(colors: [Color(0xFF25204A), Color(0xFF171B2C)]),
          border: Border.all(color: Colors.white.withOpacity(.08)),
        ),
        child: Column(children: [
          const Text('Prêt à découvrir la France ?',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text('Entrez dans France Secrète et choisissez votre prochaine découverte.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFB7BDCC), fontSize: 14, height: 1.5)),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => _openApp(context),
            style: FilledButton.styleFrom(backgroundColor: _accent, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 17),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            child: const Text('Cliquer pour découvrir la France', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ]),
      ),
    );
  }
}

class _PlacePhoto {
  final String name;
  final String image;
  const _PlacePhoto(this.name, this.image);
}
