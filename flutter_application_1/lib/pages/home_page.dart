import 'package:material_ui/material_ui.dart';

import '../data/concerts.dart';
import '../models/concert.dart';
import '../theme.dart';
import '../widgets/concert_card.dart';
import 'concert_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  final _promoController = PageController(viewportFraction: 0.92);
  int _promoIndex = 0;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    _promoController.dispose();
    super.dispose();
  }

  List<Concert> get _results {
    final normalized = _query.trim().toLowerCase();
    if (normalized.isEmpty) return concerts;
    return concerts
        .where((concert) =>
            concert.group.toLowerCase().contains(normalized) ||
            concert.title.toLowerCase().contains(normalized) ||
            concert.city.toLowerCase().contains(normalized))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final popular = _results.where((concert) => concert.popular).toList();
    final upcoming = _results;

    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _WelcomeBanner(onExplore: () {
                  if (upcoming.isNotEmpty) _openConcert(context, upcoming.first);
                }),
                const SizedBox(height: 27),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Cari grup, konser, atau kota...',
                    prefixIcon:
                        const Icon(Icons.search_rounded, color: AppColors.purple),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Hapus pencarian',
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    const Expanded(
                      child: Text('Promo spesial untukmu',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w800)),
                    ),
                    Text('${_promoIndex + 1} / 3',
                        style: const TextStyle(
                            color: AppColors.muted, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 205,
                  child: PageView(
                    controller: _promoController,
                    onPageChanged: (index) => setState(() => _promoIndex = index),
                    children: [
                      _PromoCard(
                        tag: 'LIMITED OFFER',
                        title: 'Hemat hingga 30%',
                        description:
                            'Amankan tiket konser favoritmu dengan harga spesial.',
                        icon: Icons.local_offer_rounded,
                        colors: const [Color(0xFF7048E8), Color(0xFFAC65E8)],
                        onTap: () => _openConcert(context, concerts[0]),
                      ),
                      _PromoCard(
                        tag: 'EARLY BIRD',
                        title: 'Jadi yang pertama!',
                        description:
                            'Nikmati harga early bird untuk konser pilihan.',
                        icon: Icons.bolt_rounded,
                        colors: const [Color(0xFFFF5C9A), Color(0xFFFF8B79)],
                        onTap: () => _openConcert(context, concerts[2]),
                      ),
                      _PromoCard(
                        tag: 'FAN PACKAGE',
                        title: 'Concert made special',
                        description:
                            'Upgrade pengalaman konser dengan paket eksklusif.',
                        icon: Icons.card_giftcard_rounded,
                        colors: const [Color(0xFF25203C), Color(0xFF7048E8)],
                        onTap: () => _openConcert(context, concerts[1]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6,
                      width: index == _promoIndex ? 20 : 6,
                      decoration: BoxDecoration(
                        color: index == _promoIndex
                            ? AppColors.purple
                            : AppColors.purple.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _ConcertSection(
                  title: 'Popular concerts',
                  subtitle: 'Yang paling ditunggu para fans',
                  concerts: popular,
                  onDetail: (concert) => _openConcert(context, concert),
                ),
                const SizedBox(height: 30),
                _ConcertSection(
                  title: 'Upcoming concerts',
                  subtitle: 'Tandai kalendermu, jangan sampai terlewat',
                  concerts: upcoming,
                  onDetail: (concert) => _openConcert(context, concert),
                ),
                const SizedBox(height: 35),
                _Footer(onNavigate: widget.onNavigate),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openConcert(BuildContext context, Concert concert) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ConcertDetailPage(concert: concert),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 24 : 38),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFFF2EDFF), Color(0xFFFFEFF5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text('YOUR LIVE MUSIC MOMENT',
                      style: TextStyle(
                          color: AppColors.purple,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8)),
                ),
                const SizedBox(height: 15),
                Text(
                  'Find Your Favorite\nK-Pop Concert!',
                  style: TextStyle(
                      fontSize: compact ? 27 : 39,
                      height: 1.12,
                      fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Momen bersama idolamu dimulai dari sini.',
                  style: TextStyle(color: AppColors.muted, fontSize: 13),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.explore_rounded, size: 18),
                  label: const Text('Jelajahi konser'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.purple,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 17, vertical: 14),
                  ),
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: Container(
                height: 205,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      concerts.first.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const _HeroImageFallback(),
                    ),
                    Container(
                      alignment: Alignment.bottomLeft,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withValues(alpha: 0.0),
                            Colors.black.withValues(alpha: 0.65),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: const Text('LIVE IT. LOVE IT. REMEMBER IT.',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({
    required this.tag,
    required this.title,
    required this.description,
    required this.icon,
    required this.colors,
    required this.onTap,
  });

  final String tag;
  final String title;
  final String description;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23),
          gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(tag,
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1)),
                  const SizedBox(height: 5),
                  Text(title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 11)),
                  const SizedBox(height: 7),
                  SizedBox(
                    height: 32,
                    child: FilledButton(
                      onPressed: onTap,
                      style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.purple,
                          padding: const EdgeInsets.symmetric(horizontal: 15)),
                      child: const Text('Buy Now',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Icon(icon, size: 58, color: Colors.white.withValues(alpha: .8)),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroImageFallback extends StatelessWidget {
  const _HeroImageFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.purple, AppColors.pink],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(Icons.music_note_rounded, color: Colors.white, size: 60),
      ),
    );
  }
}

class _ConcertSection extends StatefulWidget {
  const _ConcertSection({
    required this.title,
    required this.subtitle,
    required this.concerts,
    required this.onDetail,
  });

  final String title;
  final String subtitle;
  final List<Concert> concerts;
  final ValueChanged<Concert> onDetail;

  @override
  State<_ConcertSection> createState() => _ConcertSectionState();
}

class _ConcertSectionState extends State<_ConcertSection> {
  static const _collapsedConcertCount = 3;
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final visibleConcerts = _showAll
        ? widget.concerts
        : widget.concerts.take(_collapsedConcertCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title,
                      style: const TextStyle(
                          fontSize: 21, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(widget.subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.muted)),
                ],
              ),
            ),
            if (widget.concerts.length > _collapsedConcertCount)
              TextButton(
                onPressed: () => setState(() => _showAll = !_showAll),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: Text(_showAll ? 'Lihat lebih sedikit' : 'Lihat semua'),
              ),
          ],
        ),
        const SizedBox(height: 15),
        if (widget.concerts.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text('Konser tidak ditemukan. Coba kata kunci lain.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted)),
          )
        else
          SizedBox(
            height: 290,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: visibleConcerts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) => ConcertCard(
                concert: visibleConcerts[index],
                onDetail: () => widget.onDetail(visibleConcerts[index]),
                onBuy: () => widget.onDetail(visibleConcerts[index]),
              ),
            ),
          ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 12,
        children: [
          const Text('K-Pop Ticket  •  Your next favorite moment.',
              style: TextStyle(color: Colors.white, fontSize: 12)),
          Wrap(
            spacing: 5,
            children: [
              TextButton(
                onPressed: () => onNavigate(1),
                child: const Text('About', style: TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () => onNavigate(2),
                child:
                    const Text('Contact', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
