import 'package:flutter/material.dart';

/// Vitrine web de France Secrète.
/// Les photographies proviennent exclusivement du dossier assets de l’application.
/// L’application mobile conserve son parcours de démarrage habituel.
class VitrineScreen extends StatelessWidget {
  final Widget appScreen;

  const VitrineScreen({super.key, required this.appScreen});

  static const Color _background = Color(0xFF090B10);
  static const Color _surface = Color(0xFF151923);
  static const Color _muted = Color(0xFFB8BECA);
  static const Color _gold = Color(0xFFD9B77A);

  static const List<_PlacePhoto> _places = [
    _PlacePhoto('Pic du Canigou', 'Pyrénées', 'assets/images/pic_du_canigou/1.jpg'),
    _PlacePhoto('Côte de Granit Rose', 'Bretagne', 'assets/images/cote_de_granit_rose/2.webp'),
    _PlacePhoto('Massif de l’Estérel', 'Provence-Alpes-Côte d’Azur', 'assets/images/massif_de_l_esterel/1.webp'),
    _PlacePhoto('Montagne Sainte-Victoire', 'Provence', 'assets/images/montagne_sainte_victoire/1.png'),
    _PlacePhoto('Aiguilles de Bavella', 'Corse', 'assets/images/aiguilles_de_bavella/1.webp'),
    _PlacePhoto('Terrils jumeaux', 'Hauts-de-France', 'assets/images/terrils_jumeaux_haillicourt/2.webp'),
    _PlacePhoto('Cirque de Navacelles', 'Occitanie', 'assets/images/cirque_de_navacelles/1.jpg'),
    _PlacePhoto('Mont Blanc', 'Alpes', 'assets/images/mont_blanc/1.jpeg'),
  ];

