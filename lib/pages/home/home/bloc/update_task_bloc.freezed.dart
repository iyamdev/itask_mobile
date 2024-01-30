// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$UpdateTaskEvent {
  int get taskId => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;
  File get image => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int taskId, String note, File image) updateTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int taskId, String note, File image)? updateTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int taskId, String note, File image)? updateTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateTask value) updateTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateTask value)? updateTask,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateTask value)? updateTask,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $UpdateTaskEventCopyWith<UpdateTaskEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateTaskEventCopyWith<$Res> {
  factory $UpdateTaskEventCopyWith(
          UpdateTaskEvent value, $Res Function(UpdateTaskEvent) then) =
      _$UpdateTaskEventCopyWithImpl<$Res, UpdateTaskEvent>;
  @useResult
  $Res call({int taskId, String note, File image});
}

/// @nodoc
class _$UpdateTaskEventCopyWithImpl<$Res, $Val extends UpdateTaskEvent>
    implements $UpdateTaskEventCopyWith<$Res> {
  _$UpdateTaskEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = null,
    Object? note = null,
    Object? image = null,
  }) {
    return _then(_value.copyWith(
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int,
      note: null == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as File,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateTaskImplCopyWith<$Res>
    implements $UpdateTaskEventCopyWith<$Res> {
  factory _$$UpdateTaskImplCopyWith(
          _$UpdateTaskImpl value, $Res Function(_$UpdateTaskImpl) then) =
      __$$UpdateTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int taskId, String note, File image});
}

/// @nodoc
class __$$UpdateTaskImplCopyWithImpl<$Res>
    extends _$UpdateTaskEventCopyWithImpl<$Res, _$UpdateTaskImpl>
    implements _$$UpdateTaskImplCopyWith<$Res> {
  __$$UpdateTaskImplCopyWithImpl(
      _$UpdateTaskImpl _value, $Res Function(_$UpdateTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = null,
    Object? note = null,
    Object? image = null,
  }) {
    return _then(_$UpdateTaskImpl(
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int,
      note: null == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as File,
    ));
  }
}

/// @nodoc

class _$UpdateTaskImpl implements _UpdateTask {
  const _$UpdateTaskImpl(
      {required this.taskId, required this.note, required this.image});

  @override
  final int taskId;
  @override
  final String note;
  @override
  final File image;

  @override
  String toString() {
    return 'UpdateTaskEvent.updateTask(taskId: $taskId, note: $note, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateTaskImpl &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.image, image) || other.image == image));
  }

  @override
  int get hashCode => Object.hash(runtimeType, taskId, note, image);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateTaskImplCopyWith<_$UpdateTaskImpl> get copyWith =>
      __$$UpdateTaskImplCopyWithImpl<_$UpdateTaskImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int taskId, String note, File image) updateTask,
  }) {
    return updateTask(taskId, note, image);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int taskId, String note, File image)? updateTask,
  }) {
    return updateTask?.call(taskId, note, image);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int taskId, String note, File image)? updateTask,
    required TResult orElse(),
  }) {
    if (updateTask != null) {
      return updateTask(taskId, note, image);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UpdateTask value) updateTask,
  }) {
    return updateTask(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UpdateTask value)? updateTask,
  }) {
    return updateTask?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UpdateTask value)? updateTask,
    required TResult orElse(),
  }) {
    if (updateTask != null) {
      return updateTask(this);
    }
    return orElse();
  }
}

abstract class _UpdateTask implements UpdateTaskEvent {
  const factory _UpdateTask(
      {required final int taskId,
      required final String note,
      required final File image}) = _$UpdateTaskImpl;

  @override
  int get taskId;
  @override
  String get note;
  @override
  File get image;
  @override
  @JsonKey(ignore: true)
  _$$UpdateTaskImplCopyWith<_$UpdateTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UpdateTaskState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() success,
    required TResult Function(String message) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? success,
    TResult? Function(String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? success,
    TResult Function(String message)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialUpdateTask value) initial,
    required TResult Function(SuccessUpdateTask value) success,
    required TResult Function(FailedUpdateTask value) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialUpdateTask value)? initial,
    TResult? Function(SuccessUpdateTask value)? success,
    TResult? Function(FailedUpdateTask value)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialUpdateTask value)? initial,
    TResult Function(SuccessUpdateTask value)? success,
    TResult Function(FailedUpdateTask value)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateTaskStateCopyWith<$Res> {
  factory $UpdateTaskStateCopyWith(
          UpdateTaskState value, $Res Function(UpdateTaskState) then) =
      _$UpdateTaskStateCopyWithImpl<$Res, UpdateTaskState>;
}

