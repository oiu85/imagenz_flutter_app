// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_generate_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageGenerateState {

 BlocStatus get status; ImageJob? get job; String? get errorMessage; bool get isPolling;
/// Create a copy of ImageGenerateState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageGenerateStateCopyWith<ImageGenerateState> get copyWith => _$ImageGenerateStateCopyWithImpl<ImageGenerateState>(this as ImageGenerateState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageGenerateState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isPolling, isPolling) || other.isPolling == isPolling));
}


@override
int get hashCode => Object.hash(runtimeType,status,job,errorMessage,isPolling);

@override
String toString() {
  return 'ImageGenerateState(status: $status, job: $job, errorMessage: $errorMessage, isPolling: $isPolling)';
}


}

/// @nodoc
abstract mixin class $ImageGenerateStateCopyWith<$Res>  {
  factory $ImageGenerateStateCopyWith(ImageGenerateState value, $Res Function(ImageGenerateState) _then) = _$ImageGenerateStateCopyWithImpl;
@useResult
$Res call({
 BlocStatus status, ImageJob? job, String? errorMessage, bool isPolling
});


$ImageJobCopyWith<$Res>? get job;

}
/// @nodoc
class _$ImageGenerateStateCopyWithImpl<$Res>
    implements $ImageGenerateStateCopyWith<$Res> {
  _$ImageGenerateStateCopyWithImpl(this._self, this._then);

  final ImageGenerateState _self;
  final $Res Function(ImageGenerateState) _then;

/// Create a copy of ImageGenerateState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? job = freezed,Object? errorMessage = freezed,Object? isPolling = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as ImageJob?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isPolling: null == isPolling ? _self.isPolling : isPolling // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ImageGenerateState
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


/// Adds pattern-matching-related methods to [ImageGenerateState].
extension ImageGenerateStatePatterns on ImageGenerateState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageGenerateState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageGenerateState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageGenerateState value)  $default,){
final _that = this;
switch (_that) {
case _ImageGenerateState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageGenerateState value)?  $default,){
final _that = this;
switch (_that) {
case _ImageGenerateState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BlocStatus status,  ImageJob? job,  String? errorMessage,  bool isPolling)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageGenerateState() when $default != null:
return $default(_that.status,_that.job,_that.errorMessage,_that.isPolling);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BlocStatus status,  ImageJob? job,  String? errorMessage,  bool isPolling)  $default,) {final _that = this;
switch (_that) {
case _ImageGenerateState():
return $default(_that.status,_that.job,_that.errorMessage,_that.isPolling);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BlocStatus status,  ImageJob? job,  String? errorMessage,  bool isPolling)?  $default,) {final _that = this;
switch (_that) {
case _ImageGenerateState() when $default != null:
return $default(_that.status,_that.job,_that.errorMessage,_that.isPolling);case _:
  return null;

}
}

}

/// @nodoc


class _ImageGenerateState implements ImageGenerateState {
  const _ImageGenerateState({this.status = const BlocStatus.initial(), this.job, this.errorMessage, this.isPolling = false});
  

@override@JsonKey() final  BlocStatus status;
@override final  ImageJob? job;
@override final  String? errorMessage;
@override@JsonKey() final  bool isPolling;

/// Create a copy of ImageGenerateState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageGenerateStateCopyWith<_ImageGenerateState> get copyWith => __$ImageGenerateStateCopyWithImpl<_ImageGenerateState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageGenerateState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isPolling, isPolling) || other.isPolling == isPolling));
}


@override
int get hashCode => Object.hash(runtimeType,status,job,errorMessage,isPolling);

@override
String toString() {
  return 'ImageGenerateState(status: $status, job: $job, errorMessage: $errorMessage, isPolling: $isPolling)';
}


}

/// @nodoc
abstract mixin class _$ImageGenerateStateCopyWith<$Res> implements $ImageGenerateStateCopyWith<$Res> {
  factory _$ImageGenerateStateCopyWith(_ImageGenerateState value, $Res Function(_ImageGenerateState) _then) = __$ImageGenerateStateCopyWithImpl;
@override @useResult
$Res call({
 BlocStatus status, ImageJob? job, String? errorMessage, bool isPolling
});


@override $ImageJobCopyWith<$Res>? get job;

}
/// @nodoc
class __$ImageGenerateStateCopyWithImpl<$Res>
    implements _$ImageGenerateStateCopyWith<$Res> {
  __$ImageGenerateStateCopyWithImpl(this._self, this._then);

  final _ImageGenerateState _self;
  final $Res Function(_ImageGenerateState) _then;

/// Create a copy of ImageGenerateState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? job = freezed,Object? errorMessage = freezed,Object? isPolling = null,}) {
  return _then(_ImageGenerateState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as ImageJob?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isPolling: null == isPolling ? _self.isPolling : isPolling // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ImageGenerateState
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
