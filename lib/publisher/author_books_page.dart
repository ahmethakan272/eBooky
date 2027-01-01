import 'package:flutter/material.dart';
import 'package:ebooky/publisher/import_book_page.dart';
import 'package:ebooky/publisher/add_new_book_page.dart';
import 'package:ebooky/publisher/author_home_page.dart';
import 'package:ebooky/publisher/author_statistics_page.dart';
import 'package:ebooky/publisher/author_payments_page.dart';
import 'package:ebooky/publisher/edit_book_page.dart';
import 'package:ebooky/publisher/book_detail_page.dart';
import 'package:ebooky/publisher/write_book_page.dart';
import 'package:ebooky/publisher/author_profile_page.dart';
import 'package:ebooky/common/notifications.dart';

class AuthorBooksPage extends StatefulWidget {
  const AuthorBooksPage({super.key});

  @override
  State<AuthorBooksPage> createState() => _AuthorBooksPageState();
}

class _AuthorBooksPageState extends State<AuthorBooksPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);
  static const Color rejectedColor = Color(0xFFC44747);
  static const Color rejectedBg = Color(0xFFFFEAEA);

  int _selectedFilterIndex = 0;
  int _selectedNavIndex = 1;

  final List<Map<String, dynamic>> _books = const [
    {
      'title': 'Mor Krallık',
      'meta': '24 bölüm • 8.240 okunma',
      'status': 'Yayında',
      'image': 'assets/images/mor_krallik.png',
      'rejectionReason': null,
    },
    {
      'title': 'Ay Işığı',
      'meta': '12 bölüm • 28 Kasım 2026',
      'status': 'İncelemede',
      'image': 'assets/images/kayip_zaman.png',
      'rejectionReason': null,
    },
    {
      'title': 'Geceye Mektuplar',
      'meta': '6 bölüm • Son kayıt: bugün',
      'status': 'Taslak',
      'image': 'assets/images/son_gizem.png',
      'rejectionReason': null,
    },
    {
      'title': 'Kül ve Işık',
      'meta': 'Kitap değerlendirmesi tamamlandı',
      'status': 'Reddedildi',
      'image': null,
      'rejectionReason': 'Eksik bölümler ve anlatım bütünlüğünün yeniden düzenlenmesi gerekiyor.',
    },
  ];

  // Dışarıdan kitap ekle
  void _openImportBookPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ImportBookPage()),
    );
  }

  List<Map<String, dynamic>> get _filteredBooks {
    if (_selectedFilterIndex == 0) {
      return _books;
    }

    if (_selectedFilterIndex == 1) {
      return _books.where((book) => book['status'] == 'Yayında').toList();
    }

    if (_selectedFilterIndex == 2) {
      return _books.where((book) => book['status'] == 'Taslak').toList();
    }

    return _books.where((book) => book['status'] == 'Reddedildi').toList();
  }

  // Yeni kitap ekle
  void _openAddBookPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddBookPage()),
    );
  }

  // Kitap detayları
  void _openBookDetailPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BookDetailPage()),
    );
  }

  // Yazmaya devam et
  void _openWriteBookPage() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => WriteBookPage()));
  }

  // Kitap düzenleme
  void _openEditBookPage() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => EditBookPage()));
  }

  // Ret açıklaması
  void _showRejectionReason(String? reason) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: surfaceWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Row(
            children: [
              Icon(Icons.info_outline_rounded, color: rejectedColor, size: 22),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Ret Açıklaması',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            reason ?? 'Bu kitap için ret açıklaması bulunamadı.',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 13.5,
              height: 1.5,
              color: textMuted,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Tamam',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  color: primaryPurple,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Bildirim geçmişi
  void _openNotificationsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NotificationsPage()),
    );
  }

  // Profil
  void _openProfilePage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AuthorProfilePage()),
    );
  }

  // Alt menü navigasyonu
  void _onNavTap(int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AuthorHomePage()),
        );
        break;

      case 1:
        setState(() {
          _selectedNavIndex = 1;
        });
        break;

      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AuthorStatisticsPage()),
        );
        break;

      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AuthorPaymentsPage()),
        );
        break;
    }
  }

  // Yazılı işlem butonu
  Widget _buildBookActionButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: SizedBox(
        height: 44,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: softPurpleBg,
            foregroundColor: primaryPurple,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final books = _filteredBooks;

    final filters = ['Tümü (8)', 'Yayında (3)', 'Taslak (3)', 'Reddedilen (1)'];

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
                'Kitaplarım',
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
                'Hikâyelerini yönet, yeni bölümler ekle.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),

              const SizedBox(height: 18),

              // Yeni kitap ekle
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _openAddBookPage,
                  icon: const Icon(Icons.add_rounded, size: 19),
                  label: const Text(
                    'Yeni Kitap Ekle',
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
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Dışarıdan kitap ekle
              // Dışarıdan kitap ekle
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _openImportBookPage,
                  icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                  label: const Text(
                    'Dışarıdan Kitap Ekle',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: softPurpleBg,
                    foregroundColor: primaryPurple,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Filtreler
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(filters.length, (index) {
                    final isSelected = _selectedFilterIndex == index;

                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < filters.length - 1 ? 8 : 0,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedFilterIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? primaryPurple : chipBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            filters[index],
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : primaryPurple,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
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
                    'Bu filtrede kitap bulunamadı.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      color: textMuted,
                    ),
                  ),
                )
              else
                ...books.map(_buildAuthorBookCard),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildAuthorBottomNavBar(),
    );
  }

  Widget _buildAuthorBookCard(Map<String, dynamic> book) {
    final String? imagePath = book['image'] as String?;
    final String? meta = book['meta'] as String?;
    final String? rejectionReason = book['rejectionReason'] as String?;
    final String status = book['status'] as String;
    final bool isRejected = status == 'Reddedildi';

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 66,
                    height: 92,
                    child: imagePath != null
                        ? Image.asset(
                            imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return _buildCoverPlaceholder();
                            },
                          )
                        : _buildCoverPlaceholder(),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kitap adı ve sağ üst detay ikonu
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              book['title'] as String,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 17.5,
                                fontWeight: FontWeight.w800,
                                color: textDark,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (isRejected) {
                                _showRejectionReason(rejectionReason);
                              } else {
                                _openBookDetailPage();
                              }
                            },
                            icon: Icon(
                              isRejected
                                  ? Icons.error_outline_rounded
                                  : Icons.info_outline_rounded,
                              color: isRejected ? rejectedColor : primaryPurple,
                              size: 22,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            tooltip: isRejected
                                ? 'Ret açıklamasını gör'
                                : 'Kitap detayları',
                          ),
                        ],
                      ),

                      if (meta != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          meta,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            color: textMuted,
                          ),
                        ),
                      ],

                      const SizedBox(height: 10),

                      // Kitap durumu
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: isRejected ? rejectedBg : chipBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: isRejected ? rejectedColor : primaryPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // İki yazılı işlem butonu
            Row(
              children: [
                _buildBookActionButton(
                  label: 'Yazmaya devam et',
                  onTap: _openWriteBookPage,
                ),

                const SizedBox(width: 10),

                _buildBookActionButton(
                  label: 'Düzenle',
                  onTap: _openEditBookPage,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoverPlaceholder() {
    return Container(
      color: softPurpleBg,
      alignment: Alignment.center,
      child: const Icon(
        Icons.menu_book_rounded,
        size: 28,
        color: primaryPurple,
      ),
    );
  }

  Widget _buildAuthorBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Kitaplarım', 'icon': Icons.menu_book_outlined},
      {'label': 'İstatistik', 'icon': Icons.bar_chart_rounded},
      {'label': 'Ödemelerim', 'icon': Icons.account_balance_wallet_outlined},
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
