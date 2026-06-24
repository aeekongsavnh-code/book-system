import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const BookStoreApp());
}

class BookStoreApp extends StatelessWidget {
  const BookStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ຮ້ານສຳມຸດ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4226),
          brightness: Brightness.light,
        ),
        fontFamily: 'Phetsarath',
      ),
      home: const BookPage(),
    );
  }
}

// ============================================================
// Model
// ============================================================
class Book {
  final String id;
  final String name;
  final String description;
  final double price;
  final int pages;

  const Book({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.pages,
  });
}

// ============================================================
// Sample Data
// ============================================================
final List<Book> _sampleBooks = [
  const Book(id: 'b003', name: 'Harry Potter 3', description: 'ນິຍາຍເວດມົນ', price: 360000, pages: 335),
  const Book(id: 'b004', name: 'Cartoon', description: 'ໜັງສືການ໌ຕູ', price: 270000, pages: 200),
  const Book(id: 'b005', name: 'Cartoon 2', description: 'ໜັງສືການ໌ຕູ 2', price: 290000, pages: 220),
  const Book(id: 'b006', name: 'Cartoon 3', description: 'ໜັງສືການ໌ຕູ 3', price: 310000, pages: 230),
  const Book(id: 'b007', name: 'React', description: 'ໂປຣແກຣມມິງ React', price: 400000, pages: 300),
  const Book(id: 'b008', name: 'React 2', description: 'ໂປຣແກຣມມິງ React 2', price: 420000, pages: 320),
  const Book(id: 'b009', name: 'React 3', description: 'ໂປຣແກຣມມິງ React 3', price: 430000, pages: 340),
  const Book(id: 'b010', name: 'Flutter', description: 'ໂປຣແກຣມມິງ Flutter', price: 200000, pages: 300),
  const Book(id: 'b011', name: 'Flutter 2', description: 'ໂປຣແກຣມມິງ Flutter 2', price: 250000, pages: 250),
  const Book(id: 'b012', name: 'Flutter 3', description: 'ໂປຣແກຣມມິງ Flutter 3', price: 280000, pages: 280),
];

// ============================================================
// Palette
// ============================================================
const _brown900 = Color(0xFF3E2723);
const _brown700 = Color(0xFF5D4037);
const _brown500 = Color(0xFF795548);
const _amber400 = Color(0xFFFFCA28);
const _amber100 = Color(0xFFFFF8E1);
const _cream = Color(0xFFFDF6EC);
const _cardWhite = Color(0xFFFFFFFF);

// ============================================================
// BookPage
// ============================================================
class BookPage extends StatefulWidget {
  const BookPage({super.key});

  @override
  State<BookPage> createState() => _BookPageState();
}

class _BookPageState extends State<BookPage> with TickerProviderStateMixin {
  final List<Book> _books = List.from(_sampleBooks);
  late AnimationController _fabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Book> get _filteredBooks => _books
      .where((b) =>
          b.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          b.id.toLowerCase().contains(_searchQuery.toLowerCase()))
      .toList();

