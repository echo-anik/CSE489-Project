// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'build_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuildModel _$BuildModelFromJson(Map<String, dynamic> json) => BuildModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  name: json['name'] as String,
  isTemplate: json['is_template'] as bool? ?? false,
  compatibilityScore: (json['compatibility_score'] as num?)?.toInt() ?? 0,
  gamingScore: (json['gaming_score'] as num?)?.toInt() ?? 0,
  productivityScore: (json['productivity_score'] as num?)?.toInt() ?? 0,
  totalPrice: (json['total_price'] as num?)?.toDouble() ?? 0,
  totalTdp: (json['total_tdp'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  lastSynced: json['last_synced'] == null
      ? null
      : DateTime.parse(json['last_synced'] as String),
  isDeleted: json['is_deleted'] as bool? ?? false,
);

Map<String, dynamic> _$BuildModelToJson(BuildModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'is_template': instance.isTemplate,
      'compatibility_score': instance.compatibilityScore,
      'gaming_score': instance.gamingScore,
      'productivity_score': instance.productivityScore,
      'total_price': instance.totalPrice,
      'total_tdp': instance.totalTdp,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'last_synced': instance.lastSynced?.toIso8601String(),
      'is_deleted': instance.isDeleted,
    };

BuildComponentModel _$BuildComponentModelFromJson(Map<String, dynamic> json) =>
    BuildComponentModel(
      id: json['id'] as String,
      buildId: json['build_id'] as String,
      componentId: json['component_id'] as String,
      category: json['category'] as String,
      addedAt: DateTime.parse(json['added_at'] as String),
    );

Map<String, dynamic> _$BuildComponentModelToJson(
  BuildComponentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'build_id': instance.buildId,
  'component_id': instance.componentId,
  'category': instance.category,
  'added_at': instance.addedAt.toIso8601String(),
};
