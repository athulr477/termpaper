// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_member_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProjectMemberModel _$ProjectMemberModelFromJson(Map<String, dynamic> json) {
  return _ProjectMemberModel.fromJson(json);
}

/// @nodoc
mixin _$ProjectMemberModel {
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get surname => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
  DateTime get joinedAt => throw _privateConstructorUsedError;

  /// Serializes this ProjectMemberModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProjectMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectMemberModelCopyWith<ProjectMemberModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectMemberModelCopyWith<$Res> {
  factory $ProjectMemberModelCopyWith(
          ProjectMemberModel value, $Res Function(ProjectMemberModel) then) =
      _$ProjectMemberModelCopyWithImpl<$Res, ProjectMemberModel>;
  @useResult
  $Res call(
      {String userId,
      String name,
      String surname,
      String? photoUrl,
      String? role,
      @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
      DateTime joinedAt});
}

/// @nodoc
class _$ProjectMemberModelCopyWithImpl<$Res, $Val extends ProjectMemberModel>
    implements $ProjectMemberModelCopyWith<$Res> {
  _$ProjectMemberModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? name = null,
    Object? surname = null,
    Object? photoUrl = freezed,
    Object? role = freezed,
    Object? joinedAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      surname: null == surname
          ? _value.surname
          : surname // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProjectMemberModelImplCopyWith<$Res>
    implements $ProjectMemberModelCopyWith<$Res> {
  factory _$$ProjectMemberModelImplCopyWith(_$ProjectMemberModelImpl value,
          $Res Function(_$ProjectMemberModelImpl) then) =
      __$$ProjectMemberModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String name,
      String surname,
      String? photoUrl,
      String? role,
      @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
      DateTime joinedAt});
}

/// @nodoc
class __$$ProjectMemberModelImplCopyWithImpl<$Res>
    extends _$ProjectMemberModelCopyWithImpl<$Res, _$ProjectMemberModelImpl>
    implements _$$ProjectMemberModelImplCopyWith<$Res> {
  __$$ProjectMemberModelImplCopyWithImpl(_$ProjectMemberModelImpl _value,
      $Res Function(_$ProjectMemberModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProjectMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? name = null,
    Object? surname = null,
    Object? photoUrl = freezed,
    Object? role = freezed,
    Object? joinedAt = null,
  }) {
    return _then(_$ProjectMemberModelImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      surname: null == surname
          ? _value.surname
          : surname // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjectMemberModelImpl implements _ProjectMemberModel {
  const _$ProjectMemberModelImpl(
      {required this.userId,
      required this.name,
      required this.surname,
      this.photoUrl,
      this.role,
      @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
      required this.joinedAt});

  factory _$ProjectMemberModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectMemberModelImplFromJson(json);

  @override
  final String userId;
  @override
  final String name;
  @override
  final String surname;
  @override
  final String? photoUrl;
  @override
  final String? role;
  @override
  @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
  final DateTime joinedAt;

  @override
  String toString() {
    return 'ProjectMemberModel(userId: $userId, name: $name, surname: $surname, photoUrl: $photoUrl, role: $role, joinedAt: $joinedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectMemberModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.surname, surname) || other.surname == surname) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, name, surname, photoUrl, role, joinedAt);

  /// Create a copy of ProjectMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectMemberModelImplCopyWith<_$ProjectMemberModelImpl> get copyWith =>
      __$$ProjectMemberModelImplCopyWithImpl<_$ProjectMemberModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectMemberModelImplToJson(
      this,
    );
  }
}

abstract class _ProjectMemberModel implements ProjectMemberModel {
  const factory _ProjectMemberModel(
      {required final String userId,
      required final String name,
      required final String surname,
      final String? photoUrl,
      final String? role,
      @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
      required final DateTime joinedAt}) = _$ProjectMemberModelImpl;

  factory _ProjectMemberModel.fromJson(Map<String, dynamic> json) =
      _$ProjectMemberModelImpl.fromJson;

  @override
  String get userId;
  @override
  String get name;
  @override
  String get surname;
  @override
  String? get photoUrl;
  @override
  String? get role;
  @override
  @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
  DateTime get joinedAt;

  /// Create a copy of ProjectMemberModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectMemberModelImplCopyWith<_$ProjectMemberModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
