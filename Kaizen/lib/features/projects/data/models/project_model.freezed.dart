// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProjectModel _$ProjectModelFromJson(Map<String, dynamic> json) {
  return _ProjectModel.fromJson(json);
}

/// @nodoc
mixin _$ProjectModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  ProjectMode get mode => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  List<ProjectMemberModel> get members => throw _privateConstructorUsedError;
  String? get currentSprintId => throw _privateConstructorUsedError;
  List<String> get taskIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(
      fromJson: projectTimestampFromJsonNullable,
      toJson: projectTimestampToJsonNullable)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ProjectModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectModelCopyWith<ProjectModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectModelCopyWith<$Res> {
  factory $ProjectModelCopyWith(
          ProjectModel value, $Res Function(ProjectModel) then) =
      _$ProjectModelCopyWithImpl<$Res, ProjectModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String? photoUrl,
      ProjectMode mode,
      String creatorId,
      List<ProjectMemberModel> members,
      String? currentSprintId,
      List<String> taskIds,
      @JsonKey(
          fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: projectTimestampFromJsonNullable,
          toJson: projectTimestampToJsonNullable)
      DateTime? updatedAt});
}

/// @nodoc
class _$ProjectModelCopyWithImpl<$Res, $Val extends ProjectModel>
    implements $ProjectModelCopyWith<$Res> {
  _$ProjectModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? photoUrl = freezed,
    Object? mode = null,
    Object? creatorId = null,
    Object? members = null,
    Object? currentSprintId = freezed,
    Object? taskIds = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as ProjectMode,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ProjectMemberModel>,
      currentSprintId: freezed == currentSprintId
          ? _value.currentSprintId
          : currentSprintId // ignore: cast_nullable_to_non_nullable
              as String?,
      taskIds: null == taskIds
          ? _value.taskIds
          : taskIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
abstract class _$$ProjectModelImplCopyWith<$Res>
    implements $ProjectModelCopyWith<$Res> {
  factory _$$ProjectModelImplCopyWith(
          _$ProjectModelImpl value, $Res Function(_$ProjectModelImpl) then) =
      __$$ProjectModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String? photoUrl,
      ProjectMode mode,
      String creatorId,
      List<ProjectMemberModel> members,
      String? currentSprintId,
      List<String> taskIds,
      @JsonKey(
          fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
      DateTime createdAt,
      @JsonKey(
          fromJson: projectTimestampFromJsonNullable,
          toJson: projectTimestampToJsonNullable)
      DateTime? updatedAt});
}

/// @nodoc
class __$$ProjectModelImplCopyWithImpl<$Res>
    extends _$ProjectModelCopyWithImpl<$Res, _$ProjectModelImpl>
    implements _$$ProjectModelImplCopyWith<$Res> {
  __$$ProjectModelImplCopyWithImpl(
      _$ProjectModelImpl _value, $Res Function(_$ProjectModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? photoUrl = freezed,
    Object? mode = null,
    Object? creatorId = null,
    Object? members = null,
    Object? currentSprintId = freezed,
    Object? taskIds = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ProjectModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as ProjectMode,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      members: null == members
          ? _value._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ProjectMemberModel>,
      currentSprintId: freezed == currentSprintId
          ? _value.currentSprintId
          : currentSprintId // ignore: cast_nullable_to_non_nullable
              as String?,
      taskIds: null == taskIds
          ? _value._taskIds
          : taskIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
class _$ProjectModelImpl implements _ProjectModel {
  const _$ProjectModelImpl(
      {required this.id,
      required this.title,
      this.description = '',
      this.photoUrl,
      required this.mode,
      required this.creatorId,
      final List<ProjectMemberModel> members = const [],
      this.currentSprintId,
      final List<String> taskIds = const [],
      @JsonKey(
          fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
      required this.createdAt,
      @JsonKey(
          fromJson: projectTimestampFromJsonNullable,
          toJson: projectTimestampToJsonNullable)
      this.updatedAt})
      : _members = members,
        _taskIds = taskIds;

  factory _$ProjectModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey()
  final String description;
  @override
  final String? photoUrl;
  @override
  final ProjectMode mode;
  @override
  final String creatorId;
  final List<ProjectMemberModel> _members;
  @override
  @JsonKey()
  List<ProjectMemberModel> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  @override
  final String? currentSprintId;
  final List<String> _taskIds;
  @override
  @JsonKey()
  List<String> get taskIds {
    if (_taskIds is EqualUnmodifiableListView) return _taskIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taskIds);
  }

  @override
  @JsonKey(fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
  final DateTime createdAt;
  @override
  @JsonKey(
      fromJson: projectTimestampFromJsonNullable,
      toJson: projectTimestampToJsonNullable)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ProjectModel(id: $id, title: $title, description: $description, photoUrl: $photoUrl, mode: $mode, creatorId: $creatorId, members: $members, currentSprintId: $currentSprintId, taskIds: $taskIds, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            const DeepCollectionEquality().equals(other._members, _members) &&
            (identical(other.currentSprintId, currentSprintId) ||
                other.currentSprintId == currentSprintId) &&
            const DeepCollectionEquality().equals(other._taskIds, _taskIds) &&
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
      title,
      description,
      photoUrl,
      mode,
      creatorId,
      const DeepCollectionEquality().hash(_members),
      currentSprintId,
      const DeepCollectionEquality().hash(_taskIds),
      createdAt,
      updatedAt);

  /// Create a copy of ProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectModelImplCopyWith<_$ProjectModelImpl> get copyWith =>
      __$$ProjectModelImplCopyWithImpl<_$ProjectModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectModelImplToJson(
      this,
    );
  }
}

abstract class _ProjectModel implements ProjectModel {
  const factory _ProjectModel(
      {required final String id,
      required final String title,
      final String description,
      final String? photoUrl,
      required final ProjectMode mode,
      required final String creatorId,
      final List<ProjectMemberModel> members,
      final String? currentSprintId,
      final List<String> taskIds,
      @JsonKey(
          fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
      required final DateTime createdAt,
      @JsonKey(
          fromJson: projectTimestampFromJsonNullable,
          toJson: projectTimestampToJsonNullable)
      final DateTime? updatedAt}) = _$ProjectModelImpl;

  factory _ProjectModel.fromJson(Map<String, dynamic> json) =
      _$ProjectModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String? get photoUrl;
  @override
  ProjectMode get mode;
  @override
  String get creatorId;
  @override
  List<ProjectMemberModel> get members;
  @override
  String? get currentSprintId;
  @override
  List<String> get taskIds;
  @override
  @JsonKey(fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
  DateTime get createdAt;
  @override
  @JsonKey(
      fromJson: projectTimestampFromJsonNullable,
      toJson: projectTimestampToJsonNullable)
  DateTime? get updatedAt;

  /// Create a copy of ProjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectModelImplCopyWith<_$ProjectModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
