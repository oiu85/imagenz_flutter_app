// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_image_jobs_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaginatedImageJobsModel {

 List<ImageJobModel> get data; PaginationMetaModel get meta;
/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedImageJobsModelCopyWith<PaginatedImageJobsModel> get copyWith => _$PaginatedImageJobsModelCopyWithImpl<PaginatedImageJobsModel>(this as PaginatedImageJobsModel, _$identity);

  /// Serializes this PaginatedImageJobsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedImageJobsModel&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),meta);

@override
String toString() {
  return 'PaginatedImageJobsModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $PaginatedImageJobsModelCopyWith<$Res>  {
  factory $PaginatedImageJobsModelCopyWith(PaginatedImageJobsModel value, $Res Function(PaginatedImageJobsModel) _then) = _$PaginatedImageJobsModelCopyWithImpl;
@useResult
$Res call({
 List<ImageJobModel> data, PaginationMetaModel meta
});


$PaginationMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class _$PaginatedImageJobsModelCopyWithImpl<$Res>
    implements $PaginatedImageJobsModelCopyWith<$Res> {
  _$PaginatedImageJobsModelCopyWithImpl(this._self, this._then);

  final PaginatedImageJobsModel _self;
  final $Res Function(PaginatedImageJobsModel) _then;

/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ImageJobModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PaginationMetaModel,
  ));
}
/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationMetaModelCopyWith<$Res> get meta {
  
  return $PaginationMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaginatedImageJobsModel].
extension PaginatedImageJobsModelPatterns on PaginatedImageJobsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedImageJobsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedImageJobsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedImageJobsModel value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedImageJobsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedImageJobsModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedImageJobsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ImageJobModel> data,  PaginationMetaModel meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedImageJobsModel() when $default != null:
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ImageJobModel> data,  PaginationMetaModel meta)  $default,) {final _that = this;
switch (_that) {
case _PaginatedImageJobsModel():
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ImageJobModel> data,  PaginationMetaModel meta)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedImageJobsModel() when $default != null:
return $default(_that.data,_that.meta);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaginatedImageJobsModel extends PaginatedImageJobsModel {
  const _PaginatedImageJobsModel({required final  List<ImageJobModel> data, required this.meta}): _data = data,super._();
  factory _PaginatedImageJobsModel.fromJson(Map<String, dynamic> json) => _$PaginatedImageJobsModelFromJson(json);

 final  List<ImageJobModel> _data;
@override List<ImageJobModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  PaginationMetaModel meta;

/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedImageJobsModelCopyWith<_PaginatedImageJobsModel> get copyWith => __$PaginatedImageJobsModelCopyWithImpl<_PaginatedImageJobsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedImageJobsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedImageJobsModel&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),meta);

@override
String toString() {
  return 'PaginatedImageJobsModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$PaginatedImageJobsModelCopyWith<$Res> implements $PaginatedImageJobsModelCopyWith<$Res> {
  factory _$PaginatedImageJobsModelCopyWith(_PaginatedImageJobsModel value, $Res Function(_PaginatedImageJobsModel) _then) = __$PaginatedImageJobsModelCopyWithImpl;
@override @useResult
$Res call({
 List<ImageJobModel> data, PaginationMetaModel meta
});


@override $PaginationMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class __$PaginatedImageJobsModelCopyWithImpl<$Res>
    implements _$PaginatedImageJobsModelCopyWith<$Res> {
  __$PaginatedImageJobsModelCopyWithImpl(this._self, this._then);

  final _PaginatedImageJobsModel _self;
  final $Res Function(_PaginatedImageJobsModel) _then;

/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_PaginatedImageJobsModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ImageJobModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PaginationMetaModel,
  ));
}

/// Create a copy of PaginatedImageJobsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationMetaModelCopyWith<$Res> get meta {
  
  return $PaginationMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}

// dart format on
