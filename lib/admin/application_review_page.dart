import 'package:flutter/material.dart';
import 'package:ebooky/admin/admin_home_page.dart';
import 'package:ebooky/admin/user_management_page.dart';
import 'package:ebooky/admin/admin_books_page.dart';
import 'package:ebooky/admin/system_settings_page.dart';
import 'package:ebooky/common/notifications.dart';
import 'package:ebooky/admin/admin_profile_page.dart';

class AdminApplicationReviewPage extends StatefulWidget {
  const AdminApplicationReviewPage({super.key});

  @override
  State<AdminApplicationReviewPage> createState() =>
      _AdminApplicationReviewPageState();
}

class _AdminApplicationReviewPageState
    extends State<AdminApplicationReviewPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  final TextEditingController _noteController = TextEditingController();

  // Bu sayfa Kullanıcılar bölümünden açıldığı için 1 seçili.
  int _selectedNavIndex = 1;

  String _statusBadge = 'İnceleme bekliyor';
  String? _decisionFeedback;

  final List<Map<String, String>> _evaluationItems = const [
    {'label': 'Profil bilgileri', 'value': '✓ Tamam'},
    {'label': 'Yazı örneği', 'value': '✓ Eklendi'},
    {'label': 'Başvuru onayı', 'value': '✓ Alındı'},
  ];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _navigateTo(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == _selectedNavIndex) return;

    setState(() {
      _selectedNavIndex = index;
    });

    switch (index) {
      case 0:
        _navigateTo(const AdminHomePage());
        break;
      case 1:
        _navigateTo(const UserManagementPage());
        break;
      case 2:
        _navigateTo(const AdminBooksPage());
        break;
      case 3:
        _navigateTo(const AdminSystemSettingsPage());
        break;
    }
  }

  void _rejectApplication() {
    setState(() {
      _statusBadge = 'Reddedildi';
      _decisionFeedback = 'Yazar başvurusu reddedildi olarak işaretlendi.';
    });
  }

  void _approveAsAuthor() {
    setState(() {
      _statusBadge = 'Yazar onaylandı';
      _decisionFeedback = 'Başvuru onaylandı ve kullanıcı yazar yetkisi aldı.';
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
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 21,
                        color: primaryPurple,
                      ),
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
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AdminProfilePage(),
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

              // Başlık
              const Text(
                'Başvuru İnceleme',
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
                'Yazar Yönetimi / Başvuru #YB-008',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 18),

              // Başvuru sahibi kartı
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
                      'Selin Aydın',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'selin.aydin@ornek.com',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: chipBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _statusBadge,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: softPurpleBg.withValues(alpha: 0.72),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '29 Kasım 2026',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Başvuru bilgileri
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
                      'Başvuru bilgileri',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'İlgilendiği türler',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            color: textMuted,
                          ),
                        ),
                        Text(
                          'Roman, fantastik',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Şehir hikâyeleri ve karakter odaklı fantastik öyküler yazıyorum. İlk kitabımı okurlarla buluşturmak istiyorum.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Yazı örneği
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
                      'Yazı örneği',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'selin-aydin-ornek.pdf',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            color: textMuted,
                          ),
                        ),
                        Text(
                          'PDF',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          // PDF görüntüleyici henüz eklenmedi.
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: softPurpleBg,
                          foregroundColor: primaryPurple,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Belgeyi İncele',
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
              const SizedBox(height: 16),

              // Değerlendirme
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
                      'Değerlendirme',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...List.generate(_evaluationItems.length, (index) {
                      final row = _evaluationItems[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index < _evaluationItems.length - 1 ? 12 : 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              row['label']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                color: textMuted,
                              ),
                            ),
                            Text(
                              row['value']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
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

              // İnceleme notu
              const Text(
                'İnceleme notu / ret gerekçesi',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _noteController,
                maxLines: 4,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textDark,
                ),
                decoration: InputDecoration(
                  hintText: 'Başvuru sahibine iletilecek değerlendirme...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                  filled: true,
                  fillColor: surfaceWhite,
                  contentPadding: const EdgeInsets.all(16),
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
              const SizedBox(height: 18),

              // Karar butonları
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _rejectApplication,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: softPurpleBg,
                          foregroundColor: primaryPurple,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Reddet',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _approveAsAuthor,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPurple,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Yazar Olarak Onayla',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              if (_decisionFeedback != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _decisionFeedback!,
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
      bottomNavigationBar: _buildAdminBottomNavBar(),
    );
  }

  Widget _buildAdminBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Kullanıcılar', 'icon': Icons.person_outline_rounded},
      {'label': 'Kitaplar', 'icon': Icons.menu_book_outlined},
      {'label': 'Ayarlar', 'icon': Icons.settings_outlined},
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
                onTap: () => _onBottomNavTap(index),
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
