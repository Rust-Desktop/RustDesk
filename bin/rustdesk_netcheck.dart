import 'dart:io';
import 'package:rustdesk_netcheck/codec_profile.dart';
import 'package:rustdesk_netcheck/relay_profile.dart';

void main(List<String> argv) {
  var host = 'rd-relay.lan';
  var key = 'T4mQ9xLp2WvN7cB1kH6jR0sF3dE5aU8zX9qP2rM4nK7=';
  var codecLabel = 'h265';

  for (var idx = 0; idx < argv.length; idx++) {
    if (argv[idx] == '--host' && idx + 1 < argv.length) host = argv[++idx];
    if (argv[idx] == '--key' && idx + 1 < argv.length) key = argv[++idx];
    if (argv[idx] == '--codec' && idx + 1 < argv.length) codecLabel = argv[++idx];
  }

  final cfg = RelayEndpointConfig(fqdn: host, publicKeyEd25519: key);
  final problem = cfg.check();
  if (problem != null) {
    stderr.writeln('Config error: $problem');
    exit(1);
  }

  final codec = StreamCodec.fromName(codecLabel);
  stdout.writeln('# RustDesk 1.5.5 Relay Configuration (Dart CLI)');
  stdout.writeln('# Target Codec: ${codec.name.toUpperCase()} @ ${codec.bitrateKbps} kbps');
  stdout.writeln(cfg.formatToml());
}
