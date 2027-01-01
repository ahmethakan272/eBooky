import 'package:flutter/material.dart';
import 'package:ebooky/reader/reader_home_page.dart';
import 'package:ebooky/reader/book_details_page.dart';
import 'package:ebooky/reader/add_book_page.dart';
import 'package:ebooky/reader/book_reader_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/common/profile.dart';
import 'package:ebooky/common/notifications.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedFilterIndex = 0;
  int _selectedNavIndex = 4;

  final List<Map<String, dynamic>> _books = [
    {
      'title': 'Mor Krallık',
      'author': 'Elif Yılmaz',
      'status': 'Okuyorum',
      'statusLabel': 'Okuyorum',
      'currentPage': 84,
      'totalPages': 200,
      'image': 'assets/images/mor_krallik.png',
      'category': 'Fantastik',
      'rating': '4.8',
      'description': 'Mor Krallık kitabının açıklaması.',
    },
    {
      'title': 'Kayıp Zaman',
      'author': 'Deniz Arslan',
      'status': 'Sırada',
      'statusLabel': 'Sırada',
      'currentPage': 0,
      'totalPages': 320,
      'image': 'assets/images/kayip_zaman.png',
      'category': 'Roman',
      'rating': '4.6',
      'description': 'Kayıp Zaman kitabının açıklaması.',
    },
    {
      'title': 'Son Gizem',
      'author': 'Mert Kaya',
      'status': 'Biten',
      'statusLabel': 'Tamamlandı',
      'currentPage': 280,
      'totalPages': 280,
      'image': 'assets/images/son_gizem.png',
      'category': 'Gizem',
      'rating': '4.9',
      'description': 'Son Gizem kitabının açıklaması.',
    },
  ];

  int get _totalCount => _books.length;

  int get _readingCount =>
      _books.where((b) => b['status'] == 'Okuyorum').length;

  int get _finishedCount => _books.where((b) => b['status'] == 'Biten').length;

  List<Map<String, dynamic>> get _filteredBooks {
    if (_selectedFilterIndex == 1) {
      return _books.where((b) => b['status'] == 'Okuyorum').toList();
    }

    if (_selectedFilterIndex == 2) {
      return _books.where((b) => b['status'] == 'Biten').toList();
    }

    return _books;
  }

  void _openReader() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ReaderPage()),
    );
  }

  void _openBookDetails(Map<String, dynamic> book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookDetailsPage(
          book: {
            'title': book['title'],
            'author': book['author'],
            'image': book['image'],
            'category': book['category'] ?? 'Roman',
            'rating': book['rating'] ?? '4.8',
            'description':
                book['description'] ??
                'Bu kitap hakkında açıklama henüz eklenmedi.',
          },
        ),
      ),
    );
  }

  void _showBookOptions(Map<String, dynamic> book) {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.info_outline_rounded,
                  color: primaryPurple,
                ),
                title: const Text('Kitap Detayları'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _openBookDetails(book);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
                title: const Text(
                  'Kitabı Sil',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _confirmDeleteBook(book);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _confirmDeleteBook(Map<String, dynamic> book) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Kitabı sil'),
          content: Text(
            '${book['title']} kitabını kitaplığından silmek istiyor musun?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Vazgeç'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                setState(() {
                  _books.remove(book);
                });
              },
              child: const Text('Sil', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleBooks = _filteredBooks;

    final continueBook = _books.cast<Map<String, dynamic>?>().firstWhere(
      (b) => b?['status'] == 'Okuyorum',
      orElse: () => null,
    );

    final int continueCurrent = continueBook?['currentPage'] as int? ?? 0;
    final int continueTotal = continueBook?['totalPages'] as int? ?? 0;

    final double continueRatio = continueTotal > 0
        ? (continueCurrent / continueTotal).clamp(0.0, 1.0)
        : 0.0;

    final int continuePercent = (continueRatio * 100).round();

    const int goalCompleted = 1;
    const int goalTarget = 12;
    const double goalRatio = goalCompleted / goalTarget;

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
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationsPage(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 24,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProfilePage(),
                            ),
                          );
                        },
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
                'Kitaplığım',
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
                'Bütün hikâyelerin tek bir yerde.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: _buildStatBox(count: '$_totalCount', label: 'Kitap'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatBox(
                      count: '$_readingCount',
                      label: 'Okuyorum',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatBox(
                      count: '$_finishedCount',
                      label: 'Biten',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: softPurpleBg.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    _buildFilterTab(index: 0, label: 'Tümü ($_totalCount)'),
                    _buildFilterTab(
                      index: 1,
                      label: 'Okuyorum ($_readingCount)',
                    ),
                    _buildFilterTab(
                      index: 2,
                      label: 'Bitenler ($_finishedCount)',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Okumaya Devam Et',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),

              const SizedBox(height: 12),

              if (continueBook != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: SizedBox(
                          width: 82,
                          height: 118,
                          child: Image.asset(
                            continueBook['image'] as String,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: softPurpleBg,
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.menu_book_rounded,
                                size: 32,
                                color: primaryPurple,
                              ),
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
                              continueBook['title'] as String,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              continueBook['author'] as String,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                color: textMuted,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$continueCurrent / $continueTotal sayfa',
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    color: textMuted,
                                  ),
                                ),
                                Text(
                                  '%$continuePercent',
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: primaryPurple,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: continueRatio,
                                minHeight: 5,
                                backgroundColor: softPurpleBg,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  primaryPurple,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 38,
                              child: ElevatedButton(
                                onPressed: _openReader,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryPurple,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: const Text(
                                  'Okumaya devam et',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight),
                  ),
                  child: const Text(
                    'Şu anda okumakta olduğun bir kitap yok.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Inter', color: textMuted),
                  ),
                ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tüm Kitaplarım',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  Text(
                    '${visibleBooks.length} kitap',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      color: textMuted,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              if (visibleBooks.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderLight),
                  ),
                  child: const Text(
                    'Bu kategoride henüz kitap bulunmuyor.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Inter', color: textMuted),
                  ),
                )
              else
                SizedBox(
                  height: 238,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: visibleBooks.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      return _buildLibraryBookCard(visibleBooks[index]);
                    },
                  ),
                ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddBookPage()),
                    );
                  },
                  icon: const Icon(Icons.add_rounded, size: 20),
                  label: const Text(
                    'Kitap Ekle',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: softPurpleBg.withValues(alpha: 0.72),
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
                          '$goalCompleted / $goalTarget kitap',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: goalRatio,
                        minHeight: 6,
                        backgroundColor: surfaceWhite,
                        valueColor: const AlwaysStoppedAnimation<Color>(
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
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildStatBox({required String count, required String label}) {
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
            count,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: primaryPurple,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              color: textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab({required int index, required String label}) {
    final bool isSelected = _selectedFilterIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedFilterIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? surfaceWhite : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? primaryPurple : textMuted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLibraryBookCard(Map<String, dynamic> book) {
    return SizedBox(
      width: 112,
      child: GestureDetector(
        onTap: _openReader,
        onLongPress: () {
          _showBookOptions(book);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 112,
                height: 162,
                child: Image.asset(
                  book['image'] as String,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: softPurpleBg,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 34,
                      color: primaryPurple,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book['title'] as String,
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
              book['author'] as String,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              book['statusLabel'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: primaryPurple,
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
                onTap: () {
                  if (index == 4) return;

                  final pages = [
                    const ReaderHomePage(),
                    const ExplorePage(),
                    const StorePage(),
                    const CartPage(),
                  ];

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => pages[index]),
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
