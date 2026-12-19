import 'dart:convert';
import 'dart:io';

/// Safe manual diagnostic script for verifying live Gnani Evon v3.5 LLM access
/// at `POST https://api.vachana.ai/v1/chat/completions`.
///
/// Reads `shared.gnaniApiKey` from `config/passwords.yaml` without printing or
/// logging the key, sends one minimal non-sensitive request, and reports HTTP
/// status + parsed completion metadata.
Future<void> main() async {
  final passwordsFile = File('config/passwords.yaml');
  if (!passwordsFile.existsSync()) {
    stderr.writeln(
      'config/passwords.yaml not found. Run from yugmora_server/.',
    );
    exitCode = 1;
    return;
  }

  final match = RegExp(
    r'''gnaniApiKey:\s*['"]?([^'"\s#]+)['"]?''',
  ).firstMatch(passwordsFile.readAsStringSync());
  final apiKey = match?.group(1)?.trim();
  if (apiKey == null || apiKey.isEmpty) {
    stderr.writeln(
      'shared.gnaniApiKey is not configured in config/passwords.yaml.',
    );
    exitCode = 1;
    return;
  }

  final payload = jsonEncode({
    'model': 'evon-v3.5',
    'messages': [
      {'role': 'user', 'content': 'Reply with OK.'},
    ],
    'max_tokens': 16,
    'temperature': 0.1,
    'reasoning_effort': 'none',
  });

  final client = HttpClient()..connectionTimeout = const Duration(seconds: 25);
  try {
    final req = await client.postUrl(
      Uri.parse('https://api.vachana.ai/v1/chat/completions'),
    );
    req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $apiKey');
    req.headers.set(
      HttpHeaders.contentTypeHeader,
      'application/json; charset=utf-8',
    );
    final bytes = utf8.encode(payload);
    req.contentLength = bytes.length;
    req.add(bytes);

    final resp = await req.close();
    final respText = await utf8.decoder.bind(resp).join();
    stdout.writeln('HTTP status: ${resp.statusCode}');
    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      final decoded = jsonDecode(respText) as Map<String, dynamic>;
      final choices = decoded['choices'] as List<dynamic>;
      final first = choices.first as Map<String, dynamic>;
      final msg = first['message'] as Map<String, dynamic>;
      stdout.writeln(
        'Model=${decoded['model']} id=${decoded['id']} '
        'content_length=${(msg['content'] as String).length}',
      );
    } else {
      stderr.writeln('Evon diagnostic failed with status ${resp.statusCode}.');
      exitCode = 1;
    }
  } finally {
    client.close(force: true);
  }
}
