# 📚 ລະບົບຄັງຕາປຶ້ມ - Book Management System (Flutter)

ໂປຣເຈັກ Flutter ທີ່ແປງຈາກ React JSX ມາ Dart/Flutter ໂດຍຮັກສາ UI ໄວ້ຄືເກົ່າ.

## 🎨 ໜ້າ UI ທີ່ມີ

- ✅ Header ພ້ອມ Logo ແລະ ຊື່ລະບົບ (ທັງລາວ + ອັງກິດ)
- ✅ Search bar ຄົ້ນຫາໄດ້ (ID, ຊື່, ຜູ້ແຕ່ງ, ໝວດ)
- ✅ ລາຍການປຶ້ມ ພ້ອມ avatar, ລາຄາ, ຈຳນວນ
- ✅ ກົດການ໌ເຂົ້າເບິ່ງລາຍລະອຽດ (Bottom Sheet)
- ✅ ເພີ່ມປຶ້ມໃໝ່ (Dialog)
- ✅ Animation ໃນການໂຫລດ

## 🚀 ວິທີລັນ

### 1. ຕິດຕັ້ງ dependencies
```bash
cd book_system_flutter
flutter pub get
```

### 2. ລັນໃນ Chrome (Web)
```bash
flutter run -d chrome
```

### 3. ລັນໃນ Android Emulator
```bash
flutter run -d android
```

### 4. ລັນໃນ iOS Simulator (macOS only)
```bash
flutter run -d ios
```

### 5. Build APK
```bash
flutter build apk --release
```

## 📁 ໂຄງສ້າງໂປຣເຈັກ

```
lib/
├── main.dart                    # Entry point
├── models/
│   └── book.dart               # Book model
├── data/
│   └── sample_data.dart        # ຂໍ້ມູນຕົວຢ່າງ 8 ຫົວ
├── screens/
│   └── home_screen.dart        # ໜ້າຫຼັກ
└── widgets/
    ├── book_card.dart           # ກາຕ໌ປຶ້ມ
    ├── book_detail_sheet.dart   # Bottom sheet ລາຍລະອຽດ
    └── add_book_dialog.dart     # Dialog ເພີ່ມປຶ້ມ
```

## 🎨 Color Palette

| ສ່ວນ | ສີ |
|------|------|
| Background | `#0F0F1A` |
| Card | `#1E1E2E` |
| Header | `#1A1A2E` |
| Primary (Indigo) | `#6C63FF` |
| Avatar ສີ | Red, Orange, Green, Blue, Purple |

## 📝 Feature ທີ່ມີ

1. **ຄົ້ນຫາ** - ຄົ້ນຫາ real-time ທຸກ field
2. **ລາຍລະອຽດ** - ກົດໃສ່ກາຕ໌ເພື່ອເບິ່ງ bottom sheet
3. **ເພີ່ມ** - FAB button ລຸ່ມຂວາ ເປີດ dialog ເພີ່ມ
4. **Animation** - fade + slide animation ສຳລັບທຸກ card
5. **Hover effect** - (desktop/web) hover ໃສ່ card ຈະສ່ອງ

## ⚙️ Requirements

- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
