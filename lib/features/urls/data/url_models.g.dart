// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'url_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShortenRequestModel _$ShortenRequestModelFromJson(Map<String, dynamic> json) =>
    _ShortenRequestModel(originalUrl: json['originalUrl'] as String);

Map<String, dynamic> _$ShortenRequestModelToJson(
  _ShortenRequestModel instance,
) => <String, dynamic>{'originalUrl': instance.originalUrl};

_ShortenDataModel _$ShortenDataModelFromJson(Map<String, dynamic> json) =>
    _ShortenDataModel(
      urlSlug: json['urlSlug'] as String,
      originalUrl: json['originalUrl'] as String,
      shortUrl: json['shortUrl'] as String,
    );

Map<String, dynamic> _$ShortenDataModelToJson(_ShortenDataModel instance) =>
    <String, dynamic>{
      'urlSlug': instance.urlSlug,
      'originalUrl': instance.originalUrl,
      'shortUrl': instance.shortUrl,
    };

_ShortUrlModel _$ShortUrlModelFromJson(Map<String, dynamic> json) =>
    _ShortUrlModel(
      id: json['_id'] as String?,
      originalUrl: json['originalUrl'] as String,
      shortUrl: json['shortUrl'] as String,
    );

Map<String, dynamic> _$ShortUrlModelToJson(_ShortUrlModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'originalUrl': instance.originalUrl,
      'shortUrl': instance.shortUrl,
    };

_UrlsDataModel _$UrlsDataModelFromJson(Map<String, dynamic> json) =>
    _UrlsDataModel(
      urls: (json['urls'] as List<dynamic>)
          .map((e) => ShortUrlModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UrlsDataModelToJson(_UrlsDataModel instance) =>
    <String, dynamic>{'urls': instance.urls};
