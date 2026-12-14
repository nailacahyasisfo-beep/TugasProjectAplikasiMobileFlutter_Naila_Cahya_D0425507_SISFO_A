import 'package:flutter_test/flutter_test.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/data/concerts.dart';
import 'package:flutter_application_1/pages/booking_page.dart';

void main() {
  testWidgets('landing page and main navigation render', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const KPopTicketApp());
    await tester.pumpAndSettle();

    expect(find.text('K-Pop Ticket'), findsOneWidget);
    expect(find.textContaining('Find Your Favorite'), findsOneWidget);
    expect(find.text('Popular concerts'), findsOneWidget);

    await tester.ensureVisible(find.text('Lihat semua').first);
    await tester.tap(find.text('Lihat semua').first);
    await tester.pumpAndSettle();
    expect(find.text('Lihat lebih sedikit'), findsOneWidget);

    await tester.tap(find.byTooltip('Navigasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About').last);
    await tester.pumpAndSettle();
    expect(find.text('Tentang K-Pop Ticket'), findsOneWidget);

    await tester.tap(find.byTooltip('Navigasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact').last);
    await tester.pumpAndSettle();
    expect(find.text('hello@kpop-ticket.id'), findsOneWidget);
    expect(find.text('Kirim pesan').last, findsOneWidget);
  });

  testWidgets('booking calculates total and confirms the order', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: BookingPage(concert: concerts.first, initialCategory: 'Festival'),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Rina Fans');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'rina@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '081234567890');
    await tester.tap(find.byTooltip('Tambah tiket'));
    await tester.pump();

    expect(find.text('Rp3.700.000'), findsOneWidget);

    await tester.ensureVisible(find.text('Konfirmasi pesanan'));
    await tester.tap(find.text('Konfirmasi pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan berhasil!'), findsOneWidget);
    expect(find.text('Festival × 2'), findsOneWidget);
    expect(find.text('Rp3.700.000'), findsOneWidget);

    await tester.ensureVisible(find.text('Lihat tiket saya'));
    await tester.tap(find.text('Lihat tiket saya'));
    await tester.pumpAndSettle();

    expect(find.text('E-Ticket'), findsOneWidget);
    expect(find.text('TIKET AKTIF'), findsOneWidget);
    expect(find.text('BTS WORLD TOUR: ARIRANG'), findsOneWidget);
    expect(find.text('Tiket 1 dari 2'), findsOneWidget);
  });
}
