// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_job_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageJobDetailState {

 BlocStatus get status; ImageJob? get job; String? get errorMessage;
/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageJobDetailStateCopyWith<ImageJobDetailState> get copyWith => _$ImageJobDetailStateCopyWithImpl<ImageJobDetailState>(this as ImageJobDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageJobDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,job,errorMessage);

@override
String toString() {
  return 'ImageJobDetailState(status: $status, job: $job, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ImageJobDetailStateCopyWith<$Res>  {
  factory $ImageJobDetailStateCopyWith(ImageJobDetailState value, $Res Function(ImageJobDetailState) _then) = _$ImageJobDetailStateCopyWithImpl;
@useResult
$Res call({
 BlocStatus status, ImageJob? job, String? errorMessage
});


$ImageJobCopyWith<$Res>? get job;

}
/// @nodoc
class _$ImageJobDetailStateCopyWithImpl<$Res>
    implements $ImageJobDetailStateCopyWith<$Res> {
  _$ImageJobDetailStateCopyWithImpl(this._self, this._then);

  final ImageJobDetailState _self;
  final $Res Function(ImageJobDetailState) _then;

/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? job = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as ImageJob?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageJobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $ImageJobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImageJobDetailState].
extension ImageJobDetailStatePatterns on ImageJobDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageJobDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageJobDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageJobDetailState value)  $default,){
final _that = this;
switch (_that) {
case _ImageJobDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageJobDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _ImageJobDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BlocStatus status,  ImageJob? job,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageJobDetailState() when $default != null:
return $default(_that.status,_that.job,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BlocStatus status,  ImageJob? job,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ImageJobDetailState():
return $default(_that.status,_that.job,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BlocStatus status,  ImageJob? job,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ImageJobDetailState() when $default != null:
return $default(_that.status,_that.job,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ImageJobDetailState implements ImageJobDetailState {
  const _ImageJobDetailState({this.status = const BlocStatus.initial(), this.job, this.errorMessage});
  

@override@JsonKey() final  BlocStatus status;
@override final  ImageJob? job;
@override final  String? errorMessage;

/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageJobDetailStateCopyWith<_ImageJobDetailState> get copyWith => __$ImageJobDetailStateCopyWithImpl<_ImageJobDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageJobDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,job,errorMessage);

@override
String toString() {
  return 'ImageJobDetailState(status: $status, job: $job, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ImageJobDetailStateCopyWith<$Res> implements $ImageJobDetailStateCopyWith<$Res> {
  factory _$ImageJobDetailStateCopyWith(_ImageJobDetailState value, $Res Function(_ImageJobDetailState) _then) = __$ImageJobDetailStateCopyWithImpl;
@override @useResult
$Res call({
 BlocStatus status, ImageJob? job, String? errorMessage
});


@override $ImageJobCopyWith<$Res>? get job;

}
/// @nodoc
class __$ImageJobDetailStateCopyWithImpl<$Res>
    implements _$ImageJobDetailStateCopyWith<$Res> {
  __$ImageJobDetailStateCopyWithImpl(this._self, this._then);

  final _ImageJobDetailState _self;
  final $Res Function(_ImageJobDetailState) _then;

/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? job = freezed,Object? errorMessage = freezed,}) {
  return _then(_ImageJobDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as ImageJob?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ImageJobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageJobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $ImageJobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}

// dart format on
