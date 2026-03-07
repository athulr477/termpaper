// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sprint_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SprintModelImpl _$$SprintModelImplFromJson(Map<String, dynamic> json) =>
    _$SprintModelImpl(
      id: json['id'] as String,
      projectId: json['projectId'] as String,
      title: json['title'] as String,
      taskIds: (json['taskIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      status: $enumDecodeNullable(_$SprintStatusEnumMap, json['status']) ??
          SprintStatus.planning,
      startDate: sprintTimestampFromJson(json['startDate']),
      endDate: sprintTimestampFromJson(json['endDate']),
      createdAt: sprintTimestampFromJson(json['createdAt']),
      completedAt: sprintTimestampFromJsonNullable(json['completedAt']),
      createdBy: json['createdBy'] as String,
    );

Map<String, dynamic> _$$SprintModelImplToJson(_$SprintModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'title': instance.title,
      'taskIds': instance.taskIds,
      'status': _$SprintStatusEnumMap[instance.status]!,
      'startDate': sprintTimestampToJson(instance.startDate),
      'endDate': sprintTimestampToJson(instance.endDate),
      'createdAt': sprintTimestampToJson(instance.createdAt),
      'completedAt': sprintTimestampToJsonNullable(instance.completedAt),
      'createdBy': instance.createdBy,
    };

const _$SprintStatusEnumMap = {
  SprintStatus.planning: 'planning',
  SprintStatus.active: 'active',
  SprintStatus.completed: 'completed',
};
