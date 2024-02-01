// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$HistoryEvent {
  int get page => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int page) loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int page)? loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int page)? loadHistory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadHistory value) loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadHistory value)? loadHistory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HistoryEventCopyWith<HistoryEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryEventCopyWith<$Res> {
  factory $HistoryEventCopyWith(
          HistoryEvent value, $Res Function(HistoryEvent) then) =
      _$HistoryEventCopyWithImpl<$Res, HistoryEvent>;
  @useResult
  $Res call({int page});
}

/// @nodoc
class _$HistoryEventCopyWithImpl<$Res, $Val extends HistoryEvent>
    implements $HistoryEventCopyWith<$Res> {
  _$HistoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
  }) {
    return _then(_value.copyWith(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadHistoryImplCopyWith<$Res>
    implements $HistoryEventCopyWith<$Res> {
  factory _$$LoadHistoryImplCopyWith(
          _$LoadHistoryImpl value, $Res Function(_$LoadHistoryImpl) then) =
      __$$LoadHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int page});
}

/// @nodoc
class __$$LoadHistoryImplCopyWithImpl<$Res>
    extends _$HistoryEventCopyWithImpl<$Res, _$LoadHistoryImpl>
    implements _$$LoadHistoryImplCopyWith<$Res> {
  __$$LoadHistoryImplCopyWithImpl(
      _$LoadHistoryImpl _value, $Res Function(_$LoadHistoryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
  }) {
    return _then(_$LoadHistoryImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LoadHistoryImpl implements _LoadHistory {
  const _$LoadHistoryImpl({required this.page});

  @override
  final int page;

  @override
  String toString() {
    return 'HistoryEvent.loadHistory(page: $page)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadHistoryImpl &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadHistoryImplCopyWith<_$LoadHistoryImpl> get copyWith =>
      __$$LoadHistoryImplCopyWithImpl<_$LoadHistoryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int page) loadHistory,
  }) {
    return loadHistory(page);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int page)? loadHistory,
  }) {
    return loadHistory?.call(page);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int page)? loadHistory,
    required TResult orElse(),
  }) {
    if (loadHistory != null) {
      return loadHistory(page);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadHistory value) loadHistory,
  }) {
    return loadHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadHistory value)? loadHistory,
  }) {
    return loadHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadHistory value)? loadHistory,
    required TResult orElse(),
  }) {
    if (loadHistory != null) {
      return loadHistory(this);
    }
    return orElse();
  }
}

abstract class _LoadHistory implements HistoryEvent {
  const factory _LoadHistory({required final int page}) = _$LoadHistoryImpl;

  @override
  int get page;
  @override
  @JsonKey(ignore: true)
  _$$LoadHistoryImplCopyWith<_$LoadHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HistoryState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int page, int lastPage, List<TaskLog> data)
        successLoad,
    required TResult Function(String message) failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int page, int lastPage, List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int page, int lastPage, List<TaskLog> data)? successLoad,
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
abstract class $HistoryStateCopyWith<$Res> {
  factory $HistoryStateCopyWith(
          HistoryState value, $Res Function(HistoryState) then) =
      _$HistoryStateCopyWithImpl<$Res, HistoryState>;
}

/// @nodoc
class _$HistoryStateCopyWithImpl<$Res, $Val extends HistoryState>
    implements $HistoryStateCopyWith<$Res> {
  _$HistoryStateCopyWithImpl(this._value, this._then);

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
    extends _$HistoryStateCopyWithImpl<$Res, _$InitialLoadTaskImpl>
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
    return 'HistoryState.initial()';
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
    required TResult Function(int page, int lastPage, List<TaskLog> data)
        successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int page, int lastPage, List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int page, int lastPage, List<TaskLog> data)? successLoad,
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

abstract class InitialLoadTask implements HistoryState {
  const factory InitialLoadTask() = _$InitialLoadTaskImpl;
}

/// @nodoc
abstract class _$$SuccessLoadTaskImplCopyWith<$Res> {
  factory _$$SuccessLoadTaskImplCopyWith(_$SuccessLoadTaskImpl value,
          $Res Function(_$SuccessLoadTaskImpl) then) =
      __$$SuccessLoadTaskImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int page, int lastPage, List<TaskLog> data});
}

/// @nodoc
class __$$SuccessLoadTaskImplCopyWithImpl<$Res>
    extends _$HistoryStateCopyWithImpl<$Res, _$SuccessLoadTaskImpl>
    implements _$$SuccessLoadTaskImplCopyWith<$Res> {
  __$$SuccessLoadTaskImplCopyWithImpl(
      _$SuccessLoadTaskImpl _value, $Res Function(_$SuccessLoadTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? lastPage = null,
    Object? data = null,
  }) {
    return _then(_$SuccessLoadTaskImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TaskLog>,
    ));
  }
}

/// @nodoc

class _$SuccessLoadTaskImpl implements SuccessLoadTask {
  const _$SuccessLoadTaskImpl(
      {required this.page,
      required this.lastPage,
      required final List<TaskLog> data})
      : _data = data;

  @override
  final int page;
  @override
  final int lastPage;
  final List<TaskLog> _data;
  @override
  List<TaskLog> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'HistoryState.successLoad(page: $page, lastPage: $lastPage, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessLoadTaskImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, page, lastPage, const DeepCollectionEquality().hash(_data));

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
    required TResult Function(int page, int lastPage, List<TaskLog> data)
        successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return successLoad(page, lastPage, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int page, int lastPage, List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return successLoad?.call(page, lastPage, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int page, int lastPage, List<TaskLog> data)? successLoad,
    TResult Function(String message)? failedLoad,
    required TResult orElse(),
  }) {
    if (successLoad != null) {
      return successLoad(page, lastPage, data);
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

abstract class SuccessLoadTask implements HistoryState {
  const factory SuccessLoadTask(
      {required final int page,
      required final int lastPage,
      required final List<TaskLog> data}) = _$SuccessLoadTaskImpl;

  int get page;
  int get lastPage;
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
    extends _$HistoryStateCopyWithImpl<$Res, _$FailedLoadTaskImpl>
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
    return 'HistoryState.failedLoad(message: $message)';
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
    required TResult Function(int page, int lastPage, List<TaskLog> data)
        successLoad,
    required TResult Function(String message) failedLoad,
  }) {
    return failedLoad(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int page, int lastPage, List<TaskLog> data)? successLoad,
    TResult? Function(String message)? failedLoad,
  }) {
    return failedLoad?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int page, int lastPage, List<TaskLog> data)? successLoad,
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

abstract class FailedLoadTask implements HistoryState {
  const factory FailedLoadTask({required final String message}) =
      _$FailedLoadTaskImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$FailedLoadTaskImplCopyWith<_$FailedLoadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
