import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tugas2_103022400057/data/repo/barang_repo.dart';
import 'package:tugas2_103022400057/model/barang.dart';
import 'package:tugas2_103022400057/presentasion/controller/barang_controller.dart';
import 'package:tugas2_103022400057/presentasion/pages/barang_page.dart';

class FakeBarangRepo implements BarangRepo {
  final List<Barang> _items = [];

  @override
  Future<List<Barang>> getAll() async => List.unmodifiable(_items);

  @override
  Future<int> insert(Barang barang) async {
    _items.add(barang.copyWith(id: _items.length + 1));
    return 1;
  }

  @override
  Future<int> update(Barang barang) async {
    final index = _items.indexWhere((item) => item.id == barang.id);
    if (index < 0) return 0;
    _items[index] = barang;
    return 1;
  }

  @override
  Future<int> delete(int id) async {
    final before = _items.length;
    _items.removeWhere((item) => item.id == id);
    return before - _items.length;
  }
}

void main() {
  Get.testMode = true;

  testWidgets('CRUD barang page works end to end', (tester) async {
    Get.put(BarangController(repo: FakeBarangRepo()));

    await tester.pumpWidget(const GetMaterialApp(home: BarangPage()));
    await tester.pumpAndSettle();

    expect(find.text('CRUD Barang'), findsOneWidget);
    expect(find.text('Nama Barang'), findsOneWidget);
    expect(find.text('Belum ada data barang'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Meja');
    await tester.enterText(find.byType(TextFormField).at(1), '150000');
    await tester.enterText(find.byType(TextFormField).at(2), '7');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Meja'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit));
    await tester.pumpAndSettle();
    expect(find.text('Perbarui'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Kursi');
    await tester.tap(find.text('Perbarui'));
    await tester.pumpAndSettle();
    expect(find.text('Kursi'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    expect(find.text('Hapus data'), findsOneWidget);

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada data barang'), findsOneWidget);

    Get.closeAllSnackbars();
    await tester.pumpAndSettle();
    Get.reset();
  });
}
