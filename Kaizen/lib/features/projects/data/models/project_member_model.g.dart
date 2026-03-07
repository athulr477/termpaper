// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_member_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectMemberModelImpl _$$ProjectMemberModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProjectMemberModelImpl(
      userId: json['userId'] as String,
      name: json['name'] as String,
      surname: json['surname'] as String,
      photoUrl: json['photoUrl'] as String?,
      role: json['role'] as String?,
      joinedAt: memberTimestampFromJson(json['joinedAt']),
    );

Map<String, dynamic> _$$ProjectMemberModelImplToJson(
        _$ProjectMemberModelImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'name': instance.name,
      'surname': instance.surname,
      'photoUrl': instance.photoUrl,
      'role': instance.role,
      'joinedAt': memberTimestampToJson(instance.joinedAt),
    };
