import 'package:flutter/material.dart';
import '../models/book.dart';
import '../data/sample_data.dart';
import '../widgets/book_card.dart';
import '../widgets/book_detail_sheet.dart';
import '../widgets/add_book_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _searchCtrl = TextEditingController();
  List<Book> _books = List.from(sampleBooks);
  List<Book> _filtered = List.from(sampleBooks);
  String _searchQuery = '';
  late AnimationController _headerAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _headerAnim = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _headerAnim, curve: Curves.easeOut),
    );
    _headerAnim.forward();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _headerAnim.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filtered = _books.where((b) {
        return b.id.toLowerCase().contains(_searchQuery) ||
            b.title.toLowerCase().contains(_searchQuery) ||
            b.author.toLowerCase().contains(_searchQuery) ||
            b.category.toLowerCase().contains(_searchQuery);
      }).toList();
    });
  }

  void _onAddBook(Book book) {
    setState(() {
      _books.add(book);
      _filtered = _books;
      _searchCtrl.clear();
      _searchQuery = '';
    });
  }

  void _onDeleteBook(String id) {
    setState(() {
      _books.removeWhere((b) => b.id == id);
      _filtered = _books;
    });
  }

  void _showBookDetail(Book book) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BookDetailSheet(book: book),
    );
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddBookDialog(onAdd: _onAddBook),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: Column(
          children: [
            // ======== HEADER ========
            FadeTransition(
              opacity: _fadeAnim,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                  ),
                ),
                child: Column(
                  children: [
                    // Logo row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text('📚', style: TextStyle(fontSize: 28)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'ຈັດການຂໍ້ມູນປື້ມ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Book Management System',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.45),
                        fontSize: 13,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Search Bar
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1E2E),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                              ),
                            ),
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: _onSearch,
                              style: const TextStyle(color: Colors.white, fontSize: 15),
                              decoration: InputDecoration(
                                hintText: 'ຄົ້ນຫາ ID, ຊື່, ຜູ້ແຕ່ງ, ໝວດ...',
                                hintStyle: TextStyle(color: Colors.white.withOpacity(0.35), fontSize: 14),
                                prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.4), size: 20),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => _onSearch(_searchCtrl.text),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
                              ),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6C63FF).withOpacity(0.4),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: const Text(
                              'ຄົ້ນຫາ',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ======== BOOK LIST ========
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                children: [
                  // Section header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'ລາຍການທັງໝົດ',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF6C63FF).withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            '${_filtered.length} ຫົວ',
                            style: const TextStyle(
                              color: Color(0xFF6C63FF),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Book cards
                  if (_filtered.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(60),
                        child: Column(
                          children: [
                            Text('🔍', style: const TextStyle(fontSize: 48)),
                            const SizedBox(height: 16),
                            Text(
                              'ບໍ່ພົບປຶ້ມ',
                              style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...List.generate(_filtered.length, (i) {
                      return TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: Duration(milliseconds: 300 + i * 60),
                        curve: Curves.easeOut,
                        builder: (_, v, child) => Transform.translate(
                          offset: Offset(0, 20 * (1 - v)),
                          child: Opacity(opacity: v, child: child),
                        ),
                        child: BookCard(
                          book: _filtered[i],
                          onTap: () => _showBookDetail(_filtered[i]),
                        ),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),

      // ======== FAB ========
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 8,
        icon: const Icon(Icons.add_rounded, size: 24),
        label: const Text(
          'ເພີ່ມປຶ້ມ',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
    );
  }
}