  void _openApp(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => appScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 820;
          final maxWidth = constraints.maxWidth > 1500 ? 1380.0 : constraints.maxWidth;
          return Center(
            child: SizedBox(
              width: maxWidth,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _header(context, wide)),
                  SliverToBoxAdapter(child: _hero(context, wide)),
                  SliverToBoxAdapter(child: _placesHeading(wide)),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 20, wide ? 48 : 20, 8),
                    sliver: SliverLayoutBuilder(
                      builder: (context, sliver) {
                        final width = sliver.crossAxisExtent;
                        final columns = width >= 1120 ? 4 : width >= 700 ? 2 : 1;
                        return SliverGrid(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 18,
                            mainAxisSpacing: 18,
                            childAspectRatio: columns == 1 ? 1.35 : 0.91,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => _placeCard(_places[index], wide: wide),
                            childCount: _places.length,
                          ),
                        );
                      },
                    ),
                  ),
                  SliverToBoxAdapter(child: _howItWorks(wide)),
                  SliverToBoxAdapter(child: _closing(context, wide)),
                  const SliverToBoxAdapter(child: SizedBox(height: 52)),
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
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 22, wide ? 48 : 20, 10),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: _gold.withOpacity(.55)),
              color: _gold.withOpacity(.10),
            ),
            child: const Icon(Icons.explore_rounded, color: _gold, size: 23),
          ),
          const SizedBox(width: 13),
          const Expanded(
            child: Text(
              'FRANCE SECRÈTE',
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 2.4),
            ),
          ),
          if (wide)
            const Text(
              'LE GUIDE DES BEAUTÉS CACHÉES DE FRANCE',
              style: TextStyle(color: _muted, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w700),
            ),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context, bool wide) {
    final height = wide ? 510.0 : 560.0;
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 16, 18, wide ? 48 : 16, 48),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(wide ? 30 : 23),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/cote_de_granit_rose/2.webp',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const ColoredBox(color: Color(0xFF242638)),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Color(0x08000000), Color(0xD9000000), Color(0xF0000000)],
                    stops: [0, .48, 1],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(wide ? 58 : 25, wide ? 58 : 35, 25, wide ? 48 : 34),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                      decoration: BoxDecoration(
                        color: _gold.withOpacity(.14),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: _gold.withOpacity(.55)),
                      ),
                      child: const Text(
                        'LE GUIDE DES BEAUTÉS CACHÉES',
                        style: TextStyle(color: Color(0xFFF0D7A7), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.8),
                      ),
                    ),
                    const SizedBox(height: 22),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: Text(
                        'La France,\\ncomme vous ne l’avez\\nencore jamais vue.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: wide ? 58 : 39,
                          height: 1.04,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.7,
                          shadows: const [Shadow(color: Colors.black54, blurRadius: 16)],
                        ),
                      ),
                    ),
                    const SizedBox(height: 17),
                    const ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 590),
                      child: Text(
                        'Des paysages grandioses, des villages de caractère et des trésors méconnus. Explorez les lieux qui rendent la France unique.',
                        style: TextStyle(color: Color(0xFFE0E2E7), fontSize: 15, height: 1.7),
                      ),
                    ),
                    const SizedBox(height: 27),
                    FilledButton.icon(
                      onPressed: () => _openApp(context),
                      icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 15),
                        child: Text('Cliquer pour découvrir la France', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: _gold,
                        foregroundColor: const Color(0xFF17130D),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 24,
                top: 24,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(.34), borderRadius: BorderRadius.circular(30)),
                  child: const Text('FRANCE SECRÈTE', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _placesHeading(bool wide) {
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 0, wide ? 48 : 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('QUELQUES PÉPITES À EXPLORER', style: TextStyle(color: _gold, fontSize: 10, letterSpacing: 2.0, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text('Des lieux qui racontent la France', style: TextStyle(color: Colors.white, fontSize: wide ? 31 : 25, fontWeight: FontWeight.w900, letterSpacing: -.6)),
          const SizedBox(height: 8),
          const Text('Retrouvez ces destinations et bien d’autres dans l’application.', style: TextStyle(color: _muted, fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }

  Widget _placeCard(_PlacePhoto place, {required bool wide}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            place.image,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(color: _surface, child: Center(child: Icon(Icons.image_not_supported_outlined, color: Colors.white38, size: 32))),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0x18000000), Color(0xE8000000)],
                stops: [0.30, .58, 1],
              ),
            ),
          ),
          Positioned(
            left: 17,
            right: 14,
            bottom: 17,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(place.region.toUpperCase(), style: const TextStyle(color: Color(0xFFF0D7A7), fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
                const SizedBox(height: 7),
                Text(place.name, style: TextStyle(color: Colors.white, fontSize: wide ? 18 : 19, height: 1.15, fontWeight: FontWeight.w900, shadows: const [Shadow(color: Colors.black87, blurRadius: 9)])),
              ],
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withOpacity(.13), width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _howItWorks(bool wide) {
    final steps = [
      ('01', Icons.search_rounded, 'Trouvez votre prochaine escapade', 'Explorez les catégories ou utilisez la recherche pour trouver un lieu selon vos envies.'),
      ('02', Icons.photo_library_outlined, 'Découvrez chaque endroit', 'Ouvrez une fiche pour découvrir les photos, l’histoire du lieu, ses particularités et les conseils de visite.'),
      ('03', Icons.map_outlined, 'Préparez votre découverte', 'Retrouvez vos favoris, consultez les cartes et rassemblez vos idées dans Atelier Voyage.'),
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 70, wide ? 48 : 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('UNE APPLICATION SIMPLE À EXPLORER', style: TextStyle(color: _gold, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text('Comment fonctionne France Secrète ?', style: TextStyle(color: Colors.white, fontSize: wide ? 31 : 25, fontWeight: FontWeight.w900, letterSpacing: -.6)),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 900 ? 3 : 1;
              final cardWidth = columns == 3 ? (constraints.maxWidth - 32) / 3 : constraints.maxWidth;
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: steps.map((step) => SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(23),
                    decoration: BoxDecoration(
                      color: _surface,
                      borderRadius: BorderRadius.circular(19),
                      border: Border.all(color: Colors.white.withOpacity(.07)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(step.$1, style: const TextStyle(color: _gold, fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
                            const Spacer(),
                            Icon(step.$2, color: _gold, size: 22),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(step.$3, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.3)),
                        const SizedBox(height: 10),
                        Text(step.$4, style: const TextStyle(color: _muted, fontSize: 13, height: 1.65)),
                      ],
                    ),
                  ),
                )).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _closing(BuildContext context, bool wide) {
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 35, wide ? 48 : 20, 0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: wide ? 45 : 35),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF29251D), Color(0xFF171923)]),
          border: Border.all(color: _gold.withOpacity(.22)),
        ),
        child: Column(
          children: [
            const Text('Votre prochaine découverte commence ici.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, height: 1.2)),
            const SizedBox(height: 11),
            const Text('Ouvrez France Secrète et laissez-vous guider à travers les merveilles de nos régions.', textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 14, height: 1.6)),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () => _openApp(context),
              icon: const Icon(Icons.explore_rounded, size: 18),
              label: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                child: Text('Cliquer pour découvrir la France', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: _gold,
                foregroundColor: const Color(0xFF17130D),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlacePhoto {
  final String name;
  final String region;
  final String image;

  const _PlacePhoto(this.name, this.region, this.image);
}
