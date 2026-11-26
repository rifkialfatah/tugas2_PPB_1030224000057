import 'package:get/get.dart';

import 'data/dao/barang_dao.dart';
import 'data/database/db_helper.dart';
import 'data/repo/barang_repo.dart';
import 'presentasion/controller/barang_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DbHelper());
    Get.put(BarangDao(dbHelper: Get.find<DbHelper>()));
    Get.put<BarangRepo>(BarangRepoImpl(dao: Get.find<BarangDao>()));
    Get.put(BarangController(repo: Get.find<BarangRepo>()));
  }
}
