// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$TaskEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTask value) loadTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTask value)? loadTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTask value)? loadTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskEventCopyWith<$Res> {
  factory $TaskEventCopyWith(TaskEvent value, $Res Function(TaskEvent) then) =
      _$TaskEventCopyWithImpl<$Res, TaskEvent>;
}

/// @nodoc
class _$TaskEventCopyWithImpl<$Res, $Val extends TaskEvent>
    implements $TaskEventCopyWith<$Res> {
  _$TaskEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadTaskImplCopyWith<$Res> {
  factory _$$LoadTaskImplCopyWith(
          _$LoadTaskImpl value, $Res Function(_$LoadTaskImpl) then) =
      __$$LoadTaskImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadTaskImplCopyWithImpl<$Res>
    extends _$TaskEventCopyWithImpl<$Res, _$LoadTaskImpl>
    implements _$$LoadTaskImplCopyWith<$Res> {
  __$$LoadTaskImplCopyWithImpl(
      _$LoadTaskImpl _value, $Res Function(_$LoadTaskImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadTaskImpl implements _LoadTask {
  const _$LoadTaskImpl();

  @override
  String toString() {
    return 'TaskEvent.loadTask()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadTaskImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTask,
  }) {
    return loadTask();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTask,
  }) {
    return loadTask?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTask,
    required TResult orElse(),
  }) {
    if (loadTask != null) {
      return loadTask();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTask value) loadTask,
  }) {
    return loadTask(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTask value)? loadTask,
  }) {
    return loadTask?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTask value)? loadTask,
    required TResult orElse(),
  }) {
    if (loadTask != null) {
      return loadTask(this);
    }
    return orElse();
  }
}

abstract class _LoadTask implements TaskEvent {
  const factory _LoadTask() = _$LoadTaskImpl;
}

/// @nodoc
mixin _$TaskState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(List<TaskLog> data) successLoad,
    required TResult Function(String message) failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(List<TaskLog> data)? successLoad,
    TResult Function(String message)? failedLoad,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialLoadTask value) initial,
    required TResult Function(SuccessLoadTask value) successLoad,
    required TResult Function(FailedLoadTask value) failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialLoadTask value)? initial,
    TResult? Function(SuccessLoadTask value)? successLoad,
    TResult? Function(FailedLoadTask value)? failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialLoadTask value)? initial,
    TResult Function(SuccessLoadTask value)? successLoad,
    TResult Function(FailedLoadTask value)? failedLoad,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskStateCopyWith<$Res> {
  factory $TaskStateCopyWith(TaskState value, $Res Function(TaskState) then) =
      _$TaskStateCopyWithImpl<$Res, TaskState>;
}

