import 'package:json_annotation/json_annotation.dart';

part 'component_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ComponentModel {
  final String id;
  final String category;
  final String name;
  final String brand;
  final String model;
  final Map<String, dynamic> specifications;
  
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  
  final int? tdp;
  
  @JsonKey(name: 'base_price')
  final double? basePrice;
  
  @JsonKey(name: 'socket_type')
  final String? socketType;
  
  @JsonKey(name: 'ram_type')
  final String? ramType;
  
  @JsonKey(name: 'max_ram_speed')
  final int? maxRamSpeed;
  
  @JsonKey(name: 'form_factor')
  final String? formFactor;
  
  @JsonKey(name: 'length_mm')
  final int? lengthMm;
  
  @JsonKey(name: 'height_mm')
  final int? heightMm;
  
  final String? generation;
  
  @JsonKey(name: 'performance_tier')
  final String? performanceTier;
  
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  
  @JsonKey(name: 'last_synced')
  final DateTime? lastSynced;

  ComponentModel({
    required this.id,
    required this.category,
    required this.name,
    required this.brand,
    required this.model,
    required this.specifications,
    this.imageUrl,
    this.tdp,
    this.basePrice,
    this.socketType,
    this.ramType,
    this.maxRamSpeed,
    this.formFactor,
    this.lengthMm,
    this.heightMm,
    this.generation,
    this.performanceTier,
    required this.createdAt,
    required this.updatedAt,
    this.lastSynced,
  });

  factory ComponentModel.fromJson(Map<String, dynamic> json) =>
      _$ComponentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ComponentModelToJson(this);

  // Helper methods for specific component types
  CPUSpecifications? get cpuSpecs =>
      category == 'cpu' ? CPUSpecifications.fromJson(specifications) : null;

  GPUSpecifications? get gpuSpecs =>
      category == 'gpu' ? GPUSpecifications.fromJson(specifications) : null;

  MotherboardSpecifications? get motherboardSpecs =>
      category == 'motherboard' ? MotherboardSpecifications.fromJson(specifications) : null;

  RAMSpecifications? get ramSpecs =>
      category == 'ram' ? RAMSpecifications.fromJson(specifications) : null;

  StorageSpecifications? get storageSpecs =>
      category == 'storage' ? StorageSpecifications.fromJson(specifications) : null;

  PSUSpecifications? get psuSpecs =>
      category == 'psu' ? PSUSpecifications.fromJson(specifications) : null;

  CaseSpecifications? get caseSpecs =>
      category == 'case' ? CaseSpecifications.fromJson(specifications) : null;

  ComponentModel copyWith({
    String? id,
    String? category,
    String? name,
    String? brand,
    String? model,
    Map<String, dynamic>? specifications,
    String? imageUrl,
    int? tdp,
    double? basePrice,
    String? socketType,
    String? ramType,
    int? maxRamSpeed,
    String? formFactor,
    int? lengthMm,
    int? heightMm,
    String? generation,
    String? performanceTier,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastSynced,
  }) {
    return ComponentModel(
      id: id ?? this.id,
      category: category ?? this.category,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      specifications: specifications ?? this.specifications,
      imageUrl: imageUrl ?? this.imageUrl,
      tdp: tdp ?? this.tdp,
      basePrice: basePrice ?? this.basePrice,
      socketType: socketType ?? this.socketType,
      ramType: ramType ?? this.ramType,
      maxRamSpeed: maxRamSpeed ?? this.maxRamSpeed,
      formFactor: formFactor ?? this.formFactor,
      lengthMm: lengthMm ?? this.lengthMm,
      heightMm: heightMm ?? this.heightMm,
      generation: generation ?? this.generation,
      performanceTier: performanceTier ?? this.performanceTier,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSynced: lastSynced ?? this.lastSynced,
    );
  }
}

// ========== Component Specifications Models ==========

@JsonSerializable()
class CPUSpecifications {
  final int cores;
  final int threads;
  
  @JsonKey(name: 'base_clock')
  final double baseClock;
  
  @JsonKey(name: 'boost_clock')
  final double? boostClock;
  
  final String socket;
  final int tdp;
  
  @JsonKey(name: 'integrated_graphics')
  final String? integratedGraphics;
  
  @JsonKey(name: 'cache_mb')
  final int? cacheMb;
  
  @JsonKey(name: 'max_ram_speed')
  final int? maxRamSpeed;
  
  @JsonKey(name: 'pcie_lanes')
  final int? pcieLanes;

  CPUSpecifications({
    required this.cores,
    required this.threads,
    required this.baseClock,
    this.boostClock,
    required this.socket,
    required this.tdp,
    this.integratedGraphics,
    this.cacheMb,
    this.maxRamSpeed,
    this.pcieLanes,
  });

  factory CPUSpecifications.fromJson(Map<String, dynamic> json) =>
      _$CPUSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$CPUSpecificationsToJson(this);
}

@JsonSerializable()
class GPUSpecifications {
  final String chipset;
  
  @JsonKey(name: 'vram_gb')
  final int vramGb;
  
  @JsonKey(name: 'vram_type')
  final String vramType;
  
  @JsonKey(name: 'base_clock')
  final int baseClock;
  
