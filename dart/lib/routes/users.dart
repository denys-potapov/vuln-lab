import 'dart:io';

import '../src/user_repository.dart';

// Relative import, repository created in a local variable
Future<void> handleUser(HttpRequest request) async {
  final id = request.uri.queryParameters['id'] ?? '';
  final repo = UserRepository();
  final rows = repo.findUser(id);
  request.response.write(rows.length);
  await request.response.close();
}
