import 'package:flutter/material.dart';
import 'package:ebooky/reader/reader_home_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/reader/library_page.dart';

class AchievementsPage extends StatefulWidget {
  const AchievementsPage({super.key});

  @override
  State<AchievementsPage> createState() => _AchievementsPageState();
}

class _AchievementsPageState extends State<AchievementsPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = 0;

  static const int _currentLevel = 5;
  static const String _levelTitle = 'Hikâye Kâşifi';
  static const int _currentXp = 1250;
  static const int _nextLevelXp = 1500;
  static const int _weeklyXp = 210;

  final List<Map<String, dynamic>> _badges = const [
    {
      'icon': Icons.menu_book_outlined,
      'title': 'İlk kitap',
      'subtitle': 'İlk kitabın',
      'status': 'Kazanıldı',
    },
    {
      'icon': Icons.explore_outlined,
      'title': 'Kâşif',
      'subtitle': '3 farklı tür',
      'status': 'Kazanıldı',
    },
    {
      'isNumber': true,
      'numberText': '7',
      'title': 'Seri ustası',
      'subtitle': '7 gün üst üste',
      'status': 'Kazanıldı',
    },
  ];

  final List<Map<String, dynamic>> _leaderboard = const [
    {
      'rank': '1',
      'name': 'Zeynep K.',
      'streak': '14 günlük seri',
      'xp': '420 XP',
      'isCurrentUser': false,
    },
    {
      'rank': '2',
      'name': 'Deniz A.',
      'streak': '10 günlük seri',
      'xp': '360 XP',
      'isCurrentUser': false,
    },
    {
      'rank': '3',
      'name': 'Ece Y.',
      'streak': '8 günlük seri',
      'xp': '280 XP',
      'isCurrentUser': false,
    },
    {
      'rank': '12',
      'name': 'Sen',
      'streak': '7 günlük seri',
      'xp': '210 XP',
      'isCurrentUser': true,
    },
  ];

  String _formatNumberWithDot(int value) {
    final number = value.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < number.length; i++) {
      if (i > 0 && (number.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(number[i]);
    }

    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final double xpRatio = (_currentXp / _nextLevelXp).clamp(0.0, 1.0);

    final int remainingXp = (_nextLevelXp - _currentXp).clamp(0, _nextLevelXp);

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: textDark,
          ),
        ),
        titleSpacing: 0,
        title: const Text(
          'Başarılarım',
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
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Seviyen, rozetlerin ve okuma sıralaman.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 18),

              // Seviye ve XP kartı
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: softPurpleBg.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: primaryPurple,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            '$_currentLevel',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'SEVİYE $_currentLevel',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                  color: primaryPurple,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                _levelTitle,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${_formatNumberWithDot(_currentXp)} / ${_formatNumberWithDot(_nextLevelXp)} XP',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                        Text(
                          '${_currentLevel + 1}. seviye',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            color: textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: xpRatio,
                        minHeight: 7,
                        backgroundColor: surfaceWhite,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          primaryPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bir sonraki seviyeye $remainingXp XP kaldı.',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Rozetlerim
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rozetlerim',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // TODO: Tüm rozetleri görüntüle.
                    },
                    child: const Text(
                      '3 / 8 rozet',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Row(
                children: List.generate(_badges.length, (index) {
                  final badge = _badges[index];

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index < _badges.length - 1 ? 10 : 0,
                      ),
                      child: _buildBadgeCard(badge),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Haftalık sıralama
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Haftalık sıralama',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // TODO: Tüm sıralamayı aç.
                    },
                    child: const Text(
                      'Tümü ›',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Bu hafta $_weeklyXp XP kazandın.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 14),

              // Sıralama kartı
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: borderLight, width: 1),
                ),
                child: Column(
                  children: List.generate(_leaderboard.length, (index) {
                    final entry = _leaderboard[index];
                    final bool isCurrentUser = entry['isCurrentUser'] as bool;
                    final bool isLast = index == _leaderboard.length - 1;

                    if (isCurrentUser) {
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: softPurpleBg.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 32,
                              child: Text(
                                entry['rank'] as String,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: primaryPurple,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry['name'] as String,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    entry['streak'] as String,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 12.5,
                                      color: textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              entry['xp'] as String,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: primaryPurple,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 32,
                                child: Text(
                                  entry['rank'] as String,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: primaryPurple,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry['name'] as String,
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      entry['streak'] as String,
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 12.5,
                                        color: textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                entry['xp'] as String,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                  color: textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!isLast)
                          const Divider(
                            height: 1,
                            thickness: 1,
                            indent: 8,
                            endIndent: 8,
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

  Widget _buildBadgeCard(Map<String, dynamic> badge) {
    final bool isNumber = badge['isNumber'] == true;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderLight, width: 1),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: softPurpleBg.withValues(alpha: 0.72),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: isNumber
                ? Text(
                    badge['numberText'] as String,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: primaryPurple,
                    ),
                  )
                : Icon(
                    badge['icon'] as IconData,
                    size: 24,
                    color: primaryPurple,
                  ),
          ),
          const SizedBox(height: 12),
          Text(
            badge['title'] as String,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: textDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            badge['subtitle'] as String,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11.5,
              color: textMuted,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            badge['status'] as String,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: primaryPurple,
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
              final bool isSelected = _selectedNavIndex == index;
              final item = items[index];

              return GestureDetector(
                onTap: () {
                  if (_selectedNavIndex == index) return;

                  setState(() => _selectedNavIndex = index);

                  Widget page;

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
                    MaterialPageRoute(builder: (context) => page),
                  );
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
