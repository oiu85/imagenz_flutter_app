// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_job_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageJobModel {

 String get id; String get userId; String get prompt; String get size; String get quality; String get status; String? get storedImageUrl; String? get thumbUrl; int? get errorCode; String? get errorMessage; int get attempts; DateTime? get createdAt; DateTime? get updatedAt; DateTime? get completedAt;
/// Create a copy of ImageJobModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageJobModelCopyWith<ImageJobModel> get copyWith => _$ImageJobModelCopyWithImpl<ImageJobModel>(this as ImageJobModel, _$identity);

  /// Serializes this ImageJobModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageJobModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.size, size) || other.size == size)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.status, status) || other.status == status)&&(identical(other.storedImageUrl, storedImageUrl) || other.storedImageUrl == storedImageUrl)&&(identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,prompt,size,quality,status,storedImageUrl,thumbUrl,errorCode,errorMessage,attempts,createdAt,updatedAt,completedAt);

@override
String toString() {
  return 'ImageJobModel(id: $id, userId: $userId, prompt: $prompt, size: $size, quality: $quality, status: $status, storedImageUrl: $storedImageUrl, thumbUrl: $thumbUrl, errorCode: $errorCode, errorMessage: $errorMessage, attempts: $attempts, createdAt: $createdAt, updatedAt: $updatedAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $ImageJobModelCopyWith<$Res>  {
  factory $ImageJobModelCopyWith(ImageJobModel value, $Res Function(ImageJobModel) _then) = _$ImageJobModelCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String prompt, String size, String quality, String status, String? storedImageUrl, String? thumbUrl, int? errorCode, String? errorMessage, int attempts, DateTime? createdAt, DateTime? updatedAt, DateTime? completedAt
});




}
/// @nodoc
class _$ImageJobModelCopyWithImpl<$Res>
    implements $ImageJobModelCopyWith<$Res> {
  _$ImageJobModelCopyWithImpl(this._self, this._then);

  final ImageJobModel _self;
  final $Res Function(ImageJobModel) _then;

/// Create a copy of ImageJobModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? prompt = null,Object? size = null,Object? quality = null,Object? status = null,Object? storedImageUrl = freezed,Object? thumbUrl = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,Object? attempts = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,storedImageUrl: freezed == storedImageUrl ? _self.storedImageUrl : storedImageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbUrl: freezed == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageJobModel].
extension ImageJobModelPatterns on ImageJobModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageJobModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageJobModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageJobModel value)  $default,){
final _that = this;
switch (_that) {
case _ImageJobModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageJobModel value)?  $default,){
final _that = this;
switch (_that) {
case _ImageJobModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String prompt,  String size,  String quality,  String status,  String? storedImageUrl,  String? thumbUrl,  int? errorCode,  String? errorMessage,  int attempts,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageJobModel() when $default != null:
return $default(_that.id,_that.userId,_that.prompt,_that.size,_that.quality,_that.status,_that.storedImageUrl,_that.thumbUrl,_that.errorCode,_that.errorMessage,_that.attempts,_that.createdAt,_that.updatedAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String prompt,  String size,  String quality,  String status,  String? storedImageUrl,  String? thumbUrl,  int? errorCode,  String? errorMessage,  int attempts,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _ImageJobModel():
return $default(_that.id,_that.userId,_that.prompt,_that.size,_that.quality,_that.status,_that.storedImageUrl,_that.thumbUrl,_that.errorCode,_that.errorMessage,_that.attempts,_that.createdAt,_that.updatedAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String prompt,  String size,  String quality,  String status,  String? storedImageUrl,  String? thumbUrl,  int? errorCode,  String? errorMessage,  int attempts,  DateTime? createdAt,  DateTime? updatedAt,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _ImageJobModel() when $default != null:
return $default(_that.id,_that.userId,_that.prompt,_that.size,_that.quality,_that.status,_that.storedImageUrl,_that.thumbUrl,_that.errorCode,_that.errorMessage,_that.attempts,_that.createdAt,_that.updatedAt,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ImageJobModel extends ImageJobModel {
  const _ImageJobModel({required this.id, required this.userId, required this.prompt, required this.size, required this.quality, required this.status, this.storedImageUrl, this.thumbUrl, this.errorCode, this.errorMessage, this.attempts = 0, this.createdAt, this.updatedAt, this.completedAt}): super._();
  factory _ImageJobModel.fromJson(Map<String, dynamic> json) => _$ImageJobModelFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String prompt;
@override final  String size;
@override final  String quality;
@override final  String status;
@override final  String? storedImageUrl;
@override final  String? thumbUrl;
@override final  int? errorCode;
@override final  String? errorMessage;
@override@JsonKey() final  int attempts;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  DateTime? completedAt;

/// Create a copy of ImageJobModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageJobModelCopyWith<_ImageJobModel> get copyWith => __$ImageJobModelCopyWithImpl<_ImageJobModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageJobModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageJobModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.size, size) || other.size == size)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.status, status) || other.status == status)&&(identical(other.storedImageUrl, storedImageUrl) || other.storedImageUrl == storedImageUrl)&&(identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,prompt,size,quality,status,storedImageUrl,thumbUrl,errorCode,errorMessage,attempts,createdAt,updatedAt,completedAt);

@override
String toString() {
  return 'ImageJobModel(id: $id, userId: $userId, prompt: $prompt, size: $size, quality: $quality, status: $status, storedImageUrl: $storedImageUrl, thumbUrl: $thumbUrl, errorCode: $errorCode, errorMessage: $errorMessage, attempts: $attempts, createdAt: $createdAt, updatedAt: $updatedAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$ImageJobModelCopyWith<$Res> implements $ImageJobModelCopyWith<$Res> {
  factory _$ImageJobModelCopyWith(_ImageJobModel value, $Res Function(_ImageJobModel) _then) = __$ImageJobModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String prompt, String size, String quality, String status, String? storedImageUrl, String? thumbUrl, int? errorCode, String? errorMessage, int attempts, DateTime? createdAt, DateTime? updatedAt, DateTime? completedAt
});




}
/// @nodoc
class __$ImageJobModelCopyWithImpl<$Res>
    implements _$ImageJobModelCopyWith<$Res> {
  __$ImageJobModelCopyWithImpl(this._self, this._then);

  final _ImageJobModel _self;
  final $Res Function(_ImageJobModel) _then;

/// Create a copy of ImageJobModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? prompt = null,Object? size = null,Object? quality = null,Object? status = null,Object? storedImageUrl = freezed,Object? thumbUrl = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,Object? attempts = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? completedAt = freezed,}) {
  return _then(_ImageJobModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,storedImageUrl: freezed == storedImageUrl ? _self.storedImageUrl : storedImageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbUrl: freezed == thumbUrl ? _self.thumbUrl : thumbUrl // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
