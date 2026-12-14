import 'package:material_ui/material_ui.dart';

import '../data/concerts.dart';
import '../models/concert.dart';
import '../theme.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({
    super.key,
    required this.concert,
    required this.initialCategory,
  });

  final Concert concert;
  final String initialCategory;

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  late String _category;
  int _quantity = 1;

  int get _total => widget.concert.ticketPrices[_category]! * _quantity;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pemesanan tiket'),
        backgroundColor: AppColors.background,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
              children: [
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: AppColors.lavender,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.concert.group,
                          style: const TextStyle(
                              color: AppColors.purple,
                              fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(widget.concert.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 17)),
                      const SizedBox(height: 4),
                      Text('${widget.concert.date} • ${widget.concert.city}',
                          style: const TextStyle(
                              color: AppColors.muted, fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(height: 23),
                const Text('Data pemesan',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 13),
                _input(
                  controller: _nameController,
                  label: 'Nama lengkap',
                  icon: Icons.person_outline_rounded,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Nama wajib diisi'
                      : null,
                ),
                const SizedBox(height: 12),
                _input(
                  controller: _emailController,
                  label: 'Email',
                  icon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(value.trim())) {
                      return 'Masukkan alamat email yang valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _input(
                  controller: _phoneController,
                  label: 'Nomor telepon',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (value) => value == null ||
                          value.trim().replaceAll(RegExp(r'\D'), '').length < 8
                      ? 'Masukkan nomor telepon yang valid'
                      : null,
                ),
                const SizedBox(height: 23),
                const Text('Detail tiket',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Kategori tiket',
                    prefixIcon: Icon(Icons.confirmation_number_outlined),
                  ),
                  items: ticketCategories
                      .map((category) => DropdownMenuItem(
                            value: category,
                            child: Text(
                              '$category — ${formatRupiah(widget.concert.ticketPrices[category]!)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _category = value);
                  },
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Expanded(child: Text('Jumlah tiket')),
                      IconButton(
                        tooltip: 'Kurangi tiket',
                        onPressed: _quantity > 1
                            ? () => setState(() => _quantity--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline_rounded),
                      ),
                      Text('$_quantity',
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 16)),
                      IconButton(
                        tooltip: 'Tambah tiket',
                        onPressed: _quantity < 6
                            ? () => setState(() => _quantity++)
                            : null,
                        icon: const Icon(Icons.add_circle_outline_rounded),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total pembayaran',
                          style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 7),
                      Text(formatRupiah(_total),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _confirmOrder,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Konfirmasi pesanan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
    );
  }

  void _confirmOrder() {
    if (!_formKey.currentState!.validate()) return;
    final orderId =
        'KPT${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => OrderConfirmationPage(
          orderId: orderId,
          concert: widget.concert,
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          category: _category,
          quantity: _quantity,
          total: _total,
        ),
      ),
    );
  }
}

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({
    super.key,
    required this.orderId,
    required this.concert,
    required this.name,
    required this.email,
    required this.category,
    required this.quantity,
    required this.total,
  });

  final String orderId;
  final Concert concert;
  final String name;
  final String email;
  final String category;
  final int quantity;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: [
                  Container(
                    width: 82,
                    height: 82,
                    decoration: const BoxDecoration(
                        color: Color(0xFFE9F8EF), shape: BoxShape.circle),
                    child: const Icon(Icons.check_rounded,
                        color: Color(0xFF29985B), size: 45),
                  ),
                  const SizedBox(height: 18),
                  const Text('Pesanan berhasil!',
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  const Text(
                    'Simpan ringkasan ini sebagai bukti pemesanan tiketmu.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.ink.withValues(alpha: .06),
                            blurRadius: 20,
                            offset: const Offset(0, 7)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(orderId,
                              style: const TextStyle(
                                  color: AppColors.purple,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5)),
                        ),
                        const Divider(height: 28),
                        _SummaryRow(label: 'Konser', value: concert.title),
                        _SummaryRow(label: 'Pemesan', value: name),
                        _SummaryRow(label: 'Email', value: email),
                        _SummaryRow(
                            label: 'Tiket', value: '$category × $quantity'),
                        const Divider(height: 24),
                        _SummaryRow(
                            label: 'Total pembayaran',
                            value: formatRupiah(total),
                            bold: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        FilledButton.icon(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => TicketViewPage(
                                orderId: orderId,
                                concert: concert,
                                name: name,
                                category: category,
                                quantity: quantity,
                              ),
                            ),
                          ),
                          icon: const Icon(Icons.confirmation_number_outlined),
                          label: const Text('Lihat tiket saya'),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: () => Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            side: const BorderSide(color: AppColors.purple),
                          ),
                          child: const Text('Kembali ke beranda'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TicketViewPage extends StatefulWidget {
  const TicketViewPage({
    super.key,
    required this.orderId,
    required this.concert,
    required this.name,
    required this.category,
    required this.quantity,
  });

  final String orderId;
  final Concert concert;
  final String name;
  final String category;
  final int quantity;

  @override
  State<TicketViewPage> createState() => _TicketViewPageState();
}

class _TicketViewPageState extends State<TicketViewPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Ticket'),
        backgroundColor: AppColors.background,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemCount: widget.quantity,
                  itemBuilder: (context, index) => SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: _TicketCard(
                      ticketNumber: index + 1,
                      quantity: widget.quantity,
                      orderId: widget.orderId,
                      concert: widget.concert,
                      name: widget.name,
                      category: widget.category,
                    ),
                  ),
                ),
              ),
              if (widget.quantity > 1)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      widget.quantity,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        height: 7,
                        width: index == _currentPage ? 20 : 7,
                        decoration: BoxDecoration(
                          color: index == _currentPage
                              ? AppColors.purple
                              : AppColors.purple.withValues(alpha: .22),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).popUntil((route) => route.isFirst),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.purple,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(color: AppColors.purple),
                    ),
                    child: const Text('Kembali ke beranda'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard({
    required this.ticketNumber,
    required this.quantity,
    required this.orderId,
    required this.concert,
    required this.name,
    required this.category,
  });

  final int ticketNumber;
  final int quantity;
  final String orderId;
  final Concert concert;
  final String name;
  final String category;

  @override
  Widget build(BuildContext context) {
    final ticketCode =
        '$orderId-${ticketNumber.toString().padLeft(2, '0')}';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: .10),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Stack(
              children: [
                Image.network(
                  concert.imageUrl,
                  height: 190,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 190,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.purple, AppColors.pink],
                      ),
                    ),
                    child: const Icon(
                      Icons.music_note_rounded,
                      color: Colors.white,
                      size: 72,
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  top: 16,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF29985B),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'TIKET AKTIF',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(concert.group.toUpperCase(),
                    style: const TextStyle(
                        color: AppColors.purple,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1)),
                const SizedBox(height: 5),
                Text(concert.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _TicketInfo(
                        icon: Icons.calendar_month_outlined,
                        label: 'Tanggal',
                        value: concert.date,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _TicketInfo(
                        icon: Icons.confirmation_number_outlined,
                        label: 'Kategori',
                        value: category,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _TicketInfo(
                  icon: Icons.location_on_outlined,
                  label: 'Lokasi',
                  value: '${concert.venue}, ${concert.city}',
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Atas nama',
                              style: TextStyle(
                                  color: AppColors.muted, fontSize: 11)),
                          const SizedBox(height: 3),
                          Text(name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800, fontSize: 13)),
                          const SizedBox(height: 12),
                          const Text('Nomor pesanan',
                              style: TextStyle(
                                  color: AppColors.muted, fontSize: 11)),
                          const SizedBox(height: 3),
                          Text(ticketCode,
                              style: const TextStyle(
                                  color: AppColors.purple,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: .5)),
                          const SizedBox(height: 12),
                          Text('Tiket $ticketNumber dari $quantity',
                              style: const TextStyle(
                                  color: AppColors.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 96,
                      height: 96,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: AppColors.ink.withValues(alpha: .08)),
                      ),
                      child: _TicketQr(ticketCode: ticketCode),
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

class _TicketInfo extends StatelessWidget {
  const _TicketInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: AppColors.purple),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 10)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketQr extends StatelessWidget {
  const _TicketQr({required this.ticketCode});

  final String ticketCode;

  @override
  Widget build(BuildContext context) {
    var seed = 0;
    for (final codeUnit in ticketCode.codeUnits) {
      seed = (seed * 31 + codeUnit) & 0x3fffffff;
    }

    return CustomPaint(
      painter: _QrPainter(seed: seed),
    );
  }
}

class _QrPainter extends CustomPainter {
  const _QrPainter({required this.seed});

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.ink;
    const gridSize = 9;
    final cell = size.width / gridSize;
    var value = seed;

    for (var row = 0; row < gridSize; row++) {
      for (var column = 0; column < gridSize; column++) {
        value = (value * 1103515245 + 12345) & 0x7fffffff;
        final inFinderTopLeft = row < 3 && column < 3;
        final inFinderTopRight = row < 3 && column > gridSize - 4;
        final inFinderBottomLeft = row > gridSize - 4 && column < 3;
        final shouldDraw = inFinderTopLeft ||
            inFinderTopRight ||
            inFinderBottomLeft ||
            value % 3 != 0;

        if (shouldDraw) {
          canvas.drawRect(
            Rect.fromLTWH(
              column * cell,
              row * cell,
              cell * .82,
              cell * .82,
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) =>
      oldDelegate.seed != seed;
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(
      {required this.label, required this.value, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(color: AppColors.muted, fontSize: 13)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.right,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: bold ? FontWeight.w900 : FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
