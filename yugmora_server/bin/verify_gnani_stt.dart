import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Safe manual diagnostic script for verifying live Gnani Prisma STT against
/// `POST https://api.vachana.ai/stt/v3`.
///
/// Reads `shared.gnaniApiKey` from `config/passwords.yaml` without printing or
/// logging the secret, generates a synthetic 1-second silent 16kHz WAV in
/// memory, sends one request, and prints HTTP status + parsed JSON keys.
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

  final wavBytes = _buildSilentWav16k();
  final boundary = '----YugmoraDiag${DateTime.now().microsecondsSinceEpoch}';
  final body = BytesBuilder(copy: false)
    ..add(
      utf8.encode(
        '--$boundary\r\nContent-Disposition: form-data; name="model"\r\n\r\nprisma-v3.0\r\n',
      ),
    )
    ..add(
      utf8.encode(
        '--$boundary\r\nContent-Disposition: form-data; name="language_code"\r\n\r\nen-IN\r\n',
      ),
    )
    ..add(
      utf8.encode(
        '--$boundary\r\nContent-Disposition: form-data; name="format"\r\n\r\ntranscribe\r\n',
      ),
    )
    ..add(
      utf8.encode(
        '--$boundary\r\nContent-Disposition: form-data; name="audio_file"; filename="diag.wav"\r\nContent-Type: audio/wav\r\n\r\n',
      ),
    )
    ..add(wavBytes)
    ..add(utf8.encode('\r\n--$boundary--\r\n'));

  final client = HttpClient()..connectionTimeout = const Duration(seconds: 25);
  try {
    final req = await client.postUrl(
      Uri.parse('https://api.vachana.ai/stt/v3'),
    );
    req.headers.set('X-API-Key-ID', apiKey);
    req.headers.set(
      HttpHeaders.contentTypeHeader,
      'multipart/form-data; boundary=$boundary',
    );
    final payload = body.toBytes();
    req.contentLength = payload.length;
    req.add(payload);

    final resp = await req.close();
    final respText = await utf8.decoder.bind(resp).join();
    stdout.writeln('HTTP status: ${resp.statusCode}');
    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      final decoded = jsonDecode(respText) as Map<String, dynamic>;
      stdout.writeln(
        'Success=${decoded['success']} request_id=${decoded['request_id']} '
        'model=${decoded['model']}',
      );
    } else {
      stderr.writeln('STT diagnostic failed with status ${resp.statusCode}.');
      exitCode = 1;
    }
  } finally {
    client.close(force: true);
  }
}

Uint8List _buildSilentWav16k() {
  const sampleRate = 16000;
  const dataLen = sampleRate * 2;
  final bytes = Uint8List(44 + dataLen);
  final bd = ByteData.sublistView(bytes);
  bytes.setRange(0, 4, utf8.encode('RIFF'));
  bd.setUint32(4, 36 + dataLen, Endian.little);
  bytes.setRange(8, 12, utf8.encode('WAVE'));
  bytes.setRange(12, 16, utf8.encode('fmt '));
  bd.setUint32(16, 16, Endian.little);
  bd.setUint16(20, 1, Endian.little);
  bd.setUint16(22, 1, Endian.little);
  bd.setUint32(24, sampleRate, Endian.little);
  bd.setUint32(28, sampleRate * 2, Endian.little);
  bd.setUint16(32, 2, Endian.little);
  bd.setUint16(34, 16, Endian.little);
  bytes.setRange(36, 40, utf8.encode('data'));
  bd.setUint32(40, dataLen, Endian.little);
  return bytes;
}
