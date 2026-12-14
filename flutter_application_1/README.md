# K-Pop Ticket

Aplikasi Flutter demo untuk menemukan konser K-Pop, melihat detail dan kategori tiket, lalu mengisi pemesanan dengan ringkasan total otomatis.

## Menjalankan dari VS Code

1. Pasang Flutter SDK dan ekstensi **Flutter** (Dart) di VS Code.
2. Buka folder proyek ini, lalu pilih emulator/perangkat dari device selector.
3. Buka terminal VS Code dan jalankan:

   ```sh
   flutter pub get
   flutter run
   ```

4. Untuk validasi kode dan widget test:

   ```sh
   flutter analyze
   flutter test
   ```

Tekan `F5` untuk menjalankan melalui debugger VS Code setelah perangkat dipilih.

## Struktur

```text
lib/
  data/concerts.dart
  models/concert.dart
  pages/
    about_page.dart
    booking_page.dart
    concert_detail_page.dart
    contact_page.dart
    home_page.dart
  widgets/concert_card.dart
  main.dart
  theme.dart
```

Data konser dan transaksi masih berupa demo lokal (belum terhubung ke backend/pembayaran). Foto konser memerlukan koneksi internet; aplikasi menyediakan tampilan cadangan bila gambar gagal dimuat.

## Atribusi gambar konser

Foto konser di kartu dan halaman detail diambil dari Wikimedia Commons. Gambar dimuat dari sumber daring dan memerlukan koneksi internet.

- BTS — [BTS at Incheon Hallyu Concert](https://commons.wikimedia.org/wiki/File:BTS_at_Incheon_Hallyu_Concert,_17_September_2014.jpg), Taehyung's Moment, CC BY 4.0.
- BLACKPINK — [Blackpink Amsterdam concert](https://commons.wikimedia.org/wiki/File:20190518_Blackpink_Amsterdam_concert_10.jpg), Robbie Klinkenberg, CC BY-SA 4.0.
- SEVENTEEN — [Be The Sun in Singapore](https://commons.wikimedia.org/wiki/File:Seventeen_Be_The_Sun_in_Singapore_221013.png), Orangesclub, CC BY 4.0.
- TWICE — [Jeongyeon at This Is For World Tour](https://commons.wikimedia.org/wiki/File:Jeongyeon_opening_remarks_at_the_Twice_This_Is_For_World_Tour_in_Vancouver,_January_9,_2026.jpg), Yuet Man Lee, CC BY-SA 4.0.
- Stray Kids — [DominATE concert](https://commons.wikimedia.org/wiki/File:DominATE.jpg), Stay1204, CC BY 4.0.

Nama grup dan konser adalah data contoh aplikasi; foto hanya ilustrasi konser terkait dan bukan materi promosi resmi.
