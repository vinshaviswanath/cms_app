// import 'package:sqflite/sqflite.dart';

// class datbase{
//   _onCreate(Database db, int version) async {
//   // Database is created, create the table
//   await db.execute(
//     "CREATE TABLE Test (id INTEGER PRIMARY KEY, value TEXT)");
// }

// _onUpgrade(Database db, int oldVersion, int newVersion) async {
//   // Database version is updated, alter the table
//   await db.execute("ALTER TABLE Test ADD name TEXT");
// }

// // Special callback used for onDowngrade here to recreate the database
// var db = await openDatabase(path,
//   version: 1,
//   onCreate: _onCreate,
//   onUpgrade: _onUpgrade,
//   onDowngrade: onDatabaseDowngradeDelete);
// }