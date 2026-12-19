import 'dart:io';

import 'package:yugmora_client/yugmora_client.dart';

Future<void> main(List<String> args) async {
  if (args.length > 1) {
    stderr.writeln('Usage: check_backend.dart [server-url]');
    exitCode = 64;
    return;
  }
  final endpoint = Uri.tryParse(
    args.isEmpty ? 'http://localhost:8080/' : args.single,
  );
  if (endpoint == null ||
      !endpoint.hasAuthority ||
      (endpoint.scheme != 'http' && endpoint.scheme != 'https')) {
    stderr.writeln('Provide a Serverpod HTTP or HTTPS base URL.');
    exitCode = 64;
    return;
  }

  final client = Client(endpoint.toString());
  try {
    final greeting = await client.greeting
        .hello('Jagathi connectivity check')
        .timeout(const Duration(seconds: 10));
    stdout.writeln('Greeting API succeeded: ${greeting.message}');

    final page = await client.place
        .discoverPlaces(limit: 1, offset: 0)
        .timeout(const Duration(seconds: 10));
    stdout.writeln(
      'Discover API succeeded. Returned ${page.items.length} of '
      '${page.totalCount} places.',
    );
  } on ApiException catch (error) {
    stderr.writeln('Backend API returned ${error.code}.');
    exitCode = 1;
  } on Exception catch (error) {
    stderr.writeln('Backend API request failed (${error.runtimeType}).');
    exitCode = 1;
  } finally {
    client.close();
  }
}
