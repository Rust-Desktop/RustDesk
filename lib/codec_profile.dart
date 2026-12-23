enum StreamCodec {
  av1(3000),
  h265(4000),
  vp9(4600),
  h264(6200);

  final int bitrateKbps;
  const StreamCodec(this.bitrateKbps);

  static StreamCodec fromName(String label) {
    switch (label.trim().toLowerCase()) {
      case 'av1':
        return StreamCodec.av1;
      case 'h265':
      case 'hevc':
        return StreamCodec.h265;
      case 'h264':
      case 'avc':
        return StreamCodec.h264;
      default:
        return StreamCodec.vp9;
    }
  }
}
