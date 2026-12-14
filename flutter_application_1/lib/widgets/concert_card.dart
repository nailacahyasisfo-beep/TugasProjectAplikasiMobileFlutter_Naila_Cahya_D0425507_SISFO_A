import 'package:material_ui/material_ui.dart';

import '../models/concert.dart';
import '../theme.dart';

class ConcertCard extends StatelessWidget {
  const ConcertCard({
    super.key,
    required this.concert,
    required this.onDetail,
    required this.onBuy,
  });

  final Concert concert;
  final VoidCallback onDetail;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 100,
                width: double.infinity,
                child: Image.network(
                  concert.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const _ImageFallback(),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: _Badge(
                  text: concert.soldOut ? 'SOLD OUT' : 'TICKETS AVAILABLE',
                  color: concert.soldOut ? AppColors.muted : AppColors.purple,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  concert.group,
                  style: const TextStyle(
                    color: AppColors.purple,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  concert.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                _IconText(icon: Icons.calendar_month, text: concert.date),
                const SizedBox(height: 2),
                _IconText(
                  icon: Icons.location_on_outlined,
                  text: '${concert.venue}, ${concert.city}',
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Mulai dari',
                        style: TextStyle(fontSize: 10, color: AppColors.muted),
                      ),
                    ),
                    Text(
                      formatRupiah(concert.startingPrice),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: OutlinedButton(
                          onPressed: onDetail,
                          style: OutlinedButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            side: const BorderSide(color: AppColors.purple),
                            foregroundColor: AppColors.purple,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            textStyle: const TextStyle(fontSize: 12),
                          ),
                          child: const Text('Detail'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: FilledButton(
                          onPressed: concert.soldOut ? null : onBuy,
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            backgroundColor: AppColors.purple,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            textStyle: const TextStyle(fontSize: 12),
                          ),
                          child: const Text('Buy Ticket'),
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
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  const _IconText({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.muted),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.purple, AppColors.pink],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.music_note_rounded, color: Colors.white, size: 56),
      ),
    );
  }
}
