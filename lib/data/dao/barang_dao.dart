import 'package:tugas2_103022400057/data/database/db_helper.dart';
import 'package:tugas2_103022400057/model/barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required this._dbHelper});

  static const _table = DbHelper.tableBarang;

  Future<int> insert(Barang barang) async {
    final db = await _dbHelper.database;
    final data = barang.toMap()..remove('id');
    return db.insert(_table, data);
  }

  Future<List<Barang>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query(_table, orderBy: 'nama ASC');
    return rows.map(Barang.fromMap).toList();
  }

  Future<int> update(Barang barang) async {
    final db = await _dbHelper.database;
    return db.update(
      _table,
      {'nama': barang.nama, 'harga': barang.harga, 'stok': barang.stok},
      where: 'id = ?',
      whereArgs: [barang.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
