
import 'package:flutter/material.dart';

import 'package:ebooky/publisher/author_home_page.dart';
import 'package:ebooky/publisher/author_books_page.dart';
import 'package:ebooky/publisher/author_payments_page.dart';
import 'package:ebooky/publisher/author_profile_page.dart';
import 'package:ebooky/common/notifications.dart';

class AuthorStatisticsPage extends StatefulWidget {
  const AuthorStatisticsPage({super.key});

  @override
  State<AuthorStatisticsPage> createState() =>
      _AuthorStatisticsPageState();
}

class _AuthorStatisticsPageState extends State<AuthorStatisticsPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = 2;
  int _selectedPeriodIndex = 0;
  int _selectedBookFilterIndex = 0;
  String? _reportStatus;

  final List<String> _periods = const [
    'Kasım 2026',
    'Ekim 2026',
    'Eylül 2026',
  ];

  final List<String> _bookFilters = const [
    'Tüm kitaplar',
    'Mor Krallık',
    'Ay Bahçesi',
    'Sessiz Kıyı',
  ];

  final List<Map<String, dynamic>> _monthlyTrend = const [
    {'month': 'Haz', 'ratio': 0.36, 'highlighted': false},
    {'month': 'Tem', 'ratio': 0.56, 'highlighted': false},
    {'month': 'Ağu', 'ratio': 0.44, 'highlighted': false},
    {'month': 'Eyl', 'ratio': 0.72, 'highlighted': false},
    {'month': 'Eki', 'ratio': 0.64, 'highlighted': false},
    {'month': 'Kas', 'ratio': 0.96, 'highlighted': true},
  ];

  final List<Map<String, String>> _topBooks = const [
    {'title': 'Mor Krallık', 'reads': '8.240'},
    {'title': 'Ay Bahçesi', 'reads': '2.860'},
    {'title': 'Sessiz Kıyı', 'reads': '1.380'},
    {'title': 'Toplam okunma', 'reads': '12.480'},
  ];

  // Bildirim geçmişi
  void _openNotificationsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotificationsPage(),
      ),
    );
  }

  // Yazar profili
  void _openProfilePage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AuthorProfilePage(),
      ),
    );
  }

  // Ana sayfa
  void _openHomePage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const AuthorHomePage(),
      ),
    );
  }

  // Kitaplarım
  void _openBooksPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const AuthorBooksPage(),
      ),
    );
  }

  // Ödemelerim
  void _openPaymentsPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const AuthorPaymentsPage(),
      ),
    );
  }

  // Alt menü navigasyonu
  void _onNavTap(int index) {
    switch (index) {
      case 0:
        _openHomePage();
        break;
      case 1:
        _openBooksPage();
        break;
      case 2:
        setState(() {
          _selectedNavIndex = 2;
        });
        break;
      case 3:
        _openPaymentsPage();
        break;
    }
  }

  void _cyclePeriod() {
    setState(() {
      _selectedPeriodIndex =
          (_selectedPeriodIndex + 1) % _periods.length;
      _reportStatus = null;
    });
  }

  void _cycleBookFilter() {
    setState(() {
      _selectedBookFilterIndex =
          (_selectedBookFilterIndex + 1) % _bookFilters.length;
      _reportStatus = null;
    });
  }

  void _downloadReport() {
    setState(() {
      _reportStatus =
          '${_periods[_selectedPeriodIndex]} • ${_bookFilters[_selectedBookFilterIndex]} istatistik raporu hazırlandı.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: chipBg,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      size: 21,
                      color: primaryPurple,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _openNotificationsPage,
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 24,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: _openProfilePage,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: chipBg,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.person_outline_rounded,
                            size: 21,
                            color: textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const Text(
                'Satış ve Okunma İstatistikleri',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: textDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Kitaplarının performansını tek yerden izle.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 16),

              // Dönem ve kitap filtreleri
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GestureDetector(
                    onTap: _cyclePeriod,
                    child: _buildFilterChip(
                      _periods[_selectedPeriodIndex],
                    ),
                  ),
                  GestureDetector(
                    onTap: _cycleBookFilter,
                    child: _buildFilterChip(
                      _bookFilters[_selectedBookFilterIndex],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Gelir ve satış kartları
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      title: 'Toplam gelir',
                      value: '₺18.420',
                      change: '↑ %12,6',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSummaryCard(
                      title: 'Satılan kitap',
                      value: '248',
                      change: '↑ %8,3',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Okunma eğilimi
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
                      'Okunma eğilimi',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '12.480 okunma',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            color: textMuted,
                          ),
                        ),
                        Text(
                          'Son 6 ay',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      height: 140,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: _monthlyTrend.map((item) {
                          final double ratio = item['ratio'] as double;
                          final bool isHighlighted =
                              item['highlighted'] as bool;

                          final double barHeight =
                              (108.0 * ratio).clamp(36.0, 108.0);

                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 34,
                                height: barHeight,
                                decoration: BoxDecoration(
                                  color: isHighlighted
                                      ? const Color(0xFF7344D6)
                                      : chipBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item['month'] as String,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11.5,
                                  color: textMuted,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // En çok okunanlar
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
                      'En çok okunanlar',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...List.generate(_topBooks.length, (index) {
                      final row = _topBooks[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index < _topBooks.length - 1 ? 12 : 0,
                        ),
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              row['title']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                color: textMuted,
                              ),
                            ),
                            Text(
                              row['reads']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: textDark,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Raporu indir
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _downloadReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: softPurpleBg,
                    foregroundColor: primaryPurple,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Raporu İndir',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              if (_reportStatus != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _reportStatus!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: primaryPurple,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildAuthorBottomNavBar(),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: chipBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: primaryPurple,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.arrow_drop_down_rounded,
            size: 16,
            color: primaryPurple,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String change,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              color: textMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            change,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: primaryPurple,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Kitaplarım', 'icon': Icons.menu_book_outlined},
      {'label': 'İstatistik', 'icon': Icons.bar_chart_rounded},
      {
        'label': 'Ödemelerim',
        'icon': Icons.account_balance_wallet_outlined,
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        border: Border(
          top: BorderSide(color: borderLight, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedNavIndex == index;
              final item = items[index];

              return GestureDetector(
                onTap: () => _onNavTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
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
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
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
