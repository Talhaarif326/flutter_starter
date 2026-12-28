import 'package:freezed_annotation/freezed_annotation.dart';

part 'url_models.freezed.dart';
part 'url_models.g.dart';

@freezed
abstract class ShortenRequestModel with _$ShortenRequestModel {
  const factory ShortenRequestModel({required String originalUrl}) =
      _ShortenRequestModel;

  factory ShortenRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ShortenRequestModelFromJson(json);
}

@freezed
abstract class ShortenDataModel with _$ShortenDataModel {
  const factory ShortenDataModel({
    required String urlSlug,
    required String originalUrl,
    required String shortUrl,
  }) = _ShortenDataModel;

  factory ShortenDataModel.fromJson(Map<String, dynamic> json) =>
      _$ShortenDataModelFromJson(json);
}

@freezed
abstract class ShortUrlModel with _$ShortUrlModel {
  const factory ShortUrlModel({
    @JsonKey(name: '_id') String? id,
    required String originalUrl,
    required String shortUrl,
  }) = _ShortUrlModel;

  factory ShortUrlModel.fromJson(Map<String, dynamic> json) =>
      _$ShortUrlModelFromJson(json);
}

@freezed
abstract class UrlsDataModel with _$UrlsDataModel {
  const factory UrlsDataModel({required List<ShortUrlModel> urls}) =
      _UrlsDataModel;

  factory UrlsDataModel.fromJson(Map<String, dynamic> json) =>
      _$UrlsDataModelFromJson(json);
}
