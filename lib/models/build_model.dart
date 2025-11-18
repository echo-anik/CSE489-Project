import 'package:json_annotation/json_annotation.dart';
import 'component_model.dart';

part 'build_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BuildModel {
  final String id;
  
  @JsonKey(name: 'user_id')
  final String userId;
  
  final String name;
  
  @JsonKey(name: 'is_template')
  final bool isTemplate;
  
  @JsonKey(name: 'compatibility_score')
  final int compatibilityScore;
  
  @JsonKey(name: 'gaming_score')
  final int gamingScore;
  
  @JsonKey(name: 'productivity_score')
  final int productivityScore;
  
  @JsonKey(name: 'total_price')
  final double totalPrice;
  
  @JsonKey(name: 'total_tdp')
  final int totalTdp;
  
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  
  @JsonKey(name: 'last_synced')
  final DateTime? lastSynced;
  
  @JsonKey(name: 'is_deleted')
  final bool isDeleted;
  
  // Components in the build
  @JsonKey(includeFromJson: false, includeToJson: false)
  Map<String, ComponentModel>? components;

  BuildModel({
    required this.id,
    required this.userId,
    required this.name,
    this.isTemplate = false,
    this.compatibilityScore = 0,
    this.gamingScore = 0,
    this.productivityScore = 0,
    this.totalPrice = 0,
    this.totalTdp = 0,
    required this.createdAt,
    required this.updatedAt,
    this.lastSynced,
    this.isDeleted = false,
    this.components,
  });

  factory BuildModel.fromJson(Map<String, dynamic> json) =>
      _$BuildModelFromJson(json);

  Map<String, dynamic> toJson() => _$BuildModelToJson(this);

  BuildModel copyWith({
    String? id,
    String? userId,
    String? name,
    bool? isTemplate,
    int? compatibilityScore,
    int? gamingScore,
    int? productivityScore,
    double? totalPrice,
    int? totalTdp,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastSynced,
    bool? isDeleted,
    Map<String, ComponentModel>? components,
  }) {
    return BuildModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      isTemplate: isTemplate ?? this.isTemplate,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      gamingScore: gamingScore ?? this.gamingScore,
      productivityScore: productivityScore ?? this.productivityScore,
      totalPrice: totalPrice ?? this.totalPrice,
      totalTdp: totalTdp ?? this.totalTdp,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSynced: lastSynced ?? this.lastSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      components: components ?? this.components,
    );
  }

  // Helper methods
  bool get isComplete {
    if (components == null) return false;
    return components!.containsKey('cpu') &&
           components!.containsKey('motherboard') &&
           components!.containsKey('ram') &&
           components!.containsKey('storage');
  }

  bool get hasGpu => components?.containsKey('gpu') ?? false;
  bool get hasPsu => components?.containsKey('psu') ?? false;
  bool get hasCase => components?.containsKey('case') ?? false;

  int get componentCount => components?.length ?? 0;

  List<String> get missingCategories {
    final required = ['cpu', 'motherboard', 'ram', 'storage'];
    final optional = ['gpu', 'psu', 'case'];
    final all = [...required, ...optional];
    
    if (components == null) return all;
    
    return all.where((cat) => !components!.containsKey(cat)).toList();
  }

  String get performanceRating {
    final avgScore = (gamingScore + productivityScore) / 2;
    if (avgScore >= 80) return 'High-End';
    if (avgScore >= 60) return 'Mid-Range';
    if (avgScore >= 40) return 'Budget';
    return 'Entry-Level';
  }
}

@JsonSerializable()
class BuildComponentModel {
  final String id;
  
  @JsonKey(name: 'build_id')
  final String buildId;
  
  @JsonKey(name: 'component_id')
  final String componentId;
  
  final String category;
  
  @JsonKey(name: 'added_at')
  final DateTime addedAt;

  BuildComponentModel({
    required this.id,
    required this.buildId,
    required this.componentId,
    required this.category,
    required this.addedAt,
  });

  factory BuildComponentModel.fromJson(Map<String, dynamic> json) =>
      _$BuildComponentModelFromJson(json);

  Map<String, dynamic> toJson() => _$BuildComponentModelToJson(this);
}