  void _openAddBookSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddBookSheet(
        onSave: (book) {
          setState(() => _books.insert(0, book));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredBooks;

    return Scaffold(
      backgroundColor: _cream,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ──────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: _brown900,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () {},
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 56, bottom: 16),
              title: const Text(
                'ຈັດການສຳມຸດ',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  letterSpacing: 0.5,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_brown900, _brown700],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // decorative circles
                  Positioned(
                    top: -20,
                    right: -20,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.05),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 60,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _amber400.withOpacity(0.2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Search Bar ───────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: const TextStyle(color: _brown900),
                decoration: InputDecoration(
                  hintText: 'ຄົ້ນຫາສຳມຸດ...',
                  hintStyle: TextStyle(color: _brown500.withOpacity(0.6)),
                  prefixIcon: const Icon(Icons.search, color: _brown500),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: _brown500),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: _cardWhite,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: _brown500.withOpacity(0.15)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _brown500, width: 1.5),
                  ),
                ),
              ),
            ),
          ),

          // ── Count label ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Text(
                'ທັງໝົດ ${filtered.length} ລາຍການ',
                style: TextStyle(
                  color: _brown500.withOpacity(0.7),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // ── Book List ────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _BookCard(
                    book: filtered[index],
                    index: index,
                    onDelete: () {
                      setState(() => _books.remove(filtered[index]));
                    },
                  );
                },
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),

      // ── FAB ─────────────────────────────────────────────────
      floatingActionButton: ScaleTransition(
        scale: CurvedAnimation(parent: _fabController, curve: Curves.elasticOut),
        child: FloatingActionButton.extended(
          onPressed: _openAddBookSheet,
          backgroundColor: _amber400,
          foregroundColor: _brown900,
          elevation: 4,
          icon: const Icon(Icons.add_rounded, size: 22),
          label: const Text(
            'ເພີ່ມລົ້ມ',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// BookCard
// ============================================================
class _BookCard extends StatefulWidget {
  final Book book;
  final int index;
  final VoidCallback onDelete;

  const _BookCard({
    required this.book,
    required this.index,
    required this.onDelete,
  });

  @override
  State<_BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<_BookCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300 + widget.index * 40),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // colour per category
  Color get _accentColor {
    final name = widget.book.name.toLowerCase();
    if (name.contains('flutter')) return const Color(0xFF0553B1);
    if (name.contains('react')) return const Color(0xFF20B2AA);
    if (name.contains('cartoon')) return const Color(0xFFE67E22);
    if (name.contains('harry')) return const Color(0xFF8E44AD);
    return _brown500;
  }

  IconData get _bookIcon {
    final name = widget.book.name.toLowerCase();
    if (name.contains('flutter')) return Icons.phone_android_rounded;
    if (name.contains('react')) return Icons.code_rounded;
    if (name.contains('cartoon')) return Icons.draw_rounded;
    if (name.contains('harry')) return Icons.auto_stories_rounded;
    return Icons.menu_book_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: _cardWhite,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: _brown900.withOpacity(0.07),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // coloured left strip + icon
                  Container(
                    width: 56,
                    color: _accentColor.withOpacity(0.12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_bookIcon, color: _accentColor, size: 24),
                        const SizedBox(height: 6),
                        Text(
                          widget.book.id,
                          style: TextStyle(
                            color: _accentColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // main content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.book.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: _brown900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.book.description,
                            style: TextStyle(
                              color: _brown500.withOpacity(0.75),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              // price chip
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _amber100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${_formatPrice(widget.book.price)} ກີບ',
                                  style: const TextStyle(
                                    color: _brown700,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              // pages chip
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _accentColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.article_outlined,
                                        size: 12, color: _accentColor),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${widget.book.pages} ໜ້າ',
                                      style: TextStyle(
                                        color: _accentColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // action menu
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: _brown500),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    onSelected: (v) {
                      if (v == 'delete') widget.onDelete();
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          leading: Icon(Icons.edit_outlined, size: 18),
                          title: Text('ແກ້ໄຂ'),
                          dense: true,
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: ListTile(
                          leading: Icon(Icons.delete_outline,
                              size: 18, color: Colors.red),
                          title: Text('ລຶບ',
                              style: TextStyle(color: Colors.red)),
                          dense: true,
                        ),
                      ),
                    ],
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

// ============================================================
// Add Book Bottom Sheet
// ============================================================
class _AddBookSheet extends StatefulWidget {
  final void Function(Book) onSave;
  const _AddBookSheet({required this.onSave});

  @override
  State<_AddBookSheet> createState() => _AddBookSheetState();
}

class _AddBookSheetState extends State<_AddBookSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _pagesCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _pagesCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 600));

    final book = Book(
      id: 'b${DateTime.now().millisecondsSinceEpoch % 10000}',
      name: _nameCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      price: double.parse(_priceCtrl.text.trim()),
      pages: int.parse(_pagesCtrl.text.trim()),
    );

    widget.onSave(book);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('ບັນທຶກສຳເລັດ!'),
          ]),
          backgroundColor: _brown700,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottomPad),
      decoration: const BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // title row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_brown700, _brown500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.add_rounded,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              const Text(
                'ເພີ່ມສຳມຸດໃໝ່',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: _brown900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Form(
            key: _formKey,
            child: Column(
              children: [
                _buildField(
                  controller: _nameCtrl,
                  label: 'ຊື່ສຳມຸດ',
                  hint: 'ເຊັ່ນ: Flutter Basics',
                  icon: Icons.book_outlined,
                  validator: (v) =>
                      v!.trim().isEmpty ? 'ກະລຸນາໃສ່ຊື່ສຳມຸດ' : null,
                ),
                const SizedBox(height: 14),
                _buildField(
                  controller: _descCtrl,
                  label: 'ລາຍລະອຽດ',
                  hint: 'ອະທິບາຍສັ້ນໆ...',
                  icon: Icons.description_outlined,
                  validator: (v) =>
                      v!.trim().isEmpty ? 'ກະລຸນາໃສ່ລາຍລະອຽດ' : null,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        controller: _priceCtrl,
                        label: 'ລາຄາ (ກີບ)',
                        hint: '0',
                        icon: Icons.payments_outlined,
                        keyboard: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: (v) =>
                            v!.trim().isEmpty ? 'ໃສ່ລາຄາ' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildField(
                        controller: _pagesCtrl,
                        label: 'ຈຳນວນໜ້າ',
                        hint: '0',
                        icon: Icons.article_outlined,
                        keyboard: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: (v) =>
                            v!.trim().isEmpty ? 'ໃສ່ໜ້າ' : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Save button
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: _brown900,
                foregroundColor: Colors.white,
                disabledBackgroundColor: _brown500,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: _saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.save_rounded, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'ບັນທຶກສຳມຸດ',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType keyboard = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      inputFormatters: inputFormatters,
      validator: validator,
      style: const TextStyle(color: _brown900, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: _brown500, size: 20),
        labelStyle: const TextStyle(color: _brown500, fontSize: 13),
        hintStyle: TextStyle(color: _brown500.withOpacity(0.4), fontSize: 13),
        filled: true,
        fillColor: _cream,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _brown500.withOpacity(0.18)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _brown700, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }
}

// ============================================================
// Helper
// ============================================================
String _formatPrice(double price) {
  final s = price.toStringAsFixed(0);
  final buf = StringBuffer();
  int count = 0;
  for (int i = s.length - 1; i >= 0; i--) {
    if (count > 0 && count % 3 == 0) buf.write(',');
    buf.write(s[i]);
    count++;
  }
  return buf.toString().split('').reversed.join();
}
