import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_profile.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('profile.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE profile (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        about_me TEXT
      )
      ''');
  }

  Future<UserProfile> getProfile() async {
    final db = await instance.database;
    final maps = await db.query('profile', limit: 1);

    if (maps.isNotEmpty) {
      return UserProfile.fromMap(maps.first);
    } else {
      // Create a default profile if none exists
      final defaultProfile = UserProfile(
        name: 'Nguyễn Văn A',
        email: '64570145@st.utc2.edu.vn',
        aboutMe: '',
      );
      await insertProfile(defaultProfile);
      return defaultProfile;
    }
  }

  Future<int> insertProfile(UserProfile profile) async {
    final db = await instance.database;
    return await db.insert('profile', profile.toMap());
  }

  Future<int> updateProfile(UserProfile profile) async {
    final db = await instance.database;
    return db.update(
      'profile',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }
}
