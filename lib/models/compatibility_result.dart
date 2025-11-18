import 'package:json_annotation/json_annotation.dart';

part 'compatibility_result.g.dart';

@JsonSerializable(explicitToJson: true)
class CompatibilityResult {
  final bool isCompatible;
  final List<CompatibilityIssue> errors;
  final List<CompatibilityIssue> warnings;
  final int compatibilityScore;

  CompatibilityResult({
    required this.isCompatible,
    required this.errors,
    required this.warnings,
    required this.compatibilityScore,
  });

  factory CompatibilityResult.fromJson(Map<String, dynamic> json) =>
      _$CompatibilityResultFromJson(json);

  Map<String, dynamic> toJson() => _$CompatibilityResultToJson(this);

  bool get hasErrors => errors.isNotEmpty;
  bool get hasWarnings => warnings.isNotEmpty;
  bool get hasIssues => hasErrors || hasWarnings;

  static CompatibilityResult allCompatible() {
    return CompatibilityResult(
      isCompatible: true,
      errors: [],
      warnings: [],
      compatibilityScore: 100,
    );
  }
}

@JsonSerializable()
class CompatibilityIssue {
  final String category;
  final String message;
  final IssueSeverity severity;
  final List<String> affectedComponents;

  CompatibilityIssue({
    required this.category,
    required this.message,
    required this.severity,
    required this.affectedComponents,
  });

  factory CompatibilityIssue.fromJson(Map<String, dynamic> json) =>
      _$CompatibilityIssueFromJson(json);

  Map<String, dynamic> toJson() => _$CompatibilityIssueToJson(this);

  bool get isError => severity == IssueSeverity.error;
  bool get isWarning => severity == IssueSeverity.warning;
}

@JsonEnum()
enum IssueSeverity {
  @JsonValue('error')
  error,
  
  @JsonValue('warning')
  warning,
}

// Specific compatibility check results
class SocketCompatibility {
  final bool compatible;
  final String? cpuSocket;
  final String? motherboardSocket;
  final String? message;

  SocketCompatibility({
    required this.compatible,
    this.cpuSocket,
    this.motherboardSocket,
    this.message,
  });
}

class RamCompatibility {
  final bool compatible;
  final String? ramType;
  final String? motherboardRamType;
  final int? ramSpeed;
  final int? motherboardMaxSpeed;
  final String? message;

  RamCompatibility({
    required this.compatible,
    this.ramType,
    this.motherboardRamType,
    this.ramSpeed,
    this.motherboardMaxSpeed,
    this.message,
  });
}

class PowerCompatibility {
  final bool compatible;
  final int totalTdp;
  final int? psuWattage;
  final int recommendedWattage;
  final double headroom;
  final String? message;

  PowerCompatibility({
    required this.compatible,
    required this.totalTdp,
    this.psuWattage,
    required this.recommendedWattage,
    required this.headroom,
    this.message,
  });

  bool get hasAdequateHeadroom => headroom >= 0.2; // 20% headroom
}

class FormFactorCompatibility {
  final bool compatible;
  final String? motherboardFormFactor;
  final List<String>? caseFormFactors;
  final String? message;

  FormFactorCompatibility({
    required this.compatible,
    this.motherboardFormFactor,
    this.caseFormFactors,
    this.message,
  });
}

class ClearanceCompatibility {
  final bool compatible;
  final int? gpuLength;
  final int? caseMaxGpuLength;
  final int? coolerHeight;
  final int? caseMaxCoolerHeight;
  final String? message;

  ClearanceCompatibility({
    required this.compatible,
    this.gpuLength,
    this.caseMaxGpuLength,
    this.coolerHeight,
    this.caseMaxCoolerHeight,
    this.message,
  });
}
