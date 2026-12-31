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
                  SliverToBoxAdapter(child: _storyTimeline(wide)),
                  SliverToBoxAdapter(child: _howItWorks(wide)),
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
                        'La France,\ncomme vous ne l’avez\nencore jamais vue.',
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
                    ConstrainedBox(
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

  Widget _storyTimeline(bool wide) {
    final milestones = [
      (
        'MI-MARS 2026',
        'La naissance de l’idée',
        'France Secrète commence à prendre forme avec une envie simple : créer un guide qui donne de la visibilité aux endroits méconnus, parfois cachés, mais absolument magnifiques. Le projet débute par une phase de recherche, de repérage et de sélection de lieux à travers la France.',
        Icons.lightbulb_outline_rounded,
      ),
      (
        'MI-MARS → AVRIL 2026',
        'Les premières explorations',
        'Les recherches se poursuivent pour découvrir des paysages, des sites naturels, des monuments et des lieux de caractère qui méritent d’être connus. Chaque découverte nourrit le contenu et l’ambition du projet : proposer autre chose que les destinations les plus évidentes.',
        Icons.travel_explore_rounded,
      ),
      (
        '13 AVRIL 2026',
        'La première sortie publique',
        'Une première étape majeure est franchie : France Secrète est publiée sur Google Play. Le projet entre alors dans une nouvelle phase, avec une expérience conçue autour de Flutter pour évoluer sur mobile et sur le Web, et une base multiplateforme pensée également pour iOS.',
        Icons.rocket_launch_rounded,
      ),
      (
        'APRÈS LE 13 AVRIL → SEPTEMBRE 2026',
        'Enrichir et faire évoluer l’application',
        'Après le lancement, le travail continue : de nouveaux endroits sont ajoutés, les contenus s’étoffent et le design évolue au fil des améliorations. En septembre, le guide atteint le cap de 55 endroits à découvrir.',
        Icons.add_location_alt_rounded,
      ),
      (
        'OCTOBRE → FIN DÉCEMBRE 2026',
        'Une nouvelle identité, plus de 72 lieux',
        'Cette période est consacrée à une refonte visuelle progressive et à de nombreux ajustements pour atteindre, en décembre, l’univers premium recherché : une interface plus soignée, des cartes retravaillées, une navigation mieux structurée et une présentation plus immersive. Le catalogue dépasse alors les 72 lieux référencés.',
        Icons.auto_awesome_rounded,
      ),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 12, wide ? 48 : 20, 34),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(wide ? 34 : 21),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: _gold.withOpacity(.24)),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF211F1A), Color(0xFF151923), Color(0xFF111722)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'L’HISTOIRE DU PROJET',
              style: TextStyle(color: _gold, fontSize: 10, letterSpacing: 2.2, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            Text(
              'Une idée née de l’envie de révéler la France autrement.',
              style: TextStyle(color: Colors.white, fontSize: wide ? 31 : 25, height: 1.16, fontWeight: FontWeight.w900, letterSpacing: -.6),
            ),
            const SizedBox(height: 15),
            const ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 900),
              child: Text(
                'France Secrète est un projet indépendant imaginé pour mettre en lumière les trésors que l’on ne remarque pas toujours sur les itinéraires habituels. Derrière chaque fiche, il y a une recherche, une envie de transmettre et la volonté de donner à chacun les clés pour préparer sa propre découverte. Le projet grandit étape après étape, avec ses lieux, ses outils et une identité visuelle qui s’est construite au fil des mois.',
                style: TextStyle(color: _muted, fontSize: 14, height: 1.8),
              ),
            ),
            const SizedBox(height: 28),
            for (var i = 0; i < milestones.length; i++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 42,
                    child: Column(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: _gold.withOpacity(.13),
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: _gold.withOpacity(.34)),
                          ),
                          child: Icon(milestones[i].$4, color: _gold, size: 19),
                        ),
                        if (i != milestones.length - 1)
                          Container(width: 1, height: 104, color: _gold.withOpacity(.24)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            milestones[i].$1,
                            style: const TextStyle(color: _gold, fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            milestones[i].$2,
                            style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.25),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            milestones[i].$3,
                            style: const TextStyle(color: _muted, fontSize: 13, height: 1.7),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 2),
            Wrap(
              spacing: 9,
              runSpacing: 9,
              children: [
                _storyTag(Icons.place_rounded, '72+ lieux référencés'),
                _storyTag(Icons.translate_rounded, '3 langues'),
                _storyTag(Icons.explore_rounded, '44 outils dans Atelier Voyage'),
                _storyTag(Icons.public_rounded, 'France & Outre-mer'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _storyTag(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.045),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _gold, size: 14),
          const SizedBox(width: 7),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700)),
        ],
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
      ('01', Icons.waving_hand_rounded, 'Commencez par votre espace', 'À la première ouverture, choisissez la langue de l’application, parcourez sa présentation, puis créez votre profil. Vous pouvez renseigner votre prénom et personnaliser votre avatar. Lorsque vous revenez, retrouvez votre accueil et votre espace.', 'assets/images/cote_de_granit_rose/1.jpg', const Color(0xFF27B6A8)),
      ('02', Icons.search_rounded, 'Recherchez un lieu', 'Depuis l’accueil, utilisez la barre de recherche. Saisissez le nom d’un lieu ou un mot-clé pour retrouver rapidement une destination et accéder directement à sa fiche.', 'assets/images/pic_du_canigou/1.jpg', const Color(0xFF4F8EF7)),
      ('03', Icons.category_rounded, 'Explorez les catégories', 'Parcourez les grandes familles : châteaux, monuments, paysages et sites naturels. Ouvrez les sous-catégories pour affiner votre découverte : montagnes, canyons, panoramas, calanques, eaux, parcs et forêts ou curiosités naturelles.', 'assets/chateaux/chantilly/1.webp', const Color(0xFFB36AE2)),
      ('04', Icons.photo_library_outlined, 'Découvrez la fiche de chaque endroit', 'Chaque lieu possède sa propre page. Consultez ses photographies, sa présentation, son histoire et les informations utiles pour préparer votre visite. Selon le lieu, retrouvez aussi des conseils pratiques, la période recommandée et les moments moins favorables.', 'assets/images/cirque_de_navacelles/1.jpg', const Color(0xFFE58B52)),
      ('05', Icons.map_outlined, 'Repérez les lieux sur les cartes', 'La Carte de France vous aide à visualiser les destinations et à choisir un endroit à explorer. Une carte dédiée permet aussi de découvrir les territoires d’Outre-mer, notamment la Guadeloupe, la Martinique, La Réunion et la Nouvelle-Calédonie.', 'assets/images/mont_blanc/1.jpeg', const Color(0xFF4BA7D1)),
      ('06', Icons.favorite_rounded, 'Gardez vos coups de cœur', 'Sur la fiche d’un lieu, appuyez sur le cœur pour l’ajouter à Mes Favoris. Retrouvez ensuite vos endroits enregistrés dans un espace dédié, organisés par catégorie, et retrouvez facilement vos idées de visite.', 'assets/images/aiguilles_de_bavella/1.webp', const Color(0xFFE36D91)),
      ('07', Icons.auto_awesome_rounded, 'Préparez vos découvertes dans Atelier Voyage', 'Atelier Voyage rassemble des outils pour organiser et personnaliser vos escapades : filtres par saison, durée ou niveau d’effort, tri intelligent, humeur du jour, historique de recherche, roulette « Surprends-moi », quiz, passeport de voyage, carnet de notes, itinéraire réorganisable, comparaison de lieux, compte à rebours et valise intelligente. Vous pouvez aussi suivre les lieux visités et partager votre itinéraire.', 'assets/images/massif_de_l_esterel/1.webp', const Color(0xFFB99A50)),
      ('08', Icons.tune_rounded, 'Personnalisez votre application', 'Depuis les Paramètres, retrouvez les réglages de votre espace, notamment la langue et les préférences de personnalisation disponibles. France Secrète vous accompagne pour construire une découverte qui correspond à vos envies.', 'assets/images/region_des_4_lacs/1.jpg', const Color(0xFF79A86B)),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 48 : 20, 70, wide ? 48 : 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('VOTRE GUIDE, ÉTAPE PAR ÉTAPE', style: TextStyle(color: _gold, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text('Comment fonctionne France Secrète ?', style: TextStyle(color: Colors.white, fontSize: wide ? 34 : 26, fontWeight: FontWeight.w900, letterSpacing: -.6)),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Text(
              'De votre première ouverture à la préparation de vos escapades, découvrez pas à pas les fonctionnalités qui vous aident à explorer la France, enregistrer vos découvertes et organiser vos prochaines sorties.',
              style: TextStyle(color: _muted, fontSize: 14, height: 1.75),
            ),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 1180 ? 2 : 1;
              final cardWidth = columns == 2 ? (constraints.maxWidth - 18) / 2 : constraints.maxWidth;
              return Wrap(
                spacing: 18,
                runSpacing: 18,
                children: steps.map((step) => SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: _surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: step.$6.withOpacity(.42)),
                      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [step.$6.withOpacity(.18), const Color(0xFF151923), const Color(0xFF111722)]),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: SizedBox(
                            height: 170,
                            width: double.infinity,
                            child: Image.asset(
                              step.$5,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const ColoredBox(
                                color: Color(0xFF252B3A),
                                child: Center(child: Icon(Icons.image_not_supported_outlined, color: Colors.white54, size: 30)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Text('ÉTAPE ${step.$1}', style: const TextStyle(color: _gold, fontSize: 10, letterSpacing: 1.7, fontWeight: FontWeight.w900)),
                            const Spacer(),
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(color: step.$6.withOpacity(.20), borderRadius: BorderRadius.circular(13)),
                              child: Icon(step.$2, color: step.$6, size: 21),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(step.$3, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1.3)),
                        const SizedBox(height: 10),
                        Text(step.$4, style: const TextStyle(color: _muted, fontSize: 13, height: 1.75)),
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