/// @nodoc
class _$TaskStateCopyWithImpl<$Res, $Val extends TaskState>
    implements $TaskStateCopyWith<$Res> {
  _$TaskStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialLoadTaskImplCopyWith<$Res> {
  factory _$$InitialLoadTaskImplCopyWith(_$InitialLoadTaskImpl value,
          $Res Function(_$InitialLoadTaskImpl) then) =
      __$$InitialLoadTaskImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialLoadTaskImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$InitialLoadTaskImpl>
    implements _$$InitialLoadTaskImplCopyWith<$Res> {
  __$$InitialLoadTaskImplCopyWithImpl(
      _$InitialLoadTaskImpl _value, $Res Function(_$InitialLoadTaskImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialLoadTaskImpl implements InitialLoadTask {
  const _$InitialLoadTaskImpl();

  @override
  String toString() {
    return 'TaskState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialLoadTaskImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(List<TaskLog> data) successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(List<TaskLog> data)? successLoad,
    TResult Function(String message)? failedLoad,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialLoadTask value) initial,
    required TResult Function(SuccessLoadTask value) successLoad,
    required TResult Function(FailedLoadTask value) failedLoad,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialLoadTask value)? initial,
    TResult? Function(SuccessLoadTask value)? successLoad,
    TResult? Function(FailedLoadTask value)? failedLoad,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialLoadTask value)? initial,
    TResult Function(SuccessLoadTask value)? successLoad,
    TResult Function(FailedLoadTask value)? failedLoad,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class InitialLoadTask implements TaskState {
  const factory InitialLoadTask() = _$InitialLoadTaskImpl;
}

/// @nodoc
abstract class _$$SuccessLoadTaskImplCopyWith<$Res> {
  factory _$$SuccessLoadTaskImplCopyWith(_$SuccessLoadTaskImpl value,
          $Res Function(_$SuccessLoadTaskImpl) then) =
      __$$SuccessLoadTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<TaskLog> data});
}

/// @nodoc
class __$$SuccessLoadTaskImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$SuccessLoadTaskImpl>
    implements _$$SuccessLoadTaskImplCopyWith<$Res> {
  __$$SuccessLoadTaskImplCopyWithImpl(
      _$SuccessLoadTaskImpl _value, $Res Function(_$SuccessLoadTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$SuccessLoadTaskImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TaskLog>,
    ));
  }
}

/// @nodoc

class _$SuccessLoadTaskImpl implements SuccessLoadTask {
  const _$SuccessLoadTaskImpl({required final List<TaskLog> data})
      : _data = data;

  final List<TaskLog> _data;
  @override
  List<TaskLog> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'TaskState.successLoad(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessLoadTaskImpl &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessLoadTaskImplCopyWith<_$SuccessLoadTaskImpl> get copyWith =>
      __$$SuccessLoadTaskImplCopyWithImpl<_$SuccessLoadTaskImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(List<TaskLog> data) successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return successLoad(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return successLoad?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(List<TaskLog> data)? successLoad,
    TResult Function(String message)? failedLoad,
    required TResult orElse(),
  }) {
    if (successLoad != null) {
      return successLoad(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialLoadTask value) initial,
    required TResult Function(SuccessLoadTask value) successLoad,
    required TResult Function(FailedLoadTask value) failedLoad,
  }) {
    return successLoad(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialLoadTask value)? initial,
    TResult? Function(SuccessLoadTask value)? successLoad,
    TResult? Function(FailedLoadTask value)? failedLoad,
  }) {
    return successLoad?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialLoadTask value)? initial,
    TResult Function(SuccessLoadTask value)? successLoad,
    TResult Function(FailedLoadTask value)? failedLoad,
    required TResult orElse(),
  }) {
    if (successLoad != null) {
      return successLoad(this);
    }
    return orElse();
  }
}

abstract class SuccessLoadTask implements TaskState {
  const factory SuccessLoadTask({required final List<TaskLog> data}) =
      _$SuccessLoadTaskImpl;

  List<TaskLog> get data;
  @JsonKey(ignore: true)
  _$$SuccessLoadTaskImplCopyWith<_$SuccessLoadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedLoadTaskImplCopyWith<$Res> {
  factory _$$FailedLoadTaskImplCopyWith(_$FailedLoadTaskImpl value,
          $Res Function(_$FailedLoadTaskImpl) then) =
      __$$FailedLoadTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$FailedLoadTaskImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$FailedLoadTaskImpl>
    implements _$$FailedLoadTaskImplCopyWith<$Res> {
  __$$FailedLoadTaskImplCopyWithImpl(
      _$FailedLoadTaskImpl _value, $Res Function(_$FailedLoadTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$FailedLoadTaskImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedLoadTaskImpl implements FailedLoadTask {
  const _$FailedLoadTaskImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'TaskState.failedLoad(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedLoadTaskImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedLoadTaskImplCopyWith<_$FailedLoadTaskImpl> get copyWith =>
      __$$FailedLoadTaskImplCopyWithImpl<_$FailedLoadTaskImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(List<TaskLog> data) successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return failedLoad(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return failedLoad?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(List<TaskLog> data)? successLoad,
    TResult Function(String message)? failedLoad,
    required TResult orElse(),
  }) {
    if (failedLoad != null) {
      return failedLoad(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialLoadTask value) initial,
    required TResult Function(SuccessLoadTask value) successLoad,
    required TResult Function(FailedLoadTask value) failedLoad,
  }) {
    return failedLoad(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialLoadTask value)? initial,
    TResult? Function(SuccessLoadTask value)? successLoad,
    TResult? Function(FailedLoadTask value)? failedLoad,
  }) {
    return failedLoad?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialLoadTask value)? initial,
    TResult Function(SuccessLoadTask value)? successLoad,
    TResult Function(FailedLoadTask value)? failedLoad,
    required TResult orElse(),
  }) {
    if (failedLoad != null) {
      return failedLoad(this);
    }
    return orElse();
  }
}

abstract class FailedLoadTask implements TaskState {
  const factory FailedLoadTask({required final String message}) =
      _$FailedLoadTaskImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$FailedLoadTaskImplCopyWith<_$FailedLoadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
