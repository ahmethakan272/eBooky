import 'package:flutter/material.dart';
import 'package:ebooky/reader/reader_home_page.dart';
import 'package:ebooky/reader/explore_page.dart';
import 'package:ebooky/reader/store_page.dart';
import 'package:ebooky/reader/cart_page.dart';
import 'package:ebooky/reader/library_page.dart';

class NotesVocabularyPage extends StatefulWidget {
  const NotesVocabularyPage({super.key});

  @override
  State<NotesVocabularyPage> createState() =>
      _NotesVocabularyPageState();
}

class _NotesVocabularyPageState extends State<NotesVocabularyPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  final TextEditingController _searchController =
      TextEditingController();

  int _selectedFilterIndex = 0;
  String _selectedBookFilter = 'Tüm kitaplar';
  int _selectedNavIndex = 0;

  final List<String> _bookFilters = const [
    'Tüm kitaplar',
    'Mor Krallık',
    'Kayıp Zaman',
  ];

  // Yeni kayıt eklenebilmesi için const kaldırıldı.
  final List<Map<String, dynamic>> _items = [
    {
      'type': 'ALINTI',
      'badgeLabel': 'ALINTI',
      'group': 'Notlarım',
      'title': '',
      'quote': '“Bazı kapılar, yalnızca hikâyelere inananlar için açılır.”',
      'body': '',
      'book': 'Mor Krallık',
      'page': 42,
    },
    {
      'type': 'NOT',
      'badgeLabel': 'NOT',
      'group': 'Notlarım',
      'title': 'Bahçenin sırrı',
      'quote': '',
      'body':
          'Lavantaların kokusu, Lara’nın geçmişiyle bir bağ kuruyor olabilir.',
      'book': 'Mor Krallık',
      'page': 41,
    },
    {
      'type': 'KELİME',
      'badgeLabel': 'KELİME',
      'group': 'Kelimelerim',
      'title': 'Usulca',
      'quote': '',
      'body': 'Yavaşça, sessiz ve dikkatli bir biçimde.',
      'book': 'Mor Krallık',
      'page': 40,
    },
    {
      'type': 'KELİME',
      'badgeLabel': 'KELİME',
      'group': 'Kelimelerim',
      'title': 'Eşik',
      'quote': '',
      'body': 'Bir başlangıcın ya da değişimin sınırı.',
      'book': 'Mor Krallık',
      'page': 42,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _allCount => _items.length;

  int get _notesCount => _items
      .where((i) => i['type'] == 'ALINTI' || i['type'] == 'NOT')
      .length;

  int get _wordsCount =>
      _items.where((i) => i['type'] == 'KELİME').length;

  List<Map<String, dynamic>> _filteredByGroup(String group) {
    final query = _searchController.text.trim().toLowerCase();

    return _items.where((item) {
      if (item['group'] != group) return false;

      if (_selectedFilterIndex == 1 &&
          item['type'] != 'ALINTI' &&
          item['type'] != 'NOT') {
        return false;
      }

      if (_selectedFilterIndex == 2 &&
          item['type'] != 'KELİME') {
        return false;
      }

      if (_selectedBookFilter != 'Tüm kitaplar' &&
          item['book'] != _selectedBookFilter) {
        return false;
      }

      if (query.isEmpty) return true;

      final title = (item['title'] as String).toLowerCase();
      final quote = (item['quote'] as String).toLowerCase();
      final body = (item['body'] as String).toLowerCase();
      final book = (item['book'] as String).toLowerCase();

      return title.contains(query) ||
          quote.contains(query) ||
          body.contains(query) ||
          book.contains(query);
    }).toList();
  }

  // Yeni not veya kelime ekleme paneli
  Future<void> _showAddPanel() async {
    String selectedType = 'NOT';
    String selectedBook = 'Mor Krallık';

    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setPanelState) {
            final isWord = selectedType == 'KELİME';

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
                decoration: const BoxDecoration(
                  color: bgLight,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 42,
                          height: 5,
                          decoration: BoxDecoration(
                            color: borderLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Yeni kayıt oluştur',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        'Kitaplarından sana kalanları kaydet.',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Not / Kelime seçimi
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: softPurpleBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            _buildAddTypeButton(
                              label: 'Not',
                              isSelected: selectedType == 'NOT',
                              onTap: () {
                                setPanelState(() {
                                  selectedType = 'NOT';
                                });
                              },
                            ),
                            _buildAddTypeButton(
                              label: 'Kelime',
                              isSelected: selectedType == 'KELİME',
                              onTap: () {
                                setPanelState(() {
                                  selectedType = 'KELİME';
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        isWord ? 'Kelime' : 'Not başlığı',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        controller: titleController,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          color: textDark,
                        ),
                        decoration: InputDecoration(
                          hintText: isWord
                              ? 'Örn. Usulca'
                              : 'Örn. Bahçenin sırrı',
                          filled: true,
                          fillColor: surfaceWhite,
                          contentPadding: const EdgeInsets.all(15),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: primaryPurple,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        isWord ? 'Anlamı' : 'Notun',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        controller: bodyController,
                        maxLines: 4,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          color: textDark,
                        ),
                        decoration: InputDecoration(
                          hintText: isWord
                              ? 'Kelimenin anlamını yaz...'
                              : 'Notunu buraya yaz...',
                          alignLabelWithHint: true,
                          filled: true,
                          fillColor: surfaceWhite,
                          contentPadding: const EdgeInsets.all(15),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: primaryPurple,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'İlgili kitap',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),

                      const SizedBox(height: 8),

                      DropdownButtonFormField<String>(
                        value: selectedBook,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: surfaceWhite,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 5,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: borderLight,
                            ),
                          ),
                        ),
                        items: _bookFilters
                            .where((book) => book != 'Tüm kitaplar')
                            .map(
                              (book) => DropdownMenuItem<String>(
                                value: book,
                                child: Text(book),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setPanelState(() {
                              selectedBook = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 22),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final title =
                                titleController.text.trim();
                            final body =
                                bodyController.text.trim();

                            if (title.isEmpty || body.isEmpty) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Lütfen tüm alanları doldur.',
                                  ),
                                ),
                              );
                              return;
                            }

                            setState(() {
                              _items.insert(0, {
                                'type': selectedType,
                                'badgeLabel':
                                    isWord ? 'KELİME' : 'NOT',
                                'group': isWord
                                    ? 'Kelimelerim'
                                    : 'Notlarım',
                                'title': title,
                                'quote': '',
                                'body': body,
                                'book': selectedBook,
                                'page': '—',
                              });
                            });

                            Navigator.pop(sheetContext);

                            ScaffoldMessenger.of(this.context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                  isWord
                                      ? 'Kelime eklendi.'
                                      : 'Not eklendi.',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPurple,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Kaydet',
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
              ),
            );
          },
        );
      },
    );

    titleController.dispose();
    bodyController.dispose();
  }

  Widget _buildAddTypeButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? surfaceWhite : Colors.transparent,
            borderRadius: BorderRadius.circular(13),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight:
                  isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? primaryPurple : textMuted,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notesList = _filteredByGroup('Notlarım');
    final wordsList = _filteredByGroup('Kelimelerim');

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: textDark,
          ),
        ),
        titleSpacing: 0,
        title: const Text(
          'Notlar ve Kelimeler',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: textDark,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _showAddPanel,
            child: const Text(
              '+ Ekle',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: primaryPurple,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 2, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Satırlardan kalanlar, sana ait keşifler.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textMuted,
                ),
              ),

              const SizedBox(height: 18),

              // Arama alanı
              SizedBox(
                width: double.infinity,
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Not veya kelime ara',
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
              ),

              const SizedBox(height: 16),

              // Filtre sekmeleri
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: softPurpleBg.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    _buildSegmentTab(
                      index: 0,
                      label: 'Tümü ($_allCount)',
                    ),
                    _buildSegmentTab(
                      index: 1,
                      label: 'Notlar ($_notesCount)',
                    ),
                    _buildSegmentTab(
                      index: 2,
                      label: 'Kelimeler ($_wordsCount)',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Notlarım
              if (_selectedFilterIndex != 2) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Notlarım',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        final nextIndex =
                            (_bookFilters.indexOf(_selectedBookFilter) +
                                    1) %
                                _bookFilters.length;

                        setState(() {
                          _selectedBookFilter =
                              _bookFilters[nextIndex];
                        });
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _selectedBookFilter,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 16,
                            color: primaryPurple,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (notesList.isEmpty)
                  _buildEmptyCard(
                    'Gösterilecek not veya alıntı bulunamadı.',
                  )
                else
                  ...notesList.map(_buildNoteOrQuoteCard),

                const SizedBox(height: 12),
              ],

              // Kelimelerim
              if (_selectedFilterIndex != 1) ...[
                const Text(
                  'Kelimelerim',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),

                const SizedBox(height: 12),

                if (wordsList.isEmpty)
                  _buildEmptyCard(
                    'Gösterilecek kelime bulunamadı.',
                  )
                else
                  ...wordsList.map(_buildWordCard),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildSegmentTab({
    required int index,
    required String label,
  }) {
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
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              fontWeight:
                  isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? primaryPurple : textMuted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNoteOrQuoteCard(Map<String, dynamic> item) {
    final bool isQuote = item['type'] == 'ALINTI';
    final String title = (item['title'] as String?) ?? '';
    final String quote = (item['quote'] as String?) ?? '';
    final String body = (item['body'] as String?) ?? '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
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
              children: [
                Text(
                  item['badgeLabel'] as String,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: primaryPurple,
                    letterSpacing: 0.6,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Seçenekler menüsü daha sonra bağlanabilir.
                  },
                  child: const Icon(
                    Icons.more_horiz_rounded,
                    size: 20,
                    color: textMuted,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            if (isQuote && quote.isNotEmpty)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 3,
                      decoration: BoxDecoration(
                        color: softPurpleBg,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        quote,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            if (!isQuote) ...[
              if (title.isNotEmpty)
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),

              if (title.isNotEmpty && body.isNotEmpty)
                const SizedBox(height: 6),

              if (body.isNotEmpty)
                Text(
                  body,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                    height: 1.45,
                  ),
                ),
            ],

            const SizedBox(height: 12),

            Text(
              '${item['book']} · Sayfa ${item['page']}',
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

  Widget _buildWordCard(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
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
              children: [
                Text(
                  item['title'] as String,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                Text(
                  item['badgeLabel'] as String,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: primaryPurple,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              item['body'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                color: textMuted,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '${item['book']} · Sayfa ${item['page']}',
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

  Widget _buildEmptyCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderLight, width: 1),
      ),
      child: Text(
        message,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 13.5,
          color: textMuted,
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
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        border: Border(
          top: BorderSide(color: borderLight, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedNavIndex == index;
              final item = items[index];

              return GestureDetector(
                onTap: () {
                  if (index == 4) return;

                  final pages = <Widget>[
                    const ReaderHomePage(),
                    const ExplorePage(),
                    const StorePage(),
                    const CartPage(),
                    const LibraryPage(),
                  ];

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => pages[index],
                    ),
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
                        color:
                            isSelected ? chipBg : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: 22,
                        color:
                            isSelected ? primaryPurple : textMuted,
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
                        color:
                            isSelected ? primaryPurple : textMuted,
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