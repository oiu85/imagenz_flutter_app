// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageHistoryState {

 BlocStatus get status; List<ImageJob> get jobs; String? get errorMessage; int get currentPage; bool get hasReachedMax;
/// Create a copy of ImageHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageHistoryStateCopyWith<ImageHistoryState> get copyWith => _$ImageHistoryStateCopyWithImpl<ImageHistoryState>(this as ImageHistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageHistoryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.jobs, jobs)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(jobs),errorMessage,currentPage,hasReachedMax);

@override
String toString() {
  return 'ImageHistoryState(status: $status, jobs: $jobs, errorMessage: $errorMessage, currentPage: $currentPage, hasReachedMax: $hasReachedMax)';
}


}

/// @nodoc
abstract mixin class $ImageHistoryStateCopyWith<$Res>  {
  factory $ImageHistoryStateCopyWith(ImageHistoryState value, $Res Function(ImageHistoryState) _then) = _$ImageHistoryStateCopyWithImpl;
@useResult
$Res call({
 BlocStatus status, List<ImageJob> jobs, String? errorMessage, int currentPage, bool hasReachedMax
});




}
/// @nodoc
class _$ImageHistoryStateCopyWithImpl<$Res>
    implements $ImageHistoryStateCopyWith<$Res> {
  _$ImageHistoryStateCopyWithImpl(this._self, this._then);

  final ImageHistoryState _self;
  final $Res Function(ImageHistoryState) _then;

/// Create a copy of ImageHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? jobs = null,Object? errorMessage = freezed,Object? currentPage = null,Object? hasReachedMax = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,jobs: null == jobs ? _self.jobs : jobs // ignore: cast_nullable_to_non_nullable
as List<ImageJob>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageHistoryState].
extension ImageHistoryStatePatterns on ImageHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageHistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageHistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageHistoryState value)  $default,){
final _that = this;
switch (_that) {
case _ImageHistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageHistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _ImageHistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BlocStatus status,  List<ImageJob> jobs,  String? errorMessage,  int currentPage,  bool hasReachedMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageHistoryState() when $default != null:
return $default(_that.status,_that.jobs,_that.errorMessage,_that.currentPage,_that.hasReachedMax);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BlocStatus status,  List<ImageJob> jobs,  String? errorMessage,  int currentPage,  bool hasReachedMax)  $default,) {final _that = this;
switch (_that) {
case _ImageHistoryState():
return $default(_that.status,_that.jobs,_that.errorMessage,_that.currentPage,_that.hasReachedMax);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BlocStatus status,  List<ImageJob> jobs,  String? errorMessage,  int currentPage,  bool hasReachedMax)?  $default,) {final _that = this;
switch (_that) {
case _ImageHistoryState() when $default != null:
return $default(_that.status,_that.jobs,_that.errorMessage,_that.currentPage,_that.hasReachedMax);case _:
  return null;

}
}

}

/// @nodoc


class _ImageHistoryState implements ImageHistoryState {
  const _ImageHistoryState({this.status = const BlocStatus.initial(), final  List<ImageJob> jobs = const <ImageJob>[], this.errorMessage, this.currentPage = 1, this.hasReachedMax = false}): _jobs = jobs;
  

@override@JsonKey() final  BlocStatus status;
 final  List<ImageJob> _jobs;
@override@JsonKey() List<ImageJob> get jobs {
  if (_jobs is EqualUnmodifiableListView) return _jobs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_jobs);
}

@override final  String? errorMessage;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  bool hasReachedMax;

/// Create a copy of ImageHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageHistoryStateCopyWith<_ImageHistoryState> get copyWith => __$ImageHistoryStateCopyWithImpl<_ImageHistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageHistoryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._jobs, _jobs)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_jobs),errorMessage,currentPage,hasReachedMax);

@override
String toString() {
  return 'ImageHistoryState(status: $status, jobs: $jobs, errorMessage: $errorMessage, currentPage: $currentPage, hasReachedMax: $hasReachedMax)';
}


}

/// @nodoc
abstract mixin class _$ImageHistoryStateCopyWith<$Res> implements $ImageHistoryStateCopyWith<$Res> {
  factory _$ImageHistoryStateCopyWith(_ImageHistoryState value, $Res Function(_ImageHistoryState) _then) = __$ImageHistoryStateCopyWithImpl;
@override @useResult
$Res call({
 BlocStatus status, List<ImageJob> jobs, String? errorMessage, int currentPage, bool hasReachedMax
});




}
/// @nodoc
class __$ImageHistoryStateCopyWithImpl<$Res>
    implements _$ImageHistoryStateCopyWith<$Res> {
  __$ImageHistoryStateCopyWithImpl(this._self, this._then);

  final _ImageHistoryState _self;
  final $Res Function(_ImageHistoryState) _then;

/// Create a copy of ImageHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? jobs = null,Object? errorMessage = freezed,Object? currentPage = null,Object? hasReachedMax = null,}) {
  return _then(_ImageHistoryState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BlocStatus,jobs: null == jobs ? _self._jobs : jobs // ignore: cast_nullable_to_non_nullable
as List<ImageJob>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
