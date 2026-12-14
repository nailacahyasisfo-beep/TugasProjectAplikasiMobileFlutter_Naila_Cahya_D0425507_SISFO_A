import 'package:material_ui/material_ui.dart';

import '../data/concerts.dart';
import '../models/concert.dart';
import '../theme.dart';
import 'booking_page.dart';

class ConcertDetailPage extends StatefulWidget {
  const ConcertDetailPage({super.key, required this.concert});

  final Concert concert;

  @override
  State<ConcertDetailPage> createState() => _ConcertDetailPageState();
}

class _ConcertDetailPageState extends State<ConcertDetailPage> {
  String _category = 'Festival';

  @override
  Widget build(BuildContext context) {
    final concert = widget.concert;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail konser'),
        backgroundColor: AppColors.background,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.network(
                  concert.imageUrl,
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 280,
                    color: AppColors.lavender,
                    child: const Icon(Icons.music_note_rounded,
                        color: AppColors.purple, size: 80),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(concert.group.toUpperCase(),
                  style: const TextStyle(
                      color: AppColors.purple,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1)),
              const SizedBox(height: 6),
              Text(concert.title,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              _DetailInfo(
                  icon: Icons.calendar_month_outlined,
                  title: 'Tanggal',
                  text: concert.date),
              _DetailInfo(
                  icon: Icons.location_on_outlined,
                  title: 'Lokasi',
                  text: '${concert.venue}, ${concert.city}'),
              const SizedBox(height: 12),
              Text(concert.description,
                  style: const TextStyle(
                      color: AppColors.muted, height: 1.6, fontSize: 14)),
              const SizedBox(height: 25),
              const Text('Pilih kategori tiket',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              ...ticketCategories.map((category) {
                final selected = _category == category;
                final price = concert.ticketPrices[category]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Material(
                    color: selected ? AppColors.lavender : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () => setState(() => _category = category),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: selected
                                ? AppColors.purple
                                : Colors.black.withValues(alpha: .06),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              color: selected
                                  ? AppColors.purple
                                  : AppColors.muted,
                              size: 20,
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                                child: Text(category,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700))),
                            Text(formatRupiah(price),
                                style: const TextStyle(
                                    color: AppColors.purple,
                                    fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 11),
              FilledButton(
                onPressed: concert.soldOut
                    ? null
                    : () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => BookingPage(
                              concert: concert,
                              initialCategory: _category,
                            ),
                          ),
                        ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Pesan tiket'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailInfo extends StatelessWidget {
  const _DetailInfo(
      {required this.icon, required this.title, required this.text});

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 7),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.purple),
          const SizedBox(width: 8),
          Text('$title: ',
              style: const TextStyle(
                  color: AppColors.muted, fontWeight: FontWeight.w600)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
