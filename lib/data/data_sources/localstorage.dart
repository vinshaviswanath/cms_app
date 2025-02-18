// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

// class DatabaseHelper {
//   static final DatabaseHelper _instance = DatabaseHelper._internal();
//   static Database? _database;

//   DatabaseHelper._internal();

//   factory DatabaseHelper() => _instance;

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }

//   Future<Database> _initDatabase() async {
//     String path = join(await getDatabasesPath(), 'CMS_data.db');
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: (db, version) {
//         db.execute('''
//           CREATE TABLE login(
//             id INTEGER PRIMARY KEY AUTOINCREMENT,
//             userId INTEGER,
//             accessToken TEXT,
//             username TEXT,
//             tokenExpiry TEXT
//           )
//         ''');
//       },
//     );
//   }

//   Future<void> insertLoginData(int userId, String accessToken, String username,
//       String tokenExpiry) async {
//     final db = await database;
//     await db.insert(
//       'login',
//       {
//         'userId': userId,
//         'accessToken': accessToken,
//         'username': username,
//         'tokenExpiry': tokenExpiry,
//       },
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//   }

//   Future<Map<String, dynamic>?> getLoginData() async {
//     final db = await database;
//     List<Map<String, dynamic>> maps = await db.query('login', limit: 1);
//     if (maps.isNotEmpty) return maps.first;
//     return null;
//   }

//   Future<void> deleteLoginData() async {
//     final db = await database;
//     await db.delete('login');
//   }
// }
