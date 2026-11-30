import 'dart:io';

import 'package:dart_lab/data.dart';
import 'package:dart_lab/routes/users.dart';
import 'package:dart_lab/services/report_service.dart';

Future<void> main() async {
  final reports = ReportService(UserRepository());
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 8080);

  await for (final request in server) {
    switch (request.uri.path) {
      case '/users':
        await handleUser(request);
      case '/report':
        await reports.handleReport(request);
      default:
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
    }
  }
}
