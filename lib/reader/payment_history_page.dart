import 'package:flutter/material.dart';
import 'package:ebooky/reader/reader_home_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/reader/library_page.dart';
import 'package:ebooky/common/notifications.dart';
import 'package:ebooky/common/profile.dart';

class PaymentHistoryPage extends StatefulWidget {
  const PaymentHistoryPage({super.key});

  @override
  State<PaymentHistoryPage> createState() => _PaymentHistoryPageState();
}

class _PaymentHistoryPageState extends State<PaymentHistoryPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedFilterIndex = 0;
  bool _newestFirst = true;
  String? _expandedOrderId;
  int _selectedNavIndex = 0;

  final List<Map<String, String>> _orders = const [
    {
      'id': '1',
      'title': 'Mor Krallık',
      'date': '30 Kasım 2026',
      'orderNo': '#SP-1048',
      'status': 'Tamamlandı',
      'card': 'Kart •••• 4242',
      'amount': '₺89,90',
      'author': 'Elif Yılmaz',
      'format': 'E-Kitap (EPUB)',
    },
    {
      'id': '2',
      'title': 'Kayıp Zaman',
      'date': '22 Kasım 2026',
      'orderNo': '#SP-0984',
      'status': 'Tamamlandı',
      'card': 'Kart •••• 4242',
      'amount': '₺79,90',
      'author': 'Deniz Arslan',
      'format': 'E-Kitap (EPUB)',
    },
    {
      'id': '3',
      'title': 'Son Gizem',
      'date': '10 Kasım 2026',
      'orderNo': '#SP-0912',
      'status': 'Tamamlandı',
      'card': 'Kart •••• 4242',
      'amount': '₺69,90',
      'author': 'Mert Kaya',
      'format': 'E-Kitap (EPUB)',
    },
  ];

  List<Map<String, String>> get _visibleOrders {
    final list = _orders.where((order) {
      if (_selectedFilterIndex == 1) {
        return order['status'] == 'Tamamlandı';
      }
      return true;
    }).toList();

    if (!_newestFirst) {
      return list.reversed.toList();
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final orders = _visibleOrders;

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
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      size: 24,
                      color: textDark,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 38,
                      minHeight: 38,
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
                'Ödeme Geçmişi',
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
                'Kitap alışverişlerin ve ödeme kayıtların.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),

              const SizedBox(height: 16),

              // Filtre ve sıralama
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip(
                    label: 'Tümü',
                    isSelected: _selectedFilterIndex == 0,
                    onTap: () {
                      setState(() => _selectedFilterIndex = 0);
                    },
                  ),
                  _buildFilterChip(
                    label: 'Tamamlanan',
                    isSelected: _selectedFilterIndex == 1,
                    onTap: () {
                      setState(() => _selectedFilterIndex = 1);
                    },
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => _newestFirst = !_newestFirst);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Tarih',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            _newestFirst
                                ? Icons.arrow_drop_down_rounded
                                : Icons.arrow_drop_up_rounded,
                            size: 18,
                            color: primaryPurple,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Sipariş kartları
              ...orders.map(_buildOrderCard),

              const SizedBox(height: 4),

              Text(
                '${orders.length} işlem gösteriliyor',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12.5,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? primaryPurple : chipBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : primaryPurple,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(Map<String, String> order) {
    final String id = order['id']!;
    final bool isExpanded = _expandedOrderId == id;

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
            Text(
              order['title']!,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: textDark,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              '${order['date']} • ${order['orderNo']}',
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: textMuted,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ödeme durumu',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                ),
                Text(
                  order['status']!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['card']!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                ),
                Text(
                  order['amount']!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                  ),
                ),
              ],
            ),

            if (isExpanded) ...[
              const SizedBox(height: 14),

              const Divider(height: 1, thickness: 1, color: borderLight),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Yazar',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      color: textMuted,
                    ),
                  ),
                  Text(
                    order['author']!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: textDark,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Format',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      color: textMuted,
                    ),
                  ),
                  Text(
                    order['format']!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: textDark,
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _expandedOrderId = isExpanded ? null : id;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: softPurpleBg,
                  foregroundColor: primaryPurple,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  isExpanded ? 'Detayı Gizle' : 'Sipariş Detayı',
                  style: const TextStyle(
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
                    const LibraryPage(),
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