  @JsonKey(name: 'boost_clock')
  final int? boostClock;
  
  @JsonKey(name: 'length_mm')
  final int lengthMm;
  
  final int tdp;
  
  @JsonKey(name: 'pcie_slots')
  final double pcieSlots;
  
  @JsonKey(name: 'recommended_psu')
  final int? recommendedPsu;
  
  final List<String>? connectors;

  GPUSpecifications({
    required this.chipset,
    required this.vramGb,
    required this.vramType,
    required this.baseClock,
    this.boostClock,
    required this.lengthMm,
    required this.tdp,
    required this.pcieSlots,
    this.recommendedPsu,
    this.connectors,
  });

  factory GPUSpecifications.fromJson(Map<String, dynamic> json) =>
      _$GPUSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$GPUSpecificationsToJson(this);
}

@JsonSerializable()
class MotherboardSpecifications {
  final String socket;
  final String chipset;
  
  @JsonKey(name: 'form_factor')
  final String formFactor;
  
  @JsonKey(name: 'ram_type')
  final String ramType;
  
  @JsonKey(name: 'ram_slots')
  final int ramSlots;
  
  @JsonKey(name: 'max_ram_gb')
  final int maxRamGb;
  
  @JsonKey(name: 'max_ram_speed')
  final int maxRamSpeed;
  
  @JsonKey(name: 'm2_slots')
  final int? m2Slots;
  
  @JsonKey(name: 'sata_ports')
  final int? sataPorts;
  
  @JsonKey(name: 'pcie_x16_slots')
  final int? pcieX16Slots;
  
  @JsonKey(name: 'usb_ports')
  final Map<String, int>? usbPorts;

  MotherboardSpecifications({
    required this.socket,
    required this.chipset,
    required this.formFactor,
    required this.ramType,
    required this.ramSlots,
    required this.maxRamGb,
    required this.maxRamSpeed,
    this.m2Slots,
    this.sataPorts,
    this.pcieX16Slots,
    this.usbPorts,
  });

  factory MotherboardSpecifications.fromJson(Map<String, dynamic> json) =>
      _$MotherboardSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$MotherboardSpecificationsToJson(this);
}

@JsonSerializable()
class RAMSpecifications {
  final String type;
  
  @JsonKey(name: 'speed_mhz')
  final int speedMhz;
  
  @JsonKey(name: 'capacity_gb')
  final int capacityGb;
  
  @JsonKey(name: 'modules')
  final int modules;
  
  final String? cas;
  final String? voltage;
  
  @JsonKey(name: 'rgb')
  final bool? rgb;

  RAMSpecifications({
    required this.type,
    required this.speedMhz,
    required this.capacityGb,
    required this.modules,
    this.cas,
    this.voltage,
    this.rgb,
  });

  factory RAMSpecifications.fromJson(Map<String, dynamic> json) =>
      _$RAMSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$RAMSpecificationsToJson(this);
}

@JsonSerializable()
class StorageSpecifications {
  final String type;
  
  @JsonKey(name: 'capacity_gb')
  final int capacityGb;
  
  final String? interface;
  
  @JsonKey(name: 'form_factor')
  final String? formFactor;
  
  @JsonKey(name: 'read_speed')
  final int? readSpeed;
  
  @JsonKey(name: 'write_speed')
  final int? writeSpeed;
  
  final String? cache;

  StorageSpecifications({
    required this.type,
    required this.capacityGb,
    this.interface,
    this.formFactor,
    this.readSpeed,
    this.writeSpeed,
    this.cache,
  });

  factory StorageSpecifications.fromJson(Map<String, dynamic> json) =>
      _$StorageSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$StorageSpecificationsToJson(this);
}

@JsonSerializable()
class PSUSpecifications {
  @JsonKey(name: 'wattage')
  final int wattage;
  
  final String efficiency;
  final String modular;
  
  @JsonKey(name: 'form_factor')
  final String? formFactor;
  
  final Map<String, int>? connectors;

  PSUSpecifications({
    required this.wattage,
    required this.efficiency,
    required this.modular,
    this.formFactor,
    this.connectors,
  });

  factory PSUSpecifications.fromJson(Map<String, dynamic> json) =>
      _$PSUSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$PSUSpecificationsToJson(this);
}

@JsonSerializable()
class CaseSpecifications {
  @JsonKey(name: 'form_factor')
  final List<String> formFactor;
  
  @JsonKey(name: 'max_gpu_length')
  final int? maxGpuLength;
  
  @JsonKey(name: 'max_cpu_cooler_height')
  final int? maxCpuCoolerHeight;
  
  @JsonKey(name: 'drive_bays')
  final Map<String, int>? driveBays;
  
  @JsonKey(name: 'fan_slots')
  final int? fanSlots;

  CaseSpecifications({
    required this.formFactor,
    this.maxGpuLength,
    this.maxCpuCoolerHeight,
    this.driveBays,
    this.fanSlots,
  });

  factory CaseSpecifications.fromJson(Map<String, dynamic> json) =>
      _$CaseSpecificationsFromJson(json);

  Map<String, dynamic> toJson() => _$CaseSpecificationsToJson(this);
}
