// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_generate_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageGenerateEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageGenerateEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageGenerateEvent()';
}


}

/// @nodoc
class $ImageGenerateEventCopyWith<$Res>  {
$ImageGenerateEventCopyWith(ImageGenerateEvent _, $Res Function(ImageGenerateEvent) __);
}


/// Adds pattern-matching-related methods to [ImageGenerateEvent].
extension ImageGenerateEventPatterns on ImageGenerateEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Submitted value)?  submitted,TResult Function( _PollTick value)?  pollTick,TResult Function( _StopPolling value)?  stopPolling,TResult Function( _Clear value)?  clear,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that);case _PollTick() when pollTick != null:
return pollTick(_that);case _StopPolling() when stopPolling != null:
return stopPolling(_that);case _Clear() when clear != null:
return clear(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Submitted value)  submitted,required TResult Function( _PollTick value)  pollTick,required TResult Function( _StopPolling value)  stopPolling,required TResult Function( _Clear value)  clear,}){
final _that = this;
switch (_that) {
case _Submitted():
return submitted(_that);case _PollTick():
return pollTick(_that);case _StopPolling():
return stopPolling(_that);case _Clear():
return clear(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Submitted value)?  submitted,TResult? Function( _PollTick value)?  pollTick,TResult? Function( _StopPolling value)?  stopPolling,TResult? Function( _Clear value)?  clear,}){
final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that);case _PollTick() when pollTick != null:
return pollTick(_that);case _StopPolling() when stopPolling != null:
return stopPolling(_that);case _Clear() when clear != null:
return clear(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String prompt,  String size,  String quality)?  submitted,TResult Function()?  pollTick,TResult Function()?  stopPolling,TResult Function()?  clear,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that.prompt,_that.size,_that.quality);case _PollTick() when pollTick != null:
return pollTick();case _StopPolling() when stopPolling != null:
return stopPolling();case _Clear() when clear != null:
return clear();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String prompt,  String size,  String quality)  submitted,required TResult Function()  pollTick,required TResult Function()  stopPolling,required TResult Function()  clear,}) {final _that = this;
switch (_that) {
case _Submitted():
return submitted(_that.prompt,_that.size,_that.quality);case _PollTick():
return pollTick();case _StopPolling():
return stopPolling();case _Clear():
return clear();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String prompt,  String size,  String quality)?  submitted,TResult? Function()?  pollTick,TResult? Function()?  stopPolling,TResult? Function()?  clear,}) {final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that.prompt,_that.size,_that.quality);case _PollTick() when pollTick != null:
return pollTick();case _StopPolling() when stopPolling != null:
return stopPolling();case _Clear() when clear != null:
return clear();case _:
  return null;

}
}

}

/// @nodoc


class _Submitted implements ImageGenerateEvent {
  const _Submitted({required this.prompt, required this.size, required this.quality});
  

 final  String prompt;
 final  String size;
 final  String quality;

/// Create a copy of ImageGenerateEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmittedCopyWith<_Submitted> get copyWith => __$SubmittedCopyWithImpl<_Submitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitted&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.size, size) || other.size == size)&&(identical(other.quality, quality) || other.quality == quality));
}


@override
int get hashCode => Object.hash(runtimeType,prompt,size,quality);

@override
String toString() {
  return 'ImageGenerateEvent.submitted(prompt: $prompt, size: $size, quality: $quality)';
}


}

/// @nodoc
abstract mixin class _$SubmittedCopyWith<$Res> implements $ImageGenerateEventCopyWith<$Res> {
  factory _$SubmittedCopyWith(_Submitted value, $Res Function(_Submitted) _then) = __$SubmittedCopyWithImpl;
@useResult
$Res call({
 String prompt, String size, String quality
});




}
/// @nodoc
class __$SubmittedCopyWithImpl<$Res>
    implements _$SubmittedCopyWith<$Res> {
  __$SubmittedCopyWithImpl(this._self, this._then);

  final _Submitted _self;
  final $Res Function(_Submitted) _then;

/// Create a copy of ImageGenerateEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? prompt = null,Object? size = null,Object? quality = null,}) {
  return _then(_Submitted(
prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PollTick implements ImageGenerateEvent {
  const _PollTick();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PollTick);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageGenerateEvent.pollTick()';
}


}




/// @nodoc


class _StopPolling implements ImageGenerateEvent {
  const _StopPolling();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopPolling);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageGenerateEvent.stopPolling()';
}


}




/// @nodoc


class _Clear implements ImageGenerateEvent {
  const _Clear();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Clear);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageGenerateEvent.clear()';
}


}




// dart format on
