import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color midPurple = Color(0xFFA584E8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedPeriodIndex = 0; // 0: Hafta, 1: Ay, 2: Yıl
  int _selectedNavIndex = 0;

  final List<Map<String, dynamic>> _periodData = const [
    {
      'duration': '210 dk',
      'pages': '126',
      'streak': '7 gün',
      'chartTitle': 'Haftalık okuma',
      'chartSubtitle': 'Bu hafta · 3 saat 30 dakika',
      'averageText': 'Günlük ortalama: 30 dakika',
      'maxBar': 60.0,
      'highlightIndex': 6,
      'bars': [
        {'label': 'Pzt', 'value': 20},
        {'label': 'Sal', 'value': 30},
        {'label': 'Çar', 'value': 25},
        {'label': 'Per', 'value': 40},
        {'label': 'Cum', 'value': 15},
        {'label': 'Cmt', 'value': 35},
        {'label': 'Paz', 'value': 45},
      ],
    },
    {
      'duration': '840 dk',
      'pages': '512',
      'streak': '19 gün',
      'chartTitle': 'Aylık okuma',
      'chartSubtitle': 'Bu ay · 14 saat',
      'averageText': 'Günlük ortalama: 28 dakika',
      'maxBar': 300.0,
      'highlightIndex': 2,
      'bars': [
        {'label': '1.H', 'value': 180},
        {'label': '2.H', 'value': 210},
        {'label': '3.H', 'value': 250},
        {'label': '4.H', 'value': 200},
      ],
    },
    {
      'duration': '6.420 dk',
      'pages': '3.840',
      'streak': '42 gün',
      'chartTitle': 'Yıllık okuma',
      'chartSubtitle': 'Bu yıl · 107 saat',
      'averageText': 'Aylık ortalama: 535 dakika',
      'maxBar': 800.0,
      'highlightIndex': 3,
      'bars': [
        {'label': 'Oca', 'value': 420},
        {'label': 'Şub', 'value': 510},
        {'label': 'Mar', 'value': 480},
        {'label': 'Nis', 'value': 640},
        {'label': 'May', 'value': 560},
        {'label': 'Haz', 'value': 590},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final current = _periodData[_selectedPeriodIndex];
    final List<Map<String, dynamic>> bars =
    List<Map<String, dynamic>>.from(current['bars'] as List);
    final double maxBar = current['maxBar'] as double;
    final int highlightIndex = current['highlightIndex'] as int;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgLight,
        appBar: AppBar(
          backgroundColor: bgLight,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {
              // TODO: Önceki ekrana geri dön
            },
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 28,
              color: textDark,
            ),
          ),
          titleSpacing: 0,
          title: const Text(
            'İstatistiklerim',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: textDark,
            ),
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Her sayfada biraz daha ileriye.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Hafta / Ay / Yıl seçici
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: softPurpleBg.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: List.generate(3, (index) {
                      final labels = ['Hafta', 'Ay', 'Yıl'];
                      final isSelected = _selectedPeriodIndex == index;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _selectedPeriodIndex = index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 9),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? surfaceWhite
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              labels[index],
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected ? primaryPurple : textMuted,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 18),

                // 3'lü özet kartları
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        value: current['duration'] as String,
                        label: 'Okuma süresi',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildSummaryCard(
                        value: current['pages'] as String,
                        label: 'Okunan sayfa',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildSummaryCard(
                        value: current['streak'] as String,
                        label: 'Okuma serisi',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Haftalık / Dönemsel okuma grafik kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current['chartTitle'] as String,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        current['chartSubtitle'] as String,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sütun grafiği alanı
                      SizedBox(
                        height: 148,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Sol eksen etiketleri
                            SizedBox(
                              width: 28,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    maxBar.toInt().toString(),
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 11,
                                      color: textMuted,
                                    ),
                                  ),
                                  Text(
                                    (maxBar * 2 / 3).round().toString(),
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 11,
                                      color: textMuted,
                                    ),
                                  ),
                                  Text(
                                    (maxBar / 3).round().toString(),
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 11,
                                      color: textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),

                            // Sütunlar
                            Expanded(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: List.generate(bars.length, (index) {
                                  final bar = bars[index];
                                  final int val = bar['value'] as int;
                                  final double ratio =
                                      (val / maxBar).clamp(0.08, 1.0);
                                  final bool isHighlighted =
                                      index == highlightIndex;

                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        '$val',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 11.5,
                                          fontWeight: isHighlighted
                                              ? FontWeight.w700
                                              : FontWeight.w600,
                                          color: isHighlighted
                                              ? primaryPurple
                                              : textMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        width: 30,
                                        height: 92 * ratio,
                                        decoration: BoxDecoration(
                                          color: isHighlighted
                                              ? primaryPurple
                                              : softPurpleBg,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        bar['label'] as String,
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 11.5,
                                          color: textMuted,
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        current['averageText'] as String,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12.5,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Yıllık okuma hedefim kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: softPurpleBg.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Yıllık okuma hedefim',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12 / 24 kitap',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                          Text(
                            '%50',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: 0.5,
                          minHeight: 8,
                          backgroundColor: surfaceWhite,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            primaryPurple,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Hedefine ulaşmak için 12 kitap daha.',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // En çok okuduğum türler kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'En çok okuduğum türler',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Oransal tür dağılım çubuğu
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          height: 10,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 50,
                                child: Container(color: primaryPurple),
                              ),
                              const SizedBox(width: 2),
                              Expanded(
                                flex: 30,
                                child: Container(color: midPurple),
                              ),
                              const SizedBox(width: 2),
                              Expanded(
                                flex: 20,
                                child: Container(color: softPurpleBg),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tür yüzdeleri
                      Row(
                        children: [
                          Expanded(
                            child: _buildGenreStat(
                              dotColor: primaryPurple,
                              genre: 'Fantastik',
                              percent: '%50',
                            ),
                          ),
                          Expanded(
                            child: _buildGenreStat(
                              dotColor: midPurple,
                              genre: 'Roman',
                              percent: '%30',
                            ),
                          ),
                          Expanded(
                            child: _buildGenreStat(
                              dotColor: softPurpleBg,
                              genre: 'Diğer',
                              percent: '%20',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(),
      ),
    );
  }

  Widget _buildSummaryCard({required String value, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderLight, width: 1),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: primaryPurple,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreStat({
    required Color dotColor,
    required String genre,
    required String percent,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              genre,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                color: textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          percent,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Keşfet', 'icon': Icons.explore_outlined},
      {'label': 'Dükkan', 'icon': Icons.storefront_outlined},
      {'label': 'Sepet', 'icon': Icons.shopping_cart_outlined},
      {'label': 'Kitaplığım', 'icon': Icons.menu_book_outlined},
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: borderLight, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedNavIndex == index;
              final item = items[index];
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedNavIndex = index);
                },
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? chipBg : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: 22,
                        color: isSelected ? primaryPurple : textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? primaryPurple : textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}