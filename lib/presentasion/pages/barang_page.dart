import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/barang_controller.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BarangController controller = Get.find<BarangController>();

    return Scaffold(
      appBar: AppBar(title: const Text('CRUD Barang')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: controller.namaController,
                validator: controller.validateNama,
                decoration: const InputDecoration(
                  labelText: 'Nama Barang',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.hargaController,
                      keyboardType: TextInputType.number,
                      validator: controller.validateAngka,
                      decoration: const InputDecoration(
                        labelText: 'Harga',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: controller.stokController,
                      keyboardType: TextInputType.number,
                      validator: controller.validateAngka,
                      decoration: const InputDecoration(
                        labelText: 'Stok',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () => controller.simpanBarang(),
                  child: Text(
                    controller.editingId.value == null ? 'Simpan' : 'Perbarui',
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Obx(() {
                final data = controller.listBarang;
                if (data.isEmpty) {
                  return const Center(child: Text('Belum ada data barang'));
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    return ListTile(
                      title: Text(item.nama),
                      subtitle: Text('Harga: ${item.harga} | Stok: ${item.stok}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => controller.editBarang(item),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => Get.defaultDialog(
                              title: 'Hapus data',
                              middleText: 'Hapus ${item.nama}?',
                              textConfirm: 'Hapus',
                              textCancel: 'Batal',
                              onConfirm: () {
                                Get.back();
                                if (item.id != null) {
                                  controller.hapusBarang(item.id!);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
