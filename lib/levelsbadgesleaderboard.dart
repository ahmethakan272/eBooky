import 'package:flutter/material.dart';

void main() {
  runApp(const LeaderBoard());
}

class LeaderBoard extends StatefulWidget {
  const LeaderBoard({super.key});

  @override
  State<LeaderBoard> createState() => _LeaderBoardState();
}

class _LeaderBoardState extends State<LeaderBoard> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color dividerSoft = Color(0xFFF1EDF7);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = 0;

  final int _currentXp = 1250;
  final int _nextLevelXp = 1500;

  final List<Map<String, dynamic>> _badges = const [
  {
    'title': 'İlk kitap',
    'subtitle': 'İlk kitabın',
    'status': 'Kazanıldı',
    'icon': Icons.menu_book_rounded,
    'number': null,
  },
  {
    'title': 'Kâşif',
    'subtitle': '3 farklı tür',
    'status': 'Kazanıldı',
    'icon': Icons.explore_outlined,
    'number': null,
  },
  {
    'title': 'Seri ustası',
    'subtitle': '7 gün üst üste',
    'status': 'Kazanıldı',
    'icon': null,
    'number': '7',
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

  @override
  Widget build(BuildContext context) {
    final double xpProgress = (_currentXp / _nextLevelXp).clamp(0.0, 1.0);
    final int remainingXp = _nextLevelXp - _currentXp;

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
            'Başarılarım',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: textDark,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Seviyen, rozetlerin ve okuma sıralaman.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Seviye kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: primaryPurple,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              '5',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'SEVİYE 5',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: primaryPurple,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  'Hikâye Kâşifi',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 21,
                                    fontWeight: FontWeight.w700,
                                    color: textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '1.250 / 1.500 XP',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                          Text(
                            '6. seviye',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: textMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: xpProgress,
                          minHeight: 8,
                          backgroundColor: surfaceWhite,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            primaryPurple,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Bir sonraki seviyeye $remainingXp XP kaldı.',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12.5,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Rozetlerim başlığı
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    const Text(
                      'Rozetlerim',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 18.5,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Tüm rozetler görünümü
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

                // Rozetler 3'lü kart sırası
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_badges.length, (index) {
                    final badge = _badges[index];
                    final IconData? iconData = badge['icon'] as IconData?;
                    final String? numberText = badge['number'] as String?;

                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index < _badges.length - 1 ? 10 : 0,
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 16,
                          ),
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
                                decoration: const BoxDecoration(
                                  color: chipBg,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: numberText != null
                                    ? Text(
                                        numberText,
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          color: primaryPurple,
                                        ),
                                      )
                                    : Icon(
                                        iconData,
                                        size: 24,
                                        color: primaryPurple,
                                      ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                badge['title'] as String,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: textDark,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                badge['subtitle'] as String,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11.5,
                                  color: textMuted,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                badge['status'] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: primaryPurple,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),

                // Haftalık sıralama başlığı
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Haftalık sıralama',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 18.5,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Tüm sıralama ekranı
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
                  'Bu hafta 210 XP kazandın.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 14),

                // Sıralama listesi kartı
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    children: List.generate(_leaderboard.length, (index) {
                      final entry = _leaderboard[index];
                      final bool isCurrentUser = entry['isCurrentUser'] as bool;
                      final bool isLast = index == _leaderboard.length - 1;

                      return Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              color: isCurrentUser
                                  ? chipBg
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                isCurrentUser ? 20 : 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 34,
                                  child: Text(
                                    entry['rank'] as String,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: primaryPurple,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          fontSize: 12,
                                          color: textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  entry['xp'] as String,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: isCurrentUser
                                        ? primaryPurple
                                        : textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!isLast && !isCurrentUser)
                            const Divider(
                              height: 1,
                              thickness: 1,
                              indent: 18,
                              endIndent: 18,
                              color: dividerSoft,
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
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Color(0x12231F30),
                blurRadius: 14,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = 0),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _selectedNavIndex == 0
                                ? softPurpleBg
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.home_outlined,
                            size: 24,
                            color: _selectedNavIndex == 0
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Ana Sayfa',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: _selectedNavIndex == 0
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedNavIndex == 0
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = 1),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _selectedNavIndex == 1
                                ? softPurpleBg
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.explore_outlined,
                            size: 24,
                            color: _selectedNavIndex == 1
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Keşfet',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: _selectedNavIndex == 1
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedNavIndex == 1
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = 2),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _selectedNavIndex == 2
                                ? softPurpleBg
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            size: 24,
                            color: _selectedNavIndex == 2
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Dükkan',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: _selectedNavIndex == 2
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedNavIndex == 2
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = 3),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _selectedNavIndex == 3
                                ? softPurpleBg
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.menu_book_rounded,
                            size: 24,
                            color: _selectedNavIndex == 3
                                ? primaryPurple
                                : textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Kitaplığım',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: _selectedNavIndex == 3
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedNavIndex == 3
                                ? primaryPurple
                                : textMuted,
                          ),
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