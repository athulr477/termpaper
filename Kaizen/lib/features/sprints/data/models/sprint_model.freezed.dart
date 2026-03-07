// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sprint_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SprintModel _$SprintModelFromJson(Map<String, dynamic> json) {
  return _SprintModel.fromJson(json);
}

/// @nodoc
mixin _$SprintModel {
  String get id => throw _privateConstructorUsedError;
  String get projectId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<String> get taskIds => throw _privateConstructorUsedError;
  SprintStatus get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get endDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(
      fromJson: sprintTimestampFromJsonNullable,
      toJson: sprintTimestampToJsonNullable)
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String get createdBy => throw _privateConstructorUsedError;

  /// Serializes this SprintModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SprintModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SprintModelCopyWith<SprintModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SprintModelCopyWith<$Res> {
  factory $SprintModelCopyWith(
          SprintModel value, $Res Function(SprintModel) then) =
      _$SprintModelCopyWithImpl<$Res, SprintModel>;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      List<String> taskIds,
      SprintStatus status,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime startDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime endDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: sprintTimestampFromJsonNullable,
          toJson: sprintTimestampToJsonNullable)
      DateTime? completedAt,
      String createdBy});
}

/// @nodoc
class _$SprintModelCopyWithImpl<$Res, $Val extends SprintModel>
    implements $SprintModelCopyWith<$Res> {
  _$SprintModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SprintModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? taskIds = null,
    Object? status = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? createdBy = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      taskIds: null == taskIds
          ? _value.taskIds
          : taskIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SprintStatus,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SprintModelImplCopyWith<$Res>
    implements $SprintModelCopyWith<$Res> {
  factory _$$SprintModelImplCopyWith(
          _$SprintModelImpl value, $Res Function(_$SprintModelImpl) then) =
      __$$SprintModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      List<String> taskIds,
      SprintStatus status,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime startDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime endDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: sprintTimestampFromJsonNullable,
          toJson: sprintTimestampToJsonNullable)
      DateTime? completedAt,
      String createdBy});
}

/// @nodoc
class __$$SprintModelImplCopyWithImpl<$Res>
    extends _$SprintModelCopyWithImpl<$Res, _$SprintModelImpl>
    implements _$$SprintModelImplCopyWith<$Res> {
  __$$SprintModelImplCopyWithImpl(
      _$SprintModelImpl _value, $Res Function(_$SprintModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SprintModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? taskIds = null,
    Object? status = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? createdBy = null,
  }) {
    return _then(_$SprintModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      taskIds: null == taskIds
          ? _value._taskIds
          : taskIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SprintStatus,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SprintModelImpl extends _SprintModel {
  const _$SprintModelImpl(
      {required this.id,
      required this.projectId,
      required this.title,
      final List<String> taskIds = const <String>[],
      this.status = SprintStatus.planning,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required this.startDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required this.endDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required this.createdAt,
      @JsonKey(
          fromJson: sprintTimestampFromJsonNullable,
          toJson: sprintTimestampToJsonNullable)
      this.completedAt,
      required this.createdBy})
      : _taskIds = taskIds,
        super._();

  factory _$SprintModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SprintModelImplFromJson(json);

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String title;
  final List<String> _taskIds;
  @override
  @JsonKey()
  List<String> get taskIds {
    if (_taskIds is EqualUnmodifiableListView) return _taskIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taskIds);
  }

  @override
  @JsonKey()
  final SprintStatus status;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  final DateTime startDate;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  final DateTime endDate;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  final DateTime createdAt;
  @override
  @JsonKey(
      fromJson: sprintTimestampFromJsonNullable,
      toJson: sprintTimestampToJsonNullable)
  final DateTime? completedAt;
  @override
  final String createdBy;

  @override
  String toString() {
    return 'SprintModel(id: $id, projectId: $projectId, title: $title, taskIds: $taskIds, status: $status, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, completedAt: $completedAt, createdBy: $createdBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SprintModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._taskIds, _taskIds) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      title,
      const DeepCollectionEquality().hash(_taskIds),
      status,
      startDate,
      endDate,
      createdAt,
      completedAt,
      createdBy);

  /// Create a copy of SprintModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SprintModelImplCopyWith<_$SprintModelImpl> get copyWith =>
      __$$SprintModelImplCopyWithImpl<_$SprintModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SprintModelImplToJson(
      this,
    );
  }
}

abstract class _SprintModel extends SprintModel {
  const factory _SprintModel(
      {required final String id,
      required final String projectId,
      required final String title,
      final List<String> taskIds,
      final SprintStatus status,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required final DateTime startDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required final DateTime endDate,
      @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
      required final DateTime createdAt,
      @JsonKey(
          fromJson: sprintTimestampFromJsonNullable,
          toJson: sprintTimestampToJsonNullable)
      final DateTime? completedAt,
      required final String createdBy}) = _$SprintModelImpl;
  const _SprintModel._() : super._();

  factory _SprintModel.fromJson(Map<String, dynamic> json) =
      _$SprintModelImpl.fromJson;

  @override
  String get id;
  @override
  String get projectId;
  @override
  String get title;
  @override
  List<String> get taskIds;
  @override
  SprintStatus get status;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get startDate;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get endDate;
  @override
  @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
  DateTime get createdAt;
  @override
  @JsonKey(
      fromJson: sprintTimestampFromJsonNullable,
      toJson: sprintTimestampToJsonNullable)
  DateTime? get completedAt;
  @override
  String get createdBy;

  /// Create a copy of SprintModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SprintModelImplCopyWith<_$SprintModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
