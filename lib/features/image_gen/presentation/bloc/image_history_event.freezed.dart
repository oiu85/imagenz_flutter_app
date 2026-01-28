// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageHistoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageHistoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageHistoryEvent()';
}


}

/// @nodoc
class $ImageHistoryEventCopyWith<$Res>  {
$ImageHistoryEventCopyWith(ImageHistoryEvent _, $Res Function(ImageHistoryEvent) __);
}


/// Adds pattern-matching-related methods to [ImageHistoryEvent].
extension ImageHistoryEventPatterns on ImageHistoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadRequested value)?  loadRequested,TResult Function( _LoadMoreRequested value)?  loadMoreRequested,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _DeleteRequested value)?  deleteRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadRequested value)  loadRequested,required TResult Function( _LoadMoreRequested value)  loadMoreRequested,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _DeleteRequested value)  deleteRequested,}){
final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested(_that);case _LoadMoreRequested():
return loadMoreRequested(_that);case _RefreshRequested():
return refreshRequested(_that);case _DeleteRequested():
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadRequested value)?  loadRequested,TResult? Function( _LoadMoreRequested value)?  loadMoreRequested,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _DeleteRequested value)?  deleteRequested,}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  loadMoreRequested,TResult Function()?  refreshRequested,TResult Function( String id)?  deleteRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  loadMoreRequested,required TResult Function()  refreshRequested,required TResult Function( String id)  deleteRequested,}) {final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested();case _LoadMoreRequested():
return loadMoreRequested();case _RefreshRequested():
return refreshRequested();case _DeleteRequested():
return deleteRequested(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  loadMoreRequested,TResult? Function()?  refreshRequested,TResult? Function( String id)?  deleteRequested,}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _LoadRequested implements ImageHistoryEvent {
  const _LoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageHistoryEvent.loadRequested()';
}


}




/// @nodoc


class _LoadMoreRequested implements ImageHistoryEvent {
  const _LoadMoreRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageHistoryEvent.loadMoreRequested()';
}


}




/// @nodoc


class _RefreshRequested implements ImageHistoryEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageHistoryEvent.refreshRequested()';
}


}




/// @nodoc


class _DeleteRequested implements ImageHistoryEvent {
  const _DeleteRequested(this.id);
  

 final  String id;

/// Create a copy of ImageHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteRequestedCopyWith<_DeleteRequested> get copyWith => __$DeleteRequestedCopyWithImpl<_DeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ImageHistoryEvent.deleteRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteRequestedCopyWith<$Res> implements $ImageHistoryEventCopyWith<$Res> {
  factory _$DeleteRequestedCopyWith(_DeleteRequested value, $Res Function(_DeleteRequested) _then) = __$DeleteRequestedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteRequestedCopyWithImpl<$Res>
    implements _$DeleteRequestedCopyWith<$Res> {
  __$DeleteRequestedCopyWithImpl(this._self, this._then);

  final _DeleteRequested _self;
  final $Res Function(_DeleteRequested) _then;

/// Create a copy of ImageHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
