// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskModelImpl _$$TaskModelImplFromJson(Map<String, dynamic> json) =>
    _$TaskModelImpl(
      id: json['id'] as String,
      projectId: json['projectId'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      priority: $enumDecodeNullable(_$TaskPriorityEnumMap, json['priority']) ??
          TaskPriority.medium,
      storyPoints: (json['storyPoints'] as num?)?.toInt(),
      assignedToUserId: json['assignedToUserId'] as String?,
      status: $enumDecodeNullable(_$TaskStatusEnumMap, json['status']) ??
          TaskStatus.toDo,
      inSprint: json['inSprint'] as bool? ?? false,
      sprintId: json['sprintId'] as String?,
      createdBy: json['createdBy'] as String,
      createdAt: taskTimestampFromJson(json['createdAt']),
      updatedAt: taskTimestampFromJsonNullable(json['updatedAt']),
    );

Map<String, dynamic> _$$TaskModelImplToJson(_$TaskModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'title': instance.title,
      'description': instance.description,
      'priority': _$TaskPriorityEnumMap[instance.priority]!,
      'storyPoints': instance.storyPoints,
      'assignedToUserId': instance.assignedToUserId,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'inSprint': instance.inSprint,
      'sprintId': instance.sprintId,
      'createdBy': instance.createdBy,
      'createdAt': taskTimestampToJson(instance.createdAt),
      'updatedAt': taskTimestampToJsonNullable(instance.updatedAt),
    };

const _$TaskPriorityEnumMap = {
  TaskPriority.high: 'high',
  TaskPriority.medium: 'medium',
  TaskPriority.low: 'low',
};

const _$TaskStatusEnumMap = {
  TaskStatus.toDo: 'to_do',
  TaskStatus.inProgress: 'in_progress',
  TaskStatus.done: 'done',
};
