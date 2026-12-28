class ShortUrlEntity {
  const ShortUrlEntity({
    this.id,
    required this.originalUrl,
    required this.shortCode,
  });

  final String? id;
  final String originalUrl;
  final String shortCode;
}
