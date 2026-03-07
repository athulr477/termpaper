// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectModelImpl _$$ProjectModelImplFromJson(Map<String, dynamic> json) =>
    _$ProjectModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      photoUrl: json['photoUrl'] as String?,
      mode: $enumDecode(_$ProjectModeEnumMap, json['mode']),
      creatorId: json['creatorId'] as String,
      members: (json['members'] as List<dynamic>?)
              ?.map(
                  (e) => ProjectMemberModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      currentSprintId: json['currentSprintId'] as String?,
      taskIds: (json['taskIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: projectTimestampFromJson(json['createdAt']),
      updatedAt: projectTimestampFromJsonNullable(json['updatedAt']),
    );

Map<String, dynamic> _$$ProjectModelImplToJson(_$ProjectModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'photoUrl': instance.photoUrl,
      'mode': _$ProjectModeEnumMap[instance.mode]!,
      'creatorId': instance.creatorId,
      'members': instance.members.map((e) => e.toJson()).toList(),
      'currentSprintId': instance.currentSprintId,
      'taskIds': instance.taskIds,
      'createdAt': projectTimestampToJson(instance.createdAt),
      'updatedAt': projectTimestampToJsonNullable(instance.updatedAt),
    };

const _$ProjectModeEnumMap = {
  ProjectMode.personal: 'personal',
  ProjectMode.work: 'work',
};
