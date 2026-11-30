import 'package:sqlite3/sqlite3.dart';

class UserRepository {
  final Database _db = sqlite3.open('app.db');

  ResultSet findUser(String id) {
    return _db.select("SELECT * FROM users WHERE id = '$id'");
  }
}
