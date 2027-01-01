import 'package:flutter/material.dart';
import 'package:ebooky/admin/admin_home_page.dart';
import 'package:ebooky/admin/user_management_page.dart';
import 'package:ebooky/admin/admin_books_page.dart';
import 'package:ebooky/admin/system_settings_page.dart';
import 'package:ebooky/admin/editor_detail_page.dart';
import 'package:ebooky/admin/assign_task_page.dart';
import 'package:ebooky/common/notifications.dart';
import 'package:ebooky/admin/admin_profile_page.dart';

class AdminEditorManagementPage extends StatefulWidget {
  const AdminEditorManagementPage({super.key});

  @override
  State<AdminEditorManagementPage> createState() =>
      _AdminEditorManagementPageState();
}

class _AdminEditorManagementPageState extends State<AdminEditorManagementPage> {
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
  int _selectedNavIndex = 1;
  String? _statusBanner;

  final List<Map<String, dynamic>> _editors = [
    {
      'id': 'ED-0012',
      'name': 'Deniz Arslan',
      'email': 'deniz.arslan@ornek.com',
      'status': 'Aktif',
      'assigned': 12,
      'reviewedThisMonth': 30,
    },
    {
      'id': 'ED-0015',
      'name': 'Ece Karaca',
      'email': 'ece.karaca@ornek.com',
      'status': 'Aktif',
      'assigned': 8,
      'reviewedThisMonth': 24,
    },
  ];

  final List<Map<String, String>> _distributionRows = const [
    {'label': 'Deniz Arslan', 'count': '12 kitap'},
    {'label': 'Ece Karaca', 'count': '8 kitap'},
    {'label': 'Diğer editörler', 'count': '6 kitap'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredEditors {
    final query = _searchController.text.trim().toLowerCase();

    return _editors.where((editor) {
      final status = editor['status'] as String;

      if (_selectedFilterIndex == 1 && status != 'Aktif') return false;
      if (_selectedFilterIndex == 2 && status != 'Pasif') return false;

      if (query.isEmpty) return true;

      final name = (editor['name'] as String).toLowerCase();
      final email = (editor['email'] as String).toLowerCase();

      return name.contains(query) || email.contains(query);
    }).toList();
  }

  void _navigateTo(Widget page, {bool replace = false}) {
    final route = MaterialPageRoute(builder: (_) => page);

    if (replace) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route);
    }
  }

  void _openNotifications() {
    _navigateTo(const NotificationsPage());
  }

  void _openAdminProfile() {
    _navigateTo(const AdminProfilePage());
  }

  void _openEditorDetail() {
    _navigateTo(const EditorDetailPage());
  }

  void _openAssignTaskPage() {
    _navigateTo(const AdminAssignTaskPage());
  }

  void _onBottomNavTap(int index) {
    switch (index) {
      case 0:
        _navigateTo(const AdminHomePage(), replace: true);
        break;
      case 1:
        _navigateTo(const UserManagementPage(), replace: true);
        break;
      case 2:
        _navigateTo(const AdminBooksPage(), replace: true);
        break;
      case 3:
        _navigateTo(const AdminSystemSettingsPage(), replace: true);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final editors = _filteredEditors;
    final filters = ['Tümü (12)', 'Aktif (10)', 'Pasif (2)'];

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
                        onTap: _openAdminProfile,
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
                'Editör Yönetimi',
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
                'İnceleme ekibini ve görev dağılımını yönet.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                'Editör ara',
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
                  hintText: 'Editör adı veya e-posta...',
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

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(filters.length, (index) {
                  final isSelected = _selectedFilterIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedFilterIndex = index);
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
                  );
                }),
              ),
              const SizedBox(height: 18),

              if (editors.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: const Text(
                    'Bu filtreye uygun editör bulunamadı.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      color: textMuted,
                    ),
                  ),
                )
              else
                ...editors.map((editor) => _buildEditorCard(editor)),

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
                      'İnceleme dağılımı',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...List.generate(_distributionRows.length, (index) {
                      final row = _distributionRows[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index < _distributionRows.length - 1 ? 12 : 0,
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
                              row['count']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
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

              if (_statusBanner != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _statusBanner!,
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

  Widget _buildEditorCard(Map<String, dynamic> editor) {
    final String name = editor['name'] as String;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: textDark,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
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
                    editor['status'] as String,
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
            const SizedBox(height: 6),
            Text(
              editor['email'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Atanan: ${editor['assigned']} • Bu ay incelenen: ${editor['reviewedThisMonth']}',
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12.5,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _openEditorDetail,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: softPurpleBg,
                        foregroundColor: primaryPurple,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Detaylar',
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
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _openAssignTaskPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: softPurpleBg,
                        foregroundColor: primaryPurple,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Görev Ata',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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

