class Concert {
  const Concert({
    required this.group,
    required this.title,
    required this.date,
    required this.venue,
    required this.city,
    required this.imageUrl,
    required this.description,
    required this.startingPrice,
    required this.ticketPrices,
    this.soldOut = false,
    this.popular = false,
  });

  final String group;
  final String title;
  final String date;
  final String venue;
  final String city;
  final String imageUrl;
  final String description;
  final int startingPrice;
  final Map<String, int> ticketPrices;
  final bool soldOut;
  final bool popular;
}

String formatRupiah(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    buffer.write(digits[i]);
    final remaining = digits.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) buffer.write('.');
  }
  return 'Rp$buffer';
}
