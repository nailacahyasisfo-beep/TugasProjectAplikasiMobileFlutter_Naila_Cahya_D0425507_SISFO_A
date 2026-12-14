import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(
                      colors: [AppColors.purple, AppColors.pink],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.favorite_rounded,
                          color: Colors.white, size: 34),
                      SizedBox(height: 17),
                      Text('Your favorite music,\none unforgettable moment.',
                          style: TextStyle(
                              color: Colors.white,
                              height: 1.15,
                              fontSize: 30,
                              fontWeight: FontWeight.w900)),
                      SizedBox(height: 12),
                      Text(
                        'Tentang K-Pop Ticket',
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text('Dekatkan kamu dengan panggung impian',
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                const Text(
                  'K-Pop Ticket adalah platform demo pemesanan tiket konser yang dibuat untuk membantu para fans menemukan konser favorit, membandingkan kategori tiket, dan melakukan pemesanan dengan alur yang mudah. Semua momen terbaik bersama idolamu dimulai dari pengalaman membeli tiket yang nyaman.',
                  style: TextStyle(
                      color: AppColors.muted, height: 1.65, fontSize: 14),
                ),
                const SizedBox(height: 25),
                const Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: [
                    _FeatureCard(
                      icon: Icons.search_rounded,
                      title: 'Mudah ditemukan',
                      description:
                          'Cari konser berdasarkan grup, nama acara, atau kota.',
                    ),
                    _FeatureCard(
                      icon: Icons.confirmation_number_rounded,
                      title: 'Pilihan tiket lengkap',
                      description:
                          'Bandingkan kategori tiket dan harga dalam satu tempat.',
                    ),
                    _FeatureCard(
                      icon: Icons.verified_user_rounded,
                      title: 'Alur yang praktis',
                      description:
                          'Pesan tiket dan dapatkan ringkasan pesanan dengan cepat.',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'K-Pop Ticket merupakan aplikasi contoh. Konser, harga, dan pemesanan yang ditampilkan menggunakan data demo.',
                  style: TextStyle(
                      color: AppColors.muted, fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SizedBox(
      width: width > 750 ? 300 : width > 500 ? 250 : double.infinity,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: AppColors.ink.withValues(alpha: .05),
                blurRadius: 16,
                offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.purple, size: 27),
            const SizedBox(height: 13),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 6),
            Text(description,
                style: const TextStyle(
                    color: AppColors.muted, fontSize: 12, height: 1.5)),
          ],
        ),
      ),
    );
  }
}
