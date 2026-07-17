import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  static Database? _database;

  factory LocalStorageService() {
    return _instance;
  }

  LocalStorageService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'NovaStoreDB.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // BÖLÜM 1: Veri Tabanı Tasarımı (Tablo Oluşturma)
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Categories (
        CategoryID INTEGER PRIMARY KEY AUTOINCREMENT,
        CategoryName TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Products (
        ProductID INTEGER PRIMARY KEY AUTOINCREMENT,
        ProductName TEXT NOT NULL,
        Price REAL NOT NULL,
        Stock INTEGER DEFAULT 0,
        CategoryID INTEGER,
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Customers (
        CustomerID INTEGER PRIMARY KEY AUTOINCREMENT,
        FullName TEXT NOT NULL,
        City TEXT,
        Email TEXT UNIQUE NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Orders (
        OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
        CustomerID INTEGER,
        OrderDate TEXT DEFAULT CURRENT_TIMESTAMP,
        TotalAmount REAL,
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE OrderDetails (
        DetailID INTEGER PRIMARY KEY AUTOINCREMENT,
        OrderID INTEGER,
        ProductID INTEGER,
        Quantity INTEGER NOT NULL,
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
      )
    ''');

    await _insertDummyData(db);
  }

  // BÖLÜM 2: Örnek Veri Girişi (Insert)
  Future<void> _insertDummyData(Database db) async {
    // 5 adet Kategori
    await db.rawInsert("INSERT INTO Categories (CategoryName) VALUES ('Elektronik')");
    await db.rawInsert("INSERT INTO Categories (CategoryName) VALUES ('Giyim')");
    await db.rawInsert("INSERT INTO Categories (CategoryName) VALUES ('Kitap')");
    await db.rawInsert("INSERT INTO Categories (CategoryName) VALUES ('Kozmetik')");
    await db.rawInsert("INSERT INTO Categories (CategoryName) VALUES ('Ev ve Yaşam')");

    // Görseldeki hocanın ürünleri ve fiyatları
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('iPhone 15 Pro', 999.00, 15, 1)");
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('MacBook Pro 14', 1599.00, 8, 1)");
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('iPad Air', 599.00, 25, 1)");
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('HomePod', 299.00, 18, 1)");
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('HomePod Mini', 99.00, 5, 1)");
    await db.rawInsert("INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES ('Pamuklu Tişört', 25.00, 50, 2)");

    // Müşteriler
    await db.rawInsert("INSERT INTO Customers (FullName, City, Email) VALUES ('Ahmet Yılmaz', 'İstanbul', 'ahmet@email.com')");
    await db.rawInsert("INSERT INTO Customers (FullName, City, Email) VALUES ('Elif Kaya', 'Ankara', 'elif@email.com')");

    // Siparişler
    await db.rawInsert("INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES (1, '2026-07-10 10:30:00', 1098.00)");
    await db.rawInsert("INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (1, 5, 1)");
    await db.rawInsert("INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (1, 1, 1)");
  }

  // Arayüz için tüm ürünleri getirme fonksiyonu
  Future<List<Map<String, dynamic>>> getAllProducts() async {
    final db = await database;
    return await db.query('Products');
  }
}