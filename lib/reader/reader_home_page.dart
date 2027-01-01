import 'package:flutter/material.dart';
import 'package:ebooky/reader/book_details_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/reader/library_page.dart';
import 'package:ebooky/common/notifications.dart';
import 'package:ebooky/common/profile.dart';

class ReaderHomePage extends StatefulWidget {
  const ReaderHomePage({super.key});

  @override
  State<ReaderHomePage> createState() => _ReaderHomePageState();
}

class _ReaderHomePageState extends State<ReaderHomePage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  final TextEditingController _searchController = TextEditingController();

  int _selectedNavIndex = 0;
  String? _selectedCategory;

  final List<String> _categories = const [
    'Roman',
    'Fantastik',
    'Bilim Kurgu',
    'Romantik',
    'Tarih',
  ];

  final List<Map<String, String>> _recommendedBooks = const [
    {
      'title': 'Mor Krallık',
      'author': 'Elif Yılmaz',
      'image': 'assets/images/mor_krallik.png',
    },
    {
      'title': 'Kayıp Zaman',
      'author': 'Deniz Arslan',
      'image': 'assets/images/kayip_zaman.png',
    },
    {
      'title': 'Son Gizem',
      'author': 'Mert Kaya',
      'image': 'assets/images/son_gizem.png',
    },
  ];

  void _openBookDetails(Map<String, String> book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BookDetailsPage(book: {...book})),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _filteredBooks {
    final query = _searchController.text.trim().toLowerCase();

    return _recommendedBooks.where((book) {
      final matchesQuery =
          query.isEmpty ||
          book['title']!.toLowerCase().contains(query) ||
          book['author']!.toLowerCase().contains(query);

      return matchesQuery;
    }).toList();
  }

  // Sayfa açma işlemi
  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  // Bildirimler
  void _openNotifications() {
    _openPage(const NotificationsPage());
  }

  // Profil
  void _openProfile() {
    _openPage(const ProfilePage());
  }

  // Alt menü yönlendirmeleri
  void _onNavTap(int index) {
    if (index == 0) {
      setState(() {
        _selectedNavIndex = 0;
      });
      return;
    }

    setState(() {
      _selectedNavIndex = index;
    });

    switch (index) {
      case 1:
        _openPage(const ExplorePage());
        break;

      case 2:
        _openPage(const StorePage());
        break;

      case 3:
        _openPage(const CartPage());
        break;

      case 4:
        _openPage(const LibraryPage());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleBooks = _filteredBooks;

    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                        onPressed: _openNotifications,
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 24,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: _openProfile,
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
                'Merhaba, Okur!',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: textDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Bugün hangi dünyaya yolculuk yapmak istersin?',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 18),

              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14.5,
                  color: textDark,
                ),
                decoration: InputDecoration(
                  hintText: 'Kitap veya yazar ara',
                  hintStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textMuted,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: textDark,
                    size: 22,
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
              const SizedBox(height: 24),

              const Text(
                'Senin İçin Önerilenler',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 14),

              if (visibleBooks.isEmpty)
                const Text(
                  'Aramana uygun kitap bulunamadı.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                )
              else
                SizedBox(
                  height: 228,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: visibleBooks.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      return _buildBookCard(visibleBooks[index]);
                    },
                  ),
                ),
              const SizedBox(height: 24),

              const Text(
                'Kategoriler',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: textDark,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 14),

              Wrap(
                spacing: 10,
                runSpacing: 12,
                children: _categories.map((category) {
                  final isSelected = _selectedCategory == category;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = isSelected ? null : category;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryPurple : chipBg,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : primaryPurple,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 26),

              const Text(
                'Kategorilerden Seçmeler',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 14),

              SizedBox(
                height: 228,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _recommendedBooks.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    return _buildBookCard(_recommendedBooks[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBookCard(Map<String, String> book) {
    return SizedBox(
      width: 112,
      child: GestureDetector(
        onTap: () {
          _openBookDetails(book);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 112,
                height: 168,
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
                fontSize: 14,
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
                fontSize: 12,
                color: textMuted,
              ),
            ),
          ],
        ),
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
