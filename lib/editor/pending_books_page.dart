import 'package:flutter/material.dart';
import 'package:ebooky/common/notifications.dart';

import 'editor_home_page.dart';
import 'editor_profile_page.dart';
import 'approved_books_page.dart';
import 'rejected_books_page.dart';
import 'book_review_page.dart';

class PendingBooksPage extends StatefulWidget {
  const PendingBooksPage({super.key});

  @override
  State<PendingBooksPage> createState() => _PendingBooksPageState();
}

class _PendingBooksPageState extends State<PendingBooksPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  final TextEditingController _searchController = TextEditingController();

  int _selectedFilterIndex = 0;
  bool _oldestFirst = true;
  int _selectedNavIndex = 1;

  static const int _totalQueueCount = 12;

  final List<Map<String, dynamic>> _books = const [
    {
      'title': 'Ay Işığı',
      'author': 'Elif Yılmaz',
      'badge': 'Öncelikli',
      'isPriority': true,
      'meta': '28 Kasım • 12 bölüm • 124 sayfa',
      'image': 'assets/images/kayip_zaman.png',
    },
    {
      'title': 'Yıldız Tozu',
      'author': 'Mert Kaya',
      'badge': 'Bekliyor',
      'isPriority': false,
      'meta': '29 Kasım • 18 bölüm • 210 sayfa',
      'image': 'assets/images/son_gizem.png',
    },
    {
      'title': 'Uzak Bahçeler',
      'author': 'Selin Aydın',
      'badge': 'Bekliyor',
      'isPriority': false,
      'meta': '30 Kasım • 9 bölüm • 96 sayfa',
      'image': 'assets/images/mor_krallik.png',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _priorityCount =>
      _books.where((book) => book['isPriority'] == true).length;

  List<Map<String, dynamic>> get _filteredBooks {
    final query = _searchController.text.trim().toLowerCase();

    final list = _books.where((book) {
      if (_selectedFilterIndex == 1 && book['isPriority'] != true) {
        return false;
      }

      if (query.isEmpty) return true;

      final title = (book['title'] as String).toLowerCase();
      final author = (book['author'] as String).toLowerCase();

      return title.contains(query) || author.contains(query);
    }).toList();

    if (!_oldestFirst) {
      return list.reversed.toList();
    }

    return list;
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
  }

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditorProfilePage()),
    );
  }

  void _openBookReview() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BookReviewPage()),
    );
  }

  void _onNavTap(int index) {
    if (index == _selectedNavIndex) return;

    Widget page;

    switch (index) {
      case 0:
        page = const EditorHomePage();
        break;
      case 1:
        page = const PendingBooksPage();
        break;
      case 2:
        page = const ApprovedBooksPage();
        break;
      case 3:
        page = const RejectedBooksPage();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final books = _filteredBooks;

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

              // Başlık
              const Text(
                'İnceleme Bekleyen Kitaplar',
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
                'Değerlendirme sırasındaki $_totalQueueCount kitabı yönet.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 18),

              // Arama alanı
              const Text(
                'Kitap veya yazar ara',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textDark,
                ),
                decoration: InputDecoration(
                  hintText: 'Kitap adı, yazar adı...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                  filled: true,
                  fillColor: surfaceWhite,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: borderLight,
                      width: 1.2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: primaryPurple,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Filtreler ve sıralama
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip(
                    label: 'Tümü ($_totalQueueCount)',
                    isSelected: _selectedFilterIndex == 0,
                    onTap: () {
                      setState(() => _selectedFilterIndex = 0);
                    },
                  ),
                  _buildFilterChip(
                    label: 'Öncelikli ($_priorityCount)',
                    isSelected: _selectedFilterIndex == 1,
                    onTap: () {
                      setState(() => _selectedFilterIndex = 1);
                    },
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => _oldestFirst = !_oldestFirst);
                    },
                    child: Container(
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
                            _oldestFirst ? 'En eski' : 'En yeni',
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
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Kitap kartları
              if (books.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: const Text(
                    'Bu filtreye uygun kitap bulunamadı.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      color: textMuted,
                    ),
                  ),
                )
              else
                ...books.map((book) => _buildPendingBookCard(book)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildEditorBottomNavBar(),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryPurple : chipBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : primaryPurple,
          ),
        ),
      ),
    );
  }

  Widget _buildPendingBookCard(Map<String, dynamic> book) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: borderLight, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 66,
                    height: 92,
                    child: Image.asset(
                      book['image'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: softPurpleBg,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.menu_book_rounded,
                          size: 28,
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
                        book['title'] as String,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 17.5,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        book['author'] as String,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: chipBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          book['badge'] as String,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              book['meta'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12.5,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: _openBookReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: softPurpleBg,
                  foregroundColor: primaryPurple,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'İncelemeye Başla',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditorBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Bekleyen', 'icon': Icons.schedule_outlined},
      {'label': 'Onaylanan', 'icon': Icons.check_circle_outline_rounded},
      {'label': 'Reddedilen', 'icon': Icons.cancel_outlined},
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: const Border(top: BorderSide(color: borderLight, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