/// @nodoc
class _$UpdateTaskStateCopyWithImpl<$Res, $Val extends UpdateTaskState>
    implements $UpdateTaskStateCopyWith<$Res> {
  _$UpdateTaskStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialUpdateTaskImplCopyWith<$Res> {
  factory _$$InitialUpdateTaskImplCopyWith(_$InitialUpdateTaskImpl value,
          $Res Function(_$InitialUpdateTaskImpl) then) =
      __$$InitialUpdateTaskImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialUpdateTaskImplCopyWithImpl<$Res>
    extends _$UpdateTaskStateCopyWithImpl<$Res, _$InitialUpdateTaskImpl>
    implements _$$InitialUpdateTaskImplCopyWith<$Res> {
  __$$InitialUpdateTaskImplCopyWithImpl(_$InitialUpdateTaskImpl _value,
      $Res Function(_$InitialUpdateTaskImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialUpdateTaskImpl implements InitialUpdateTask {
  const _$InitialUpdateTaskImpl();

  @override
  String toString() {
    return 'UpdateTaskState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialUpdateTaskImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() success,
    required TResult Function(String message) failed,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? success,
    TResult? Function(String message)? failed,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? success,
    TResult Function(String message)? failed,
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
    required TResult Function(InitialUpdateTask value) initial,
    required TResult Function(SuccessUpdateTask value) success,
    required TResult Function(FailedUpdateTask value) failed,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialUpdateTask value)? initial,
    TResult? Function(SuccessUpdateTask value)? success,
    TResult? Function(FailedUpdateTask value)? failed,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialUpdateTask value)? initial,
    TResult Function(SuccessUpdateTask value)? success,
    TResult Function(FailedUpdateTask value)? failed,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class InitialUpdateTask implements UpdateTaskState {
  const factory InitialUpdateTask() = _$InitialUpdateTaskImpl;
}

/// @nodoc
abstract class _$$SuccessUpdateTaskImplCopyWith<$Res> {
  factory _$$SuccessUpdateTaskImplCopyWith(_$SuccessUpdateTaskImpl value,
          $Res Function(_$SuccessUpdateTaskImpl) then) =
      __$$SuccessUpdateTaskImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SuccessUpdateTaskImplCopyWithImpl<$Res>
    extends _$UpdateTaskStateCopyWithImpl<$Res, _$SuccessUpdateTaskImpl>
    implements _$$SuccessUpdateTaskImplCopyWith<$Res> {
  __$$SuccessUpdateTaskImplCopyWithImpl(_$SuccessUpdateTaskImpl _value,
      $Res Function(_$SuccessUpdateTaskImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SuccessUpdateTaskImpl implements SuccessUpdateTask {
  const _$SuccessUpdateTaskImpl();

  @override
  String toString() {
    return 'UpdateTaskState.success()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SuccessUpdateTaskImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() success,
    required TResult Function(String message) failed,
  }) {
    return success();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? success,
    TResult? Function(String message)? failed,
  }) {
    return success?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? success,
    TResult Function(String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialUpdateTask value) initial,
    required TResult Function(SuccessUpdateTask value) success,
    required TResult Function(FailedUpdateTask value) failed,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialUpdateTask value)? initial,
    TResult? Function(SuccessUpdateTask value)? success,
    TResult? Function(FailedUpdateTask value)? failed,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialUpdateTask value)? initial,
    TResult Function(SuccessUpdateTask value)? success,
    TResult Function(FailedUpdateTask value)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class SuccessUpdateTask implements UpdateTaskState {
  const factory SuccessUpdateTask() = _$SuccessUpdateTaskImpl;
}

/// @nodoc
abstract class _$$FailedUpdateTaskImplCopyWith<$Res> {
  factory _$$FailedUpdateTaskImplCopyWith(_$FailedUpdateTaskImpl value,
          $Res Function(_$FailedUpdateTaskImpl) then) =
      __$$FailedUpdateTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$FailedUpdateTaskImplCopyWithImpl<$Res>
    extends _$UpdateTaskStateCopyWithImpl<$Res, _$FailedUpdateTaskImpl>
    implements _$$FailedUpdateTaskImplCopyWith<$Res> {
  __$$FailedUpdateTaskImplCopyWithImpl(_$FailedUpdateTaskImpl _value,
      $Res Function(_$FailedUpdateTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$FailedUpdateTaskImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedUpdateTaskImpl implements FailedUpdateTask {
  const _$FailedUpdateTaskImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'UpdateTaskState.failed(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedUpdateTaskImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedUpdateTaskImplCopyWith<_$FailedUpdateTaskImpl> get copyWith =>
      __$$FailedUpdateTaskImplCopyWithImpl<_$FailedUpdateTaskImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() success,
    required TResult Function(String message) failed,
  }) {
    return failed(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? success,
    TResult? Function(String message)? failed,
  }) {
    return failed?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? success,
    TResult Function(String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitialUpdateTask value) initial,
    required TResult Function(SuccessUpdateTask value) success,
    required TResult Function(FailedUpdateTask value) failed,
  }) {
    return failed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitialUpdateTask value)? initial,
    TResult? Function(SuccessUpdateTask value)? success,
    TResult? Function(FailedUpdateTask value)? failed,
  }) {
    return failed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitialUpdateTask value)? initial,
    TResult Function(SuccessUpdateTask value)? success,
    TResult Function(FailedUpdateTask value)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(this);
    }
    return orElse();
  }
}

abstract class FailedUpdateTask implements UpdateTaskState {
  const factory FailedUpdateTask(final String message) = _$FailedUpdateTaskImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$FailedUpdateTaskImplCopyWith<_$FailedUpdateTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
