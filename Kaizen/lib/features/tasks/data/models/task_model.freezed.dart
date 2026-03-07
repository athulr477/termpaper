// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) {
  return _TaskModel.fromJson(json);
}

/// @nodoc
mixin _$TaskModel {
  String get id => throw _privateConstructorUsedError;
  String get projectId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  TaskPriority get priority => throw _privateConstructorUsedError;
  int? get storyPoints => throw _privateConstructorUsedError;
  String? get assignedToUserId => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  bool get inSprint => throw _privateConstructorUsedError;
  String? get sprintId => throw _privateConstructorUsedError;
  String get createdBy => throw _privateConstructorUsedError;
  @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(
      fromJson: taskTimestampFromJsonNullable,
      toJson: taskTimestampToJsonNullable)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TaskModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskModelCopyWith<TaskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskModelCopyWith<$Res> {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) then) =
      _$TaskModelCopyWithImpl<$Res, TaskModel>;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      String description,
      TaskPriority priority,
      int? storyPoints,
      String? assignedToUserId,
      TaskStatus status,
      bool inSprint,
      String? sprintId,
      String createdBy,
      @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: taskTimestampFromJsonNullable,
          toJson: taskTimestampToJsonNullable)
      DateTime? updatedAt});
}

/// @nodoc
class _$TaskModelCopyWithImpl<$Res, $Val extends TaskModel>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? description = null,
    Object? priority = null,
    Object? storyPoints = freezed,
    Object? assignedToUserId = freezed,
    Object? status = null,
    Object? inSprint = null,
    Object? sprintId = freezed,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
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
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority,
      storyPoints: freezed == storyPoints
          ? _value.storyPoints
          : storyPoints // ignore: cast_nullable_to_non_nullable
              as int?,
      assignedToUserId: freezed == assignedToUserId
          ? _value.assignedToUserId
          : assignedToUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      inSprint: null == inSprint
          ? _value.inSprint
          : inSprint // ignore: cast_nullable_to_non_nullable
              as bool,
      sprintId: freezed == sprintId
          ? _value.sprintId
          : sprintId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaskModelImplCopyWith<$Res>
    implements $TaskModelCopyWith<$Res> {
  factory _$$TaskModelImplCopyWith(
          _$TaskModelImpl value, $Res Function(_$TaskModelImpl) then) =
      __$$TaskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      String description,
      TaskPriority priority,
      int? storyPoints,
      String? assignedToUserId,
      TaskStatus status,
      bool inSprint,
      String? sprintId,
      String createdBy,
      @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: taskTimestampFromJsonNullable,
          toJson: taskTimestampToJsonNullable)
      DateTime? updatedAt});
}

/// @nodoc
class __$$TaskModelImplCopyWithImpl<$Res>
    extends _$TaskModelCopyWithImpl<$Res, _$TaskModelImpl>
    implements _$$TaskModelImplCopyWith<$Res> {
  __$$TaskModelImplCopyWithImpl(
      _$TaskModelImpl _value, $Res Function(_$TaskModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? description = null,
    Object? priority = null,
    Object? storyPoints = freezed,
    Object? assignedToUserId = freezed,
    Object? status = null,
    Object? inSprint = null,
    Object? sprintId = freezed,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TaskModelImpl(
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
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority,
      storyPoints: freezed == storyPoints
          ? _value.storyPoints
          : storyPoints // ignore: cast_nullable_to_non_nullable
              as int?,
      assignedToUserId: freezed == assignedToUserId
          ? _value.assignedToUserId
          : assignedToUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      inSprint: null == inSprint
          ? _value.inSprint
          : inSprint // ignore: cast_nullable_to_non_nullable
              as bool,
      sprintId: freezed == sprintId
          ? _value.sprintId
          : sprintId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskModelImpl implements _TaskModel {
  const _$TaskModelImpl(
      {required this.id,
      required this.projectId,
      required this.title,
      this.description = '',
      this.priority = TaskPriority.medium,
      this.storyPoints,
      this.assignedToUserId,
      this.status = TaskStatus.toDo,
      this.inSprint = false,
      this.sprintId,
      required this.createdBy,
      @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
      required this.createdAt,
      @JsonKey(
          fromJson: taskTimestampFromJsonNullable,
          toJson: taskTimestampToJsonNullable)
      this.updatedAt});

  factory _$TaskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskModelImplFromJson(json);

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final TaskPriority priority;
  @override
  final int? storyPoints;
  @override
  final String? assignedToUserId;
  @override
  @JsonKey()
  final TaskStatus status;
  @override
  @JsonKey()
  final bool inSprint;
  @override
  final String? sprintId;
  @override
  final String createdBy;
  @override
  @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
  final DateTime createdAt;
  @override
  @JsonKey(
      fromJson: taskTimestampFromJsonNullable,
      toJson: taskTimestampToJsonNullable)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TaskModel(id: $id, projectId: $projectId, title: $title, description: $description, priority: $priority, storyPoints: $storyPoints, assignedToUserId: $assignedToUserId, status: $status, inSprint: $inSprint, sprintId: $sprintId, createdBy: $createdBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.storyPoints, storyPoints) ||
                other.storyPoints == storyPoints) &&
            (identical(other.assignedToUserId, assignedToUserId) ||
                other.assignedToUserId == assignedToUserId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.inSprint, inSprint) ||
                other.inSprint == inSprint) &&
            (identical(other.sprintId, sprintId) ||
                other.sprintId == sprintId) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      title,
      description,
      priority,
      storyPoints,
      assignedToUserId,
      status,
      inSprint,
      sprintId,
      createdBy,
      createdAt,
      updatedAt);

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      __$$TaskModelImplCopyWithImpl<_$TaskModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskModelImplToJson(
      this,
    );
  }
}

abstract class _TaskModel implements TaskModel {
  const factory _TaskModel(
      {required final String id,
      required final String projectId,
      required final String title,
      final String description,
      final TaskPriority priority,
      final int? storyPoints,
      final String? assignedToUserId,
      final TaskStatus status,
      final bool inSprint,
      final String? sprintId,
      required final String createdBy,
      @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
      required final DateTime createdAt,
      @JsonKey(
          fromJson: taskTimestampFromJsonNullable,
          toJson: taskTimestampToJsonNullable)
      final DateTime? updatedAt}) = _$TaskModelImpl;

  factory _TaskModel.fromJson(Map<String, dynamic> json) =
      _$TaskModelImpl.fromJson;

  @override
  String get id;
  @override
  String get projectId;
  @override
  String get title;
  @override
  String get description;
  @override
  TaskPriority get priority;
  @override
  int? get storyPoints;
  @override
  String? get assignedToUserId;
  @override
  TaskStatus get status;
  @override
  bool get inSprint;
  @override
  String? get sprintId;
  @override
  String get createdBy;
  @override
  @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
  DateTime get createdAt;
  @override
  @JsonKey(
      fromJson: taskTimestampFromJsonNullable,
      toJson: taskTimestampToJsonNullable)
  DateTime? get updatedAt;

  /// Create a copy of TaskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
