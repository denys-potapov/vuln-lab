import 'dart:io';

import 'package:dart_lab/data.dart';

// package: import through a barrel file, repository passed in as a field
class ReportService {
  final UserRepository repo;

  ReportService(this.repo);

  Future<void> handleReport(HttpRequest request) async {
    final owner = request.uri.queryParameters['owner'] ?? '';
    final rows = repo.findUser(owner);
    request.response.write('report for ${rows.length} users');
    await request.response.close();
  }
}
