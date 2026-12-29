import 'package:flutter/material.dart';

/// Espace éditorial du podcast France Secrète.
/// Les lecteurs audio seront activés lorsque les fichiers des épisodes seront intégrés.
class PodcastPage extends StatelessWidget {
  final String languageCode;
  final Color themeColor;

  const PodcastPage({
    super.key,
    required this.languageCode,
    required this.themeColor,
  });

  String _tr(String fr, String en, String ar) =>
      languageCode == 'en' ? en : (languageCode == 'ar' ? ar : fr);

  @override
  Widget build(BuildContext context) {
    final bool rtl = languageCode == 'ar';
    final episodes = <_PodcastEpisode>[
      _PodcastEpisode(
        number: '01',
        title: _tr(
          'France Secrète : le voyage commence',
          'France Secrète: the journey begins',
          'فرنسا الخفية: تبدأ الرحلة',
        ),
        description: _tr(
          'Découvrez l’esprit de France Secrète, ses destinations et les façons de préparer votre prochaine escapade.',
          'Discover the spirit of France Secrète, its destinations and ways to prepare your next getaway.',
          'اكتشف روح فرنسا الخفية ووجهاتها وطرق الاستعداد لرحلتك القادمة.',
        ),
        category: _tr('Présentation', 'Introduction', 'مقدمة'),
        icon: Icons.explore_rounded,
      ),
      _PodcastEpisode(
        number: '02',
        title: _tr(
          'Châteaux et patrimoine : les pierres racontent',
          'Castles and heritage: stories in stone',
          'القلاع والتراث: حكايات الحجر',
        ),
        description: _tr(
          'Un voyage au fil des châteaux, des monuments et des lieux qui racontent les grandes pages de l’histoire française.',
          'A journey through castles, monuments and places that tell the great stories of French history.',
          'رحلة بين القلاع والمعالم والأماكن التي تروي صفحات مهمة من تاريخ فرنسا.',
        ),
        category: _tr('Histoire & patrimoine', 'History & heritage', 'التاريخ والتراث'),
        icon: Icons.account_balance_rounded,
      ),
      _PodcastEpisode(
        number: '03',
        title: _tr(
          'Paysages secrets : prendre le temps de découvrir',
          'Hidden landscapes: take time to explore',
          'مناظر خفية: اكتشف على مهل',
        ),
        description: _tr(
          'Des lacs aux forêts, des falaises aux montagnes : une invitation à regarder la France autrement.',
          'From lakes and forests to cliffs and mountains: an invitation to see France differently.',
          'من البحيرات والغابات إلى المنحدرات والجبال: دعوة لرؤية فرنسا بطريقة مختلفة.',
        ),
        category: _tr('Nature & évasion', 'Nature & escape', 'الطبيعة والاستكشاف'),
        icon: Icons.landscape_rounded,
      ),
    ];

    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF07080F),
        appBar: AppBar(
          backgroundColor: const Color(0xFF10121F),
          foregroundColor: Colors.white,
          elevation: 0,
          title: Text(_tr('Podcast France Secrète', 'France Secrète Podcast', 'بودكاست فرنسا الخفية')),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 36),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [themeColor.withOpacity(0.95), const Color(0xFF171A30)],
                ),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.podcasts_rounded, color: Colors.white, size: 38),
                  const SizedBox(height: 16),
                  Text(
                    _tr('La France se raconte.', 'France has stories to tell.', 'فرنسا لديها حكايات ترويها.'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _tr(
                      'Des épisodes pour explorer les lieux, les histoires et les paysages de France Secrète.',
                      'Episodes to explore the places, stories and landscapes of France Secrète.',
                      'حلقات لاكتشاف أماكن وحكايات ومناظر فرنسا الخفية.',
                    ),
                    style: TextStyle(color: Colors.white.withOpacity(0.84), height: 1.5, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Text(
              _tr('Les épisodes', 'Episodes', 'الحلقات'),
              style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            for (final episode in episodes) ...[
              _EpisodeCard(
                episode: episode,
                languageCode: languageCode,
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF10121F),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withOpacity(0.08)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline_rounded, color: Color(0xFF9A9FB8)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _tr(
                        'Les épisodes audio sont en préparation. La lecture sera disponible dès que les enregistrements seront ajoutés à l’application.',
                        'Audio episodes are being prepared. Playback will be available once the recordings are added to the app.',
                        'يجري إعداد الحلقات الصوتية. ستتوفر إمكانية التشغيل بعد إضافة التسجيلات إلى التطبيق.',
                      ),
                      style: const TextStyle(color: Color(0xFFB5B9CC), height: 1.45, fontSize: 13),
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

class _PodcastEpisode {
  final String number;
  final String title;
  final String description;
  final String category;
  final IconData icon;

  const _PodcastEpisode({
    required this.number,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
  });
}

class _EpisodeCard extends StatelessWidget {
  final _PodcastEpisode episode;
  final String languageCode;

  const _EpisodeCard({
    required this.episode,
    required this.languageCode,
  });

  String _tr(String fr, String en, String ar) =>
      languageCode == 'en' ? en : (languageCode == 'ar' ? ar : fr);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121522),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF242943),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              episode.number,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  episode.category.toUpperCase(),
                  style: const TextStyle(color: Color(0xFF9A9FB8), fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  episode.title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800, height: 1.25),
                ),
                const SizedBox(height: 7),
                Text(
                  episode.description,
                  style: const TextStyle(color: Color(0xFFB5B9CC), fontSize: 13, height: 1.45),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.hourglass_top_rounded, size: 14, color: Color(0xFF9A9FB8)),
                    const SizedBox(width: 5),
                    Text(
                      _tr('Audio à venir', 'Audio coming soon', 'الصوت قريبًا'),
                      style: const TextStyle(color: Color(0xFF9A9FB8), fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.lock_clock_rounded, color: Color(0xFF7C8199), size: 21),
        ],
      ),
    );
  }
}
