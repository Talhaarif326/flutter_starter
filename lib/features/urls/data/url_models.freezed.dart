// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'url_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShortenRequestModel {

 String get originalUrl;
/// Create a copy of ShortenRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortenRequestModelCopyWith<ShortenRequestModel> get copyWith => _$ShortenRequestModelCopyWithImpl<ShortenRequestModel>(this as ShortenRequestModel, _$identity);

  /// Serializes this ShortenRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortenRequestModel&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,originalUrl);

@override
String toString() {
  return 'ShortenRequestModel(originalUrl: $originalUrl)';
}


}

/// @nodoc
abstract mixin class $ShortenRequestModelCopyWith<$Res>  {
  factory $ShortenRequestModelCopyWith(ShortenRequestModel value, $Res Function(ShortenRequestModel) _then) = _$ShortenRequestModelCopyWithImpl;
@useResult
$Res call({
 String originalUrl
});




}
/// @nodoc
class _$ShortenRequestModelCopyWithImpl<$Res>
    implements $ShortenRequestModelCopyWith<$Res> {
  _$ShortenRequestModelCopyWithImpl(this._self, this._then);

  final ShortenRequestModel _self;
  final $Res Function(ShortenRequestModel) _then;

/// Create a copy of ShortenRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? originalUrl = null,}) {
  return _then(_self.copyWith(
originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortenRequestModel].
extension ShortenRequestModelPatterns on ShortenRequestModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortenRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortenRequestModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortenRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ShortenRequestModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortenRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShortenRequestModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String originalUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortenRequestModel() when $default != null:
return $default(_that.originalUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String originalUrl)  $default,) {final _that = this;
switch (_that) {
case _ShortenRequestModel():
return $default(_that.originalUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String originalUrl)?  $default,) {final _that = this;
switch (_that) {
case _ShortenRequestModel() when $default != null:
return $default(_that.originalUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShortenRequestModel implements ShortenRequestModel {
  const _ShortenRequestModel({required this.originalUrl});
  factory _ShortenRequestModel.fromJson(Map<String, dynamic> json) => _$ShortenRequestModelFromJson(json);

@override final  String originalUrl;

/// Create a copy of ShortenRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortenRequestModelCopyWith<_ShortenRequestModel> get copyWith => __$ShortenRequestModelCopyWithImpl<_ShortenRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortenRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortenRequestModel&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,originalUrl);

@override
String toString() {
  return 'ShortenRequestModel(originalUrl: $originalUrl)';
}


}

/// @nodoc
abstract mixin class _$ShortenRequestModelCopyWith<$Res> implements $ShortenRequestModelCopyWith<$Res> {
  factory _$ShortenRequestModelCopyWith(_ShortenRequestModel value, $Res Function(_ShortenRequestModel) _then) = __$ShortenRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String originalUrl
});




}
/// @nodoc
class __$ShortenRequestModelCopyWithImpl<$Res>
    implements _$ShortenRequestModelCopyWith<$Res> {
  __$ShortenRequestModelCopyWithImpl(this._self, this._then);

  final _ShortenRequestModel _self;
  final $Res Function(_ShortenRequestModel) _then;

/// Create a copy of ShortenRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? originalUrl = null,}) {
  return _then(_ShortenRequestModel(
originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShortenDataModel {

 String get urlSlug; String get originalUrl; String get shortUrl;
/// Create a copy of ShortenDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortenDataModelCopyWith<ShortenDataModel> get copyWith => _$ShortenDataModelCopyWithImpl<ShortenDataModel>(this as ShortenDataModel, _$identity);

  /// Serializes this ShortenDataModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortenDataModel&&(identical(other.urlSlug, urlSlug) || other.urlSlug == urlSlug)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,urlSlug,originalUrl,shortUrl);

@override
String toString() {
  return 'ShortenDataModel(urlSlug: $urlSlug, originalUrl: $originalUrl, shortUrl: $shortUrl)';
}


}

/// @nodoc
abstract mixin class $ShortenDataModelCopyWith<$Res>  {
  factory $ShortenDataModelCopyWith(ShortenDataModel value, $Res Function(ShortenDataModel) _then) = _$ShortenDataModelCopyWithImpl;
@useResult
$Res call({
 String urlSlug, String originalUrl, String shortUrl
});




}
/// @nodoc
class _$ShortenDataModelCopyWithImpl<$Res>
    implements $ShortenDataModelCopyWith<$Res> {
  _$ShortenDataModelCopyWithImpl(this._self, this._then);

  final ShortenDataModel _self;
  final $Res Function(ShortenDataModel) _then;

/// Create a copy of ShortenDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? urlSlug = null,Object? originalUrl = null,Object? shortUrl = null,}) {
  return _then(_self.copyWith(
urlSlug: null == urlSlug ? _self.urlSlug : urlSlug // ignore: cast_nullable_to_non_nullable
as String,originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortenDataModel].
extension ShortenDataModelPatterns on ShortenDataModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortenDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortenDataModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortenDataModel value)  $default,){
final _that = this;
switch (_that) {
case _ShortenDataModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortenDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShortenDataModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String urlSlug,  String originalUrl,  String shortUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortenDataModel() when $default != null:
return $default(_that.urlSlug,_that.originalUrl,_that.shortUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String urlSlug,  String originalUrl,  String shortUrl)  $default,) {final _that = this;
switch (_that) {
case _ShortenDataModel():
return $default(_that.urlSlug,_that.originalUrl,_that.shortUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String urlSlug,  String originalUrl,  String shortUrl)?  $default,) {final _that = this;
switch (_that) {
case _ShortenDataModel() when $default != null:
return $default(_that.urlSlug,_that.originalUrl,_that.shortUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShortenDataModel implements ShortenDataModel {
  const _ShortenDataModel({required this.urlSlug, required this.originalUrl, required this.shortUrl});
  factory _ShortenDataModel.fromJson(Map<String, dynamic> json) => _$ShortenDataModelFromJson(json);

@override final  String urlSlug;
@override final  String originalUrl;
@override final  String shortUrl;

/// Create a copy of ShortenDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortenDataModelCopyWith<_ShortenDataModel> get copyWith => __$ShortenDataModelCopyWithImpl<_ShortenDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortenDataModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortenDataModel&&(identical(other.urlSlug, urlSlug) || other.urlSlug == urlSlug)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,urlSlug,originalUrl,shortUrl);

@override
String toString() {
  return 'ShortenDataModel(urlSlug: $urlSlug, originalUrl: $originalUrl, shortUrl: $shortUrl)';
}


}

/// @nodoc
abstract mixin class _$ShortenDataModelCopyWith<$Res> implements $ShortenDataModelCopyWith<$Res> {
  factory _$ShortenDataModelCopyWith(_ShortenDataModel value, $Res Function(_ShortenDataModel) _then) = __$ShortenDataModelCopyWithImpl;
@override @useResult
$Res call({
 String urlSlug, String originalUrl, String shortUrl
});




}
/// @nodoc
class __$ShortenDataModelCopyWithImpl<$Res>
    implements _$ShortenDataModelCopyWith<$Res> {
  __$ShortenDataModelCopyWithImpl(this._self, this._then);

  final _ShortenDataModel _self;
  final $Res Function(_ShortenDataModel) _then;

/// Create a copy of ShortenDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? urlSlug = null,Object? originalUrl = null,Object? shortUrl = null,}) {
  return _then(_ShortenDataModel(
urlSlug: null == urlSlug ? _self.urlSlug : urlSlug // ignore: cast_nullable_to_non_nullable
as String,originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShortUrlModel {

@JsonKey(name: '_id') String? get id; String get originalUrl; String get shortUrl;
/// Create a copy of ShortUrlModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortUrlModelCopyWith<ShortUrlModel> get copyWith => _$ShortUrlModelCopyWithImpl<ShortUrlModel>(this as ShortUrlModel, _$identity);

  /// Serializes this ShortUrlModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortUrlModel&&(identical(other.id, id) || other.id == id)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,originalUrl,shortUrl);

@override
String toString() {
  return 'ShortUrlModel(id: $id, originalUrl: $originalUrl, shortUrl: $shortUrl)';
}


}

/// @nodoc
abstract mixin class $ShortUrlModelCopyWith<$Res>  {
  factory $ShortUrlModelCopyWith(ShortUrlModel value, $Res Function(ShortUrlModel) _then) = _$ShortUrlModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String? id, String originalUrl, String shortUrl
});




}
/// @nodoc
class _$ShortUrlModelCopyWithImpl<$Res>
    implements $ShortUrlModelCopyWith<$Res> {
  _$ShortUrlModelCopyWithImpl(this._self, this._then);

  final ShortUrlModel _self;
  final $Res Function(ShortUrlModel) _then;

/// Create a copy of ShortUrlModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? originalUrl = null,Object? shortUrl = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortUrlModel].
extension ShortUrlModelPatterns on ShortUrlModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortUrlModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortUrlModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortUrlModel value)  $default,){
final _that = this;
switch (_that) {
case _ShortUrlModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortUrlModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShortUrlModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String? id,  String originalUrl,  String shortUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortUrlModel() when $default != null:
return $default(_that.id,_that.originalUrl,_that.shortUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String? id,  String originalUrl,  String shortUrl)  $default,) {final _that = this;
switch (_that) {
case _ShortUrlModel():
return $default(_that.id,_that.originalUrl,_that.shortUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String? id,  String originalUrl,  String shortUrl)?  $default,) {final _that = this;
switch (_that) {
case _ShortUrlModel() when $default != null:
return $default(_that.id,_that.originalUrl,_that.shortUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShortUrlModel implements ShortUrlModel {
  const _ShortUrlModel({@JsonKey(name: '_id') this.id, required this.originalUrl, required this.shortUrl});
  factory _ShortUrlModel.fromJson(Map<String, dynamic> json) => _$ShortUrlModelFromJson(json);

@override@JsonKey(name: '_id') final  String? id;
@override final  String originalUrl;
@override final  String shortUrl;

/// Create a copy of ShortUrlModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortUrlModelCopyWith<_ShortUrlModel> get copyWith => __$ShortUrlModelCopyWithImpl<_ShortUrlModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortUrlModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortUrlModel&&(identical(other.id, id) || other.id == id)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,originalUrl,shortUrl);

@override
String toString() {
  return 'ShortUrlModel(id: $id, originalUrl: $originalUrl, shortUrl: $shortUrl)';
}


}

/// @nodoc
abstract mixin class _$ShortUrlModelCopyWith<$Res> implements $ShortUrlModelCopyWith<$Res> {
  factory _$ShortUrlModelCopyWith(_ShortUrlModel value, $Res Function(_ShortUrlModel) _then) = __$ShortUrlModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String? id, String originalUrl, String shortUrl
});




}
/// @nodoc
class __$ShortUrlModelCopyWithImpl<$Res>
    implements _$ShortUrlModelCopyWith<$Res> {
  __$ShortUrlModelCopyWithImpl(this._self, this._then);

  final _ShortUrlModel _self;
  final $Res Function(_ShortUrlModel) _then;

/// Create a copy of ShortUrlModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? originalUrl = null,Object? shortUrl = null,}) {
  return _then(_ShortUrlModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,originalUrl: null == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UrlsDataModel {

 List<ShortUrlModel> get urls;
/// Create a copy of UrlsDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UrlsDataModelCopyWith<UrlsDataModel> get copyWith => _$UrlsDataModelCopyWithImpl<UrlsDataModel>(this as UrlsDataModel, _$identity);

  /// Serializes this UrlsDataModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UrlsDataModel&&const DeepCollectionEquality().equals(other.urls, urls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(urls));

@override
String toString() {
  return 'UrlsDataModel(urls: $urls)';
}


}

/// @nodoc
abstract mixin class $UrlsDataModelCopyWith<$Res>  {
  factory $UrlsDataModelCopyWith(UrlsDataModel value, $Res Function(UrlsDataModel) _then) = _$UrlsDataModelCopyWithImpl;
@useResult
$Res call({
 List<ShortUrlModel> urls
});




}
/// @nodoc
class _$UrlsDataModelCopyWithImpl<$Res>
    implements $UrlsDataModelCopyWith<$Res> {
  _$UrlsDataModelCopyWithImpl(this._self, this._then);

  final UrlsDataModel _self;
  final $Res Function(UrlsDataModel) _then;

/// Create a copy of UrlsDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? urls = null,}) {
  return _then(_self.copyWith(
urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as List<ShortUrlModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [UrlsDataModel].
extension UrlsDataModelPatterns on UrlsDataModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UrlsDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UrlsDataModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UrlsDataModel value)  $default,){
final _that = this;
switch (_that) {
case _UrlsDataModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UrlsDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _UrlsDataModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShortUrlModel> urls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UrlsDataModel() when $default != null:
return $default(_that.urls);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShortUrlModel> urls)  $default,) {final _that = this;
switch (_that) {
case _UrlsDataModel():
return $default(_that.urls);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShortUrlModel> urls)?  $default,) {final _that = this;
switch (_that) {
case _UrlsDataModel() when $default != null:
return $default(_that.urls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UrlsDataModel implements UrlsDataModel {
  const _UrlsDataModel({required final  List<ShortUrlModel> urls}): _urls = urls;
  factory _UrlsDataModel.fromJson(Map<String, dynamic> json) => _$UrlsDataModelFromJson(json);

 final  List<ShortUrlModel> _urls;
@override List<ShortUrlModel> get urls {
  if (_urls is EqualUnmodifiableListView) return _urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_urls);
}


/// Create a copy of UrlsDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UrlsDataModelCopyWith<_UrlsDataModel> get copyWith => __$UrlsDataModelCopyWithImpl<_UrlsDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UrlsDataModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UrlsDataModel&&const DeepCollectionEquality().equals(other._urls, _urls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_urls));

@override
String toString() {
  return 'UrlsDataModel(urls: $urls)';
}


}

/// @nodoc
abstract mixin class _$UrlsDataModelCopyWith<$Res> implements $UrlsDataModelCopyWith<$Res> {
  factory _$UrlsDataModelCopyWith(_UrlsDataModel value, $Res Function(_UrlsDataModel) _then) = __$UrlsDataModelCopyWithImpl;
@override @useResult
$Res call({
 List<ShortUrlModel> urls
});




}
/// @nodoc
class __$UrlsDataModelCopyWithImpl<$Res>
    implements _$UrlsDataModelCopyWith<$Res> {
  __$UrlsDataModelCopyWithImpl(this._self, this._then);

  final _UrlsDataModel _self;
  final $Res Function(_UrlsDataModel) _then;

/// Create a copy of UrlsDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? urls = null,}) {
  return _then(_UrlsDataModel(
urls: null == urls ? _self._urls : urls // ignore: cast_nullable_to_non_nullable
as List<ShortUrlModel>,
  ));
}


}

// dart format on
