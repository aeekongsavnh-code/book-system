import 'package:flutter/material.dart';
import '../models/book.dart';

class AddBookDialog extends StatefulWidget {
  final Function(Book) onAdd;

  const AddBookDialog({super.key, required this.onAdd});

  @override
  State<AddBookDialog> createState() => _AddBookDialogState();
}

class _AddBookDialogState extends State<AddBookDialog> {
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();

  InputDecoration _inputDeco(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
      filled: true,
      fillColor: const Color(0xFF2A2A3E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ),
    );
  }

  void _submit() {
    if (_titleCtrl.text.isEmpty) return;
    final book = Book(
      id: 'b${DateTime.now().millisecondsSinceEpoch % 1000}',
      title: _titleCtrl.text,
      author: _authorCtrl.text.isEmpty ? 'ບໍ່ລະບຸ' : _authorCtrl.text,
      category: _categoryCtrl.text.isEmpty ? 'ທົ່ວໄປ' : _categoryCtrl.text,
      price: double.tryParse(_priceCtrl.text) ?? 0,
      stock: int.tryParse(_stockCtrl.text) ?? 0,
      avatarColorIndex: DateTime.now().millisecond % 5,
    );
    widget.onAdd(book);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '➕ ເພີ່ມປຶ້ມໃໝ່',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _titleCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDeco('ຊື່ປຶ້ມ *', 'ໃສ່ຊື່ປຶ້ມ...'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _authorCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDeco('ຜູ້ແຕ່ງ', 'ໃສ່ຊື່ຜູ້ແຕ່ງ...'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _categoryCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDeco('ໝວດໝູ່', 'ເຊັ່ນ: ວັນນະຄະດີ, ວິທະຍາສາດ...'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priceCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDeco('ລາຄາ (ກີບ)', 'ເຊັ່ນ: 300000'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _stockCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDeco('ຈຳນວນ (ຫົວ)', 'ເຊັ່ນ: 100'),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('ບັນທຶກ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('ຍົກເລີກ', style: TextStyle(color: Colors.white.withOpacity(0.5))),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
