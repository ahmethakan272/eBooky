
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:ebooky/reader/reader_home_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/reader/library_page.dart';
import 'package:ebooky/reader/statistics_page.dart';
import 'package:ebooky/reader/notes_vocabulary_page.dart';
import 'package:ebooky/reader/payment_history_page.dart';
import 'package:ebooky/reader/author_application_page.dart';
import 'package:ebooky/common/settings.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = -1;

  static const int _booksRead = 12;
  static const int _readingHours = 48;
  static const int _streakDays = 7;
  static const int _yearlyGoalTarget = 24;

  final List<Map<String, String>> _menuItems = const [
    {
      'title': 'İstatistiklerim',
      'subtitle': 'Okuma yolculuğunu keşfet',
      'routeHint': 'statistics',
    },
    {
      'title': 'Kaydettiğim alıntılar',
      'subtitle': 'En sevdiğin satırlar',
      'routeHint': 'quotes',
    },
    {
      'title': 'Hesap ayarları',
      'subtitle': 'Tercihler ve gizlilik',
      'routeHint': 'settings',
    },
    {
      'title': 'Ödeme Geçmişi',
      'subtitle': 'Satın almaların ve ödeme kayıtların',
      'routeHint': 'payment_history',
    },
    {
      'title': 'Yazar Başvurusu Yap',
      'subtitle': 'Hikâyelerini okurlarla buluştur',
      'routeHint': 'author_application',
    },
    {
      'title': 'Yazar Moduna Geç',
      'subtitle': 'Onaylı yazar hesabına geçiş yap',
      'routeHint': 'author_mode',
    },
    {
      'title': 'Çıkış Yap',
      'subtitle': 'Hesabından güvenli şekilde çıkış yap',
      'routeHint': 'logout',
    },
  ];

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Çıkış yapılırken hata oluştu: $e'),
        ),
      );
    }
  }

  void _openMenuPage(String? routeHint) {
    Widget? page;

    switch (routeHint) {
      case 'statistics':
        page = const ReadingStatisticsPage();
        break;

      case 'quotes':
        page = const NotesVocabularyPage();
        break;

      case 'settings':
        page = const SettingsPage();
        break;

      case 'payment_history':
        page = const PaymentHistoryPage();
        break;

      case 'author_application':
        page = const AuthorApplicationPage();
        break;

      case 'author_mode':
        _showAuthorModeMessage();
        return;

      case 'logout':
        _logout();
        return;
    }

    if (page != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page!),
      );
    }
  }

  void _showAuthorModeMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Yazar moduna geçiş için başvurunun onaylanması gerekiyor.',
        ),
      ),
    );
  }

  void _onNavTap(int index) {
    if (index == _selectedNavIndex) return;

    late final Widget page;

    switch (index) {
      case 0:
        page = const ReaderHomePage();
        break;
      case 1:
        page = const ExplorePage();
        break;
      case 2:
        page = const StorePage();
        break;
      case 3:
        page = const CartPage();
        break;
      case 4:
        page = const LibraryPage();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double goalRatio =
        (_booksRead / _yearlyGoalTarget).clamp(0.0, 1.0);
    final int goalPercent = (goalRatio * 100).round();

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: textDark,
          ),
        ),
        titleSpacing: 0,
        title: const Text(
          'Profil',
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
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 26,
                ),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: borderLight, width: 1),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.auto_stories_rounded,
                      size: 46,
                      color: primaryPurple,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Merhaba, Okur!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Her kitap, yeni bir yolculuk.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Kitap tutkunu',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: primaryPurple,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      value: '$_booksRead',
                      label: 'Okunan kitap',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatCard(
                      value: '$_readingHours',
                      label: 'Okuma saati',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatCard(
                      value: '$_streakDays gün',
                      label: 'Okuma serisi',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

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
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$_booksRead / $_yearlyGoalTarget kitap',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                        Text(
                          '%$goalPercent',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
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
                        value: goalRatio,
                        minHeight: 7,
                        backgroundColor: surfaceWhite,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(
                          primaryPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Harika gidiyorsun, yolun yarısındasın!',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.5,
                        color: textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: borderLight, width: 1),
                ),
                child: Column(
                  children: List.generate(_menuItems.length, (index) {
                    final item = _menuItems[index];
                    final isLast = index == _menuItems.length - 1;
                    final isLogout = item['routeHint'] == 'logout';

                    return Column(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.vertical(
                            top: index == 0
                                ? const Radius.circular(22)
                                : Radius.zero,
                            bottom: isLast
                                ? const Radius.circular(22)
                                : Radius.zero,
                          ),
                          onTap: () {
                            _openMenuPage(item['routeHint']);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 15,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['title']!,
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: isLogout
                                              ? Colors.red
                                              : textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        item['subtitle']!,
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12.5,
                                          color: textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  isLogout
                                      ? Icons.logout_rounded
                                      : Icons.chevron_right_rounded,
                                  size: 22,
                                  color: isLogout
                                      ? Colors.red
                                      : textMuted,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (!isLast)
                          const Divider(
                            height: 1,
                            thickness: 1,
                            indent: 18,
                            endIndent: 18,
                            color: borderLight,
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 8,
      ),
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
              fontSize: 20,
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
            horizontal: 10,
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
