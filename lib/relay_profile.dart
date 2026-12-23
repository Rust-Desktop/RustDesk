class RelayEndpointConfig {
  final String fqdn;
  final int rendezvousPort;
  final int relayPort;
  final String publicKeyEd25519;
  final bool allowDirectLan;

  const RelayEndpointConfig({
    required this.fqdn,
    required this.publicKeyEd25519,
    this.rendezvousPort = 21116,
    this.relayPort = 21117,
    this.allowDirectLan = true,
  });

  String? check() {
    if (fqdn.trim().isEmpty) return 'relay FQDN cannot be blank';
    if (publicKeyEd25519.trim().length < 32) return 'Ed25519 public key length must be >= 32';
    return null;
  }

  String formatToml() => [
        "rendezvous_server = '${fqdn.trim()}:$rendezvousPort'",
        "relay_server = '${fqdn.trim()}:$relayPort'",
        "key = '${publicKeyEd25519.trim()}'",
        'direct_ip_access = $allowDirectLan',
      ].join('\n');
}
