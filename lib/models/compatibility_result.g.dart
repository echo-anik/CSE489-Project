// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compatibility_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompatibilityResult _$CompatibilityResultFromJson(Map<String, dynamic> json) =>
    CompatibilityResult(
      isCompatible: json['isCompatible'] as bool,
      errors: (json['errors'] as List<dynamic>)
          .map((e) => CompatibilityIssue.fromJson(e as Map<String, dynamic>))
          .toList(),
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => CompatibilityIssue.fromJson(e as Map<String, dynamic>))
          .toList(),
      compatibilityScore: (json['compatibilityScore'] as num).toInt(),
    );

Map<String, dynamic> _$CompatibilityResultToJson(
  CompatibilityResult instance,
) => <String, dynamic>{
  'isCompatible': instance.isCompatible,
  'errors': instance.errors.map((e) => e.toJson()).toList(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
  'compatibilityScore': instance.compatibilityScore,
};

CompatibilityIssue _$CompatibilityIssueFromJson(Map<String, dynamic> json) =>
    CompatibilityIssue(
      category: json['category'] as String,
      message: json['message'] as String,
      severity: $enumDecode(_$IssueSeverityEnumMap, json['severity']),
      affectedComponents: (json['affectedComponents'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$CompatibilityIssueToJson(CompatibilityIssue instance) =>
    <String, dynamic>{
      'category': instance.category,
      'message': instance.message,
      'severity': _$IssueSeverityEnumMap[instance.severity]!,
      'affectedComponents': instance.affectedComponents,
    };

const _$IssueSeverityEnumMap = {
  IssueSeverity.error: 'error',
  IssueSeverity.warning: 'warning',
};
