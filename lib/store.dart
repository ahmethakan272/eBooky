import 'package:flutter/material.dart';

void main() {
  runApp(const Store());
}

class Store extends StatefulWidget {
  const Store({super.key});

  @override
  State<Store> createState() => _StoreState();
}

class _StoreState extends State<Store> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color bannerPurpleBg = Color(0xFFE9DEFC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 2;
  final Set<String> _cartTitles = {};
final List<Map<String, String>> _bestSellers = const [
  {
    'title': 'Mor Krallık',
    'author': 'Elif Yılmaz',
    'price': '₺79,90',
    'image': 'assets/images/mor_krallik.png',
  },
  {
    'title': 'Kayıp Zaman',
    'author': 'Deniz Arslan',
    'price': '₺89,90',
    'image': 'assets/images/kayip_zaman.png',
  },
  {
    'title': 'Son Gizem',
    'author': 'Mert Kaya',
    'price': '₺69,90',
    'image': 'assets/images/son_gizem.png',
  },
];

final List<Map<String, String>> _bundles = const [
  {
    'title': 'Fantastik ikili',
    'subtitle': 'Kayıp Zaman + Son Gizem',
    'price': '₺139,90',
    'image': 'assets/images/son_gizem.png',
  },
];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
                  'Dükkan',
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
                  'Bir sonraki hikâyen burada seni bekliyor.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w400,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Arama kutusu
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Kitap veya yazar ara',
                    hintStyle: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      color: textMuted,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: textDark,
                      size: 24,
                    ),
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: const BorderSide(
                        color: borderLight,
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: const BorderSide(
                        color: primaryPurple,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Haftanın Fırsatı banner kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: bannerPurpleBg,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'HAFTANIN FIRSATI',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                                letterSpacing: 0.6,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Yeni bir dünyaya\n%20 indirimle adım at.',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 38,
                              child: ElevatedButton(
                                onPressed: () {
                                  // TODO: İndirimli kitapları incele
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryPurple,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  shape: const StadiumBorder(),
                                ),
                                child: const Text(
                                  'Kitapları incele',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          'assets/images/mor_krallik.png',
                          width: 96,
                          height: 132,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 96,
                            height: 132,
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
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Çok Satanlar başlığı ve "Tümünü gör"
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Çok Satanlar',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Tüm çok satanlar
                      },
                      child: const Text(
                        'Tümünü gör',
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
                const SizedBox(height: 14),

                // Çok Satanlar kartları
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_bestSellers.length, (index) {
                    final item = _bestSellers[index];
                    final title = item['title']!;
                    final inCart = _cartTitles.contains(title);
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index < _bestSellers.length - 1 ? 12 : 0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: AspectRatio(
                                aspectRatio: 0.72,
                                child: Image.asset(
                                  item['image']!,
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
                              title,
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
                              item['author']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['price']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    if (inCart) {
                                      _cartTitles.remove(title);
                                    } else {
                                      _cartTitles.add(title);
                                    }
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      inCart ? softPurpleBg : primaryPurple,
                                  foregroundColor:
                                      inCart ? primaryPurple : Colors.white,
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: const StadiumBorder(),
                                ),
                                child: Text(
                                  inCart ? 'Sepette' : 'Sepete ekle',
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),

                // Birlikte Daha Güzel
                const Text(
                  'Birlikte Daha Güzel',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 14),

                Column(
                  children: List.generate(_bundles.length, (index) {
                    final bundle = _bundles[index];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: borderLight, width: 1),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              bundle['image']!,
                              width: 68,
                              height: 88,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 68,
                                height: 88,
                                color: softPurpleBg,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.auto_stories_rounded,
                                  size: 30,
                                  color: primaryPurple,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  bundle['title']!,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    color: textDark,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  bundle['subtitle']!,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13,
                                    color: textMuted,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  bundle['price']!,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: primaryPurple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            height: 38,
                            child: ElevatedButton(
                              onPressed: () {
                                // TODO: Paket detay ekranı
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: chipBg,
                                foregroundColor: primaryPurple,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                shape: const StadiumBorder(),
                              ),
                              child: const Text(
                                'İncele',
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
                    );
                  }),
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