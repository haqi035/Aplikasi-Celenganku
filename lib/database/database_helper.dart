import 'package:sqflite/sqflite.dart' hide Transaction;
import 'package:path/path.dart';
import '../models/saving_item.dart';
import '../models/transaction.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('celenganku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Tabel untuk Saving Items
    await db.execute('''
      CREATE TABLE saving_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        imagePath TEXT,
        price REAL NOT NULL,
        targetCount INTEGER NOT NULL,
        currentAmount REAL NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL
      )
    ''');

    // Tabel untuk Transactions
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        savingItemId INTEGER NOT NULL,
        amount REAL NOT NULL,
        date TEXT NOT NULL,
        notes TEXT,
        FOREIGN KEY (savingItemId) REFERENCES saving_items (id) ON DELETE CASCADE
      )
    ''');

    // Index untuk performa query
    await db.execute('''
      CREATE INDEX idx_transactions_saving_item_id 
      ON transactions(savingItemId)
    ''');
  }

  // ========== Saving Items Operations ==========

  Future<int> insertSavingItem(SavingItem item) async {
    final db = await database;
    return await db.insert('saving_items', item.toMap());
  }

  Future<List<SavingItem>> getAllSavingItems() async {
    final db = await database;
    final result = await db.query('saving_items', orderBy: 'createdAt DESC');
    return result.map((map) => SavingItem.fromMap(map)).toList();
  }

  Future<SavingItem?> getSavingItem(int id) async {
    final db = await database;
    final result = await db.query(
      'saving_items',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isEmpty) return null;
    return SavingItem.fromMap(result.first);
  }

  Future<int> updateSavingItem(SavingItem item) async {
    final db = await database;
    return await db.update(
      'saving_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteSavingItem(int id) async {
    final db = await database;
    // Transactions akan terhapus otomatis karena CASCADE
    return await db.delete(
      'saving_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== Transaction Operations ==========

  Future<int> insertTransaction(Transaction transaction) async {
    final db = await database;
    // Seluruh operasi insert + update saldo dibungkus dalam satu transaction
    // tanpa memanggil helper lain yang memakai instance db di luar txn.
    return await db.transaction<int>((txn) async {
      // Insert transaction
      final id = await txn.insert('transactions', transaction.toMap());

      // Ambil saving_item langsung dari txn untuk menghindari nested access
      final itemRows = await txn.query(
        'saving_items',
        where: 'id = ?',
        whereArgs: [transaction.savingItemId],
      );

      if (itemRows.isNotEmpty) {
        final item = SavingItem.fromMap(itemRows.first);
        final newAmount = item.currentAmount + transaction.amount;
        await txn.update(
          'saving_items',
          {'currentAmount': newAmount},
          where: 'id = ?',
          whereArgs: [transaction.savingItemId],
        );
      }

      // Kembalikan id transaksi yang baru dibuat
      return id;
    });
  }

  Future<List<Transaction>> getTransactionsByItemId(int savingItemId) async {
    final db = await database;
    final result = await db.query(
      'transactions',
      where: 'savingItemId = ?',
      whereArgs: [savingItemId],
      orderBy: 'date DESC',
    );
    return result.map((map) => Transaction.fromMap(map)).toList();
  }

  Future<List<Transaction>> getAllTransactions() async {
    final db = await database;
    final result = await db.query('transactions', orderBy: 'date DESC');
    return result.map((map) => Transaction.fromMap(map)).toList();
  }

  Future<int> deleteTransaction(int id) async {
    final db = await database;
    // Seluruh proses baca transaksi, hapus, dan update saldo dilakukan
    // dalam satu transaction untuk mencegah database locked.
    return await db.transaction<int>((txn) async {
      // Dapatkan transaction untuk update currentAmount
      final rows = await txn.query(
        'transactions',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (rows.isEmpty) return 0;

      final trans = Transaction.fromMap(rows.first);

      // Delete transaction
      await txn.delete(
        'transactions',
        where: 'id = ?',
        whereArgs: [id],
      );

      // Update currentAmount di saving_item
      final itemRows = await txn.query(
        'saving_items',
        where: 'id = ?',
        whereArgs: [trans.savingItemId],
      );

      if (itemRows.isNotEmpty) {
        final item = SavingItem.fromMap(itemRows.first);
        final newAmount =
            (item.currentAmount - trans.amount).clamp(0.0, double.infinity);
        await txn.update(
          'saving_items',
          {'currentAmount': newAmount},
          where: 'id = ?',
          whereArgs: [trans.savingItemId],
        );
      }

      return 1;
    });
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

