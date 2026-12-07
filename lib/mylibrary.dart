import 'package:flutter/material.dart';


void main() {
  runApp(const MyLibrary());
}

class MyLibrary extends StatefulWidget {
  const MyLibrary({super.key});

  @override
  State<MyLibrary> createState() => _MyLibraryState();
}

class _MyLibraryState extends State<MyLibrary> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = 3;
  int _selectedFilterIndex = 0;

  final List<String> _filters = const [
    'Tümü (3)',
    'Okuyorum (1)',
    'Bitenler (1)',
  ];

  final List<Map<String, String>> _myBooks = const [
  {
    'title': 'Mor Krallık',
    'author': 'Elif Yılmaz',
    'status': 'Okuyorum',
    'image': 'assets/images/mor_krallik.png',
  },
  {
    'title': 'Kayıp Zaman',
    'author': 'Deniz Arslan',
    'status': 'Sırada',
    'image': 'assets/images/kayip_zaman.png',
  },
  {
    'title': 'Son Gizem',
    'author': 'Mert Kaya',
    'status': 'Tamamlandı',
    'image': 'assets/images/son_gizem.png',
  },
];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgLight,
        appBar: AppBar(
          backgroundColor: bgLight,
          elevation: 0,
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          title: Image.asset(
            'assets/images/Purple Open Book Discovery Icon.png',
            width: 55,
            height: 55,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.auto_stories_rounded,
              size: 36,
              color: primaryPurple,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                // Bildirimler ekranı
              },
              icon: const Icon(
                Icons.notifications_none_rounded,
                size: 26,
                color: textDark,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: InkWell(
                onTap: () {
                  // Profil ekranı
                },
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: softPurpleBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline_rounded,
                    size: 24,
                    color: textDark,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Başlık ve alt açıklama
                const Text(
                  'Kitaplığım',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Bütün hikâyelerin tek bir yerde.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 20),

                // İstatistik kartları (3 Kitap / 1 Okuyorum / 1 Biten)
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: const Column(
                          children: [
                            Text(
                              '3',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Kitap',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                color: textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: const Column(
                          children: [
                            Text(
                              '1',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Okuyorum',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                color: textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: const Column(
                          children: [
                            Text(
                              '1',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Biten',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                color: textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Filtre sekme çubuğu (Tümü / Okuyorum / Bitenler)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    children: List.generate(_filters.length, (index) {
                      final isSelected = _selectedFilterIndex == index;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _selectedFilterIndex = index);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? surfaceWhite
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              _filters[index],
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w600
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
                const SizedBox(height: 22),

                // Okumaya Devam Et
                const Text(
                  'Okumaya Devam Et',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          'assets/images/mor_krallik.png',
                          width: 104,
                          height: 148,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 104,
                            height: 148,
                            color: softPurpleBg,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.menu_book_rounded,
                              size: 36,
                              color: primaryPurple,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Mor Krallık',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Elif Yılmaz',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                color: textMuted,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '84 / 200 sayfa',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12.5,
                                    color: textMuted,
                                  ),
                                ),
                                Text(
                                  '%42',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: primaryPurple,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: const LinearProgressIndicator(
                                value: 0.42,
                                minHeight: 7,
                                backgroundColor: chipBg,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  primaryPurple,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              height: 38,
                              child: ElevatedButton(
                                onPressed: () {
                                  // TODO: Okuma ekranına devam et
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryPurple,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: const StadiumBorder(),
                                ),
                                child: const Text(
                                  'Okumaya devam et',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Tüm Kitaplarım başlığı ve "3 kitap"
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'Tüm Kitaplarım',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    Text(
                      '3 kitap',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Tüm Kitaplarım 3'lü sıra
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_myBooks.length, (index) {
                    final book = _myBooks[index];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index < _myBooks.length - 1 ? 12 : 0,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            // TODO: Kitap detay / okuma ekranı
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: AspectRatio(
                                  aspectRatio: 0.72,
                                  child: Image.asset(
                                    book['image']!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: softPurpleBg,
                                      alignment: Alignment.center,
                                      child: const Icon(
                                        Icons.menu_book_rounded,
                                        size: 36,
                                        color: primaryPurple,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                book['title']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: textDark,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                book['author']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 13,
                                  color: textMuted,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                book['status']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12.5,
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
                const SizedBox(height: 22),

                // 2026 Okuma Hedefim kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '2026 Okuma Hedefim',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: textDark,
                            ),
                          ),
                          Text(
                            '1 / 12 kitap',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: primaryPurple,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: const LinearProgressIndicator(
                          value: 1 / 12,
                          minHeight: 7,
                          backgroundColor: surfaceWhite,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            primaryPurple,
                          ),
                        ),
                      ),
                    ],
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