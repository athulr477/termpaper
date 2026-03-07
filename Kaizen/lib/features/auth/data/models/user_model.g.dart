// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      surname: json['surname'] as String,
      photoUrl: json['photoUrl'] as String?,
      userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
      scrumRole: $enumDecodeNullable(_$ScrumRoleEnumMap, json['scrumRole']),
      projectIds: (json['projectIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: timestampFromJson(json['createdAt']),
      lastLoginAt: timestampFromJsonNullable(json['lastLoginAt']),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'surname': instance.surname,
      'photoUrl': instance.photoUrl,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'scrumRole': _$ScrumRoleEnumMap[instance.scrumRole],
      'projectIds': instance.projectIds,
      'createdAt': timestampToJson(instance.createdAt),
      'lastLoginAt': timestampToJsonNullable(instance.lastLoginAt),
    };

const _$UserTypeEnumMap = {
  UserType.normal: 'normal',
  UserType.scrumTeam: 'scrum_team',
};

const _$ScrumRoleEnumMap = {
  ScrumRole.scrumMaster: 'scrum_master',
  ScrumRole.productOwner: 'product_owner',
  ScrumRole.developer: 'developer',
};
