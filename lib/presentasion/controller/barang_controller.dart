import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/repo/barang_repo.dart';
import '../../model/barang.dart';

class BarangController extends GetxController {
  final BarangRepo repo;

  BarangController({required this.repo});

  var listBarang = <Barang>[].obs;
  var isLoading = false.obs;
  var editingId = RxnInt();

  final namaController = TextEditingController();
  final hargaController = TextEditingController();
  final stokController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    getBarang();
  }

  Future<void> getBarang() async {
    try {
      listBarang.value = await repo.getAll();
    } catch (e) {
      listBarang.clear();
    }
  }

  String? validateNama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    return null;
  }

  String? validateAngka(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tidak boleh kosong';
    }
    if (int.tryParse(value.trim()) == null) {
      return 'Harus angka';
    }
    return null;
  }

  Future<void> tambahBarang(Barang barang) async {
    try {
      await repo.insert(barang);
      clearForm();
      await getBarang();
      Get.snackbar(
        'Success',
        'Data ${barang.nama} berhasil ditambahkan',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error. $e', backgroundColor: Colors.red);
    }
  }

  Future<void> updateBarang(Barang barang) async {
    try {
      await repo.update(barang);
      clearForm();
      await getBarang();
      Get.snackbar(
        'Success',
        'Data ${barang.nama} berhasil diperbarui',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error. $e', backgroundColor: Colors.red);
    }
  }

  Future<void> hapusBarang(int id) async {
    try {
      await repo.delete(id);
      await getBarang();
      Get.snackbar(
        'Success',
        'Data barang berhasil dihapus',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error. $e', backgroundColor: Colors.red);
    }
  }

  Future<void> simpanBarang() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    final barang = Barang(
      id: editingId.value,
      nama: namaController.text.trim(),
      harga: int.parse(hargaController.text.trim()),
      stok: int.parse(stokController.text.trim()),
    );

    if (editingId.value == null) {
      await tambahBarang(barang);
    } else {
      await updateBarang(barang);
    }
    isLoading.value = false;
  }

  void editBarang(Barang barang) {
    editingId.value = barang.id;
    namaController.text = barang.nama;
    hargaController.text = barang.harga.toString();
    stokController.text = barang.stok.toString();
  }

  void clearForm() {
    editingId.value = null;
    namaController.clear();
    hargaController.clear();
    stokController.clear();
  }

  @override
  void onClose() {
    namaController.dispose();
    hargaController.dispose();
    stokController.dispose();
    super.onClose();
  }
}
