import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  bool _onlyUnread = false;

  final List<Map<String, dynamic>> _notifications = [
  {
    'group': 'Bugün',
    'title': 'Okuma hedefine çok yaklaştın',
    'meta': 'Bugün 21.00 • Okuma hatırlatıcısı',
    'body': 'Günlük 30 dakikalık okuma hedefini tamamla.',
    'isNew': true,
  },
  {
    'group': 'Bugün',
    'title': 'Kitaplığında yeni bir hikâye var',
    'meta': 'Bugün 14.20 • Satın alma',
    'body': 'Mor Krallık artık kitaplığında.',
    'isNew': true,
  },
  {
    'group': 'Daha önce',
    'title': 'Bu haftanın kitap önerileri',
    'meta': 'Dün 10.30 • Sana özel keşifler',
    'body': '',
    'isNew': false,
  },
  {
    'group': 'Daha önce',
    'title': 'Ödeme tamamlandı',
    'meta': '30 Kasım 2026 • Sipariş #SP-1048',
    'body': '',
    'isNew': false,
  },
];

int get _unreadCount =>
    _notifications.where((item) => item['isNew'] == true).length;

List<Map<String, dynamic>> _itemsByGroup(String group) {
  return _notifications.where((item) {
    final matchesGroup = item['group'] == group;
    final matchesFilter = !_onlyUnread || item['isNew'] == true;

    return matchesGroup && matchesFilter;
  }).toList();
}

  void _markAllAsRead() {
    setState(() {
      for (final item in _notifications) {
        item['isNew'] = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final todayItems = _itemsByGroup('Bugün');
    final earlierItems = _itemsByGroup('Daha önce');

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
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bildirim Geçmişi',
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
                  'Okuma yolculuğundaki tüm haberler.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 16),

                // Tümü / Okunmamış filtre chipleri
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _onlyUnread = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: !_onlyUnread ? primaryPurple : chipBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Tümü',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: !_onlyUnread ? Colors.white : primaryPurple,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => setState(() => _onlyUnread = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: _onlyUnread ? primaryPurple : chipBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Okunmamış ($_unreadCount)',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: _onlyUnread ? Colors.white : primaryPurple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Tümünü okundu işaretle
                GestureDetector(
                  onTap: _markAllAsRead,
                  child: const Text(
                    'Tümünü okundu işaretle',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: primaryPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                if (todayItems.isNotEmpty) ...[
                  const Text(
                    'Bugün',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...todayItems.map((item) => _buildNotificationCard(item)),
                  const SizedBox(height: 10),
                ],

                if (earlierItems.isNotEmpty) ...[
                  const Text(
                    'Daha önce',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...earlierItems.map((item) => _buildNotificationCard(item)),
                ],

                if (todayItems.isEmpty && earlierItems.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: borderLight, width: 1),
                    ),
                    child: const Text(
                      'Gösterilecek bildirim bulunmuyor.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> item) {
    final bool isNew = item['isNew'] == true;
    final String bodyText = (item['body'] as String?) ?? '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderLight, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item['title'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: textDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item['meta'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12.5,
                color: textMuted,
              ),
            ),
            if (isNew) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: softPurpleBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Yeni',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                  ),
                ),
              ),
            ],
            if (bodyText.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                bodyText,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: textMuted,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}