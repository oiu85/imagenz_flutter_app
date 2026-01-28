// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_image_jobs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedImageJobs {

 List<ImageJob> get items; int get total; int get perPage; int get currentPage; int get lastPage;
/// Create a copy of PaginatedImageJobs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedImageJobsCopyWith<PaginatedImageJobs> get copyWith => _$PaginatedImageJobsCopyWithImpl<PaginatedImageJobs>(this as PaginatedImageJobs, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedImageJobs&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.total, total) || other.total == total)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),total,perPage,currentPage,lastPage);

@override
String toString() {
  return 'PaginatedImageJobs(items: $items, total: $total, perPage: $perPage, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class $PaginatedImageJobsCopyWith<$Res>  {
  factory $PaginatedImageJobsCopyWith(PaginatedImageJobs value, $Res Function(PaginatedImageJobs) _then) = _$PaginatedImageJobsCopyWithImpl;
@useResult
$Res call({
 List<ImageJob> items, int total, int perPage, int currentPage, int lastPage
});




}
/// @nodoc
class _$PaginatedImageJobsCopyWithImpl<$Res>
    implements $PaginatedImageJobsCopyWith<$Res> {
  _$PaginatedImageJobsCopyWithImpl(this._self, this._then);

  final PaginatedImageJobs _self;
  final $Res Function(PaginatedImageJobs) _then;

/// Create a copy of PaginatedImageJobs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? perPage = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ImageJob>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedImageJobs].
extension PaginatedImageJobsPatterns on PaginatedImageJobs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedImageJobs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedImageJobs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedImageJobs value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedImageJobs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedImageJobs value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedImageJobs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ImageJob> items,  int total,  int perPage,  int currentPage,  int lastPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedImageJobs() when $default != null:
return $default(_that.items,_that.total,_that.perPage,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ImageJob> items,  int total,  int perPage,  int currentPage,  int lastPage)  $default,) {final _that = this;
switch (_that) {
case _PaginatedImageJobs():
return $default(_that.items,_that.total,_that.perPage,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ImageJob> items,  int total,  int perPage,  int currentPage,  int lastPage)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedImageJobs() when $default != null:
return $default(_that.items,_that.total,_that.perPage,_that.currentPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedImageJobs implements PaginatedImageJobs {
  const _PaginatedImageJobs({required final  List<ImageJob> items, required this.total, required this.perPage, required this.currentPage, required this.lastPage}): _items = items;
  

 final  List<ImageJob> _items;
@override List<ImageJob> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override final  int perPage;
@override final  int currentPage;
@override final  int lastPage;

/// Create a copy of PaginatedImageJobs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedImageJobsCopyWith<_PaginatedImageJobs> get copyWith => __$PaginatedImageJobsCopyWithImpl<_PaginatedImageJobs>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedImageJobs&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,perPage,currentPage,lastPage);

@override
String toString() {
  return 'PaginatedImageJobs(items: $items, total: $total, perPage: $perPage, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$PaginatedImageJobsCopyWith<$Res> implements $PaginatedImageJobsCopyWith<$Res> {
  factory _$PaginatedImageJobsCopyWith(_PaginatedImageJobs value, $Res Function(_PaginatedImageJobs) _then) = __$PaginatedImageJobsCopyWithImpl;
@override @useResult
$Res call({
 List<ImageJob> items, int total, int perPage, int currentPage, int lastPage
});




}
/// @nodoc
class __$PaginatedImageJobsCopyWithImpl<$Res>
    implements _$PaginatedImageJobsCopyWith<$Res> {
  __$PaginatedImageJobsCopyWithImpl(this._self, this._then);

  final _PaginatedImageJobs _self;
  final $Res Function(_PaginatedImageJobs) _then;

/// Create a copy of PaginatedImageJobs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? perPage = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_PaginatedImageJobs(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ImageJob>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
