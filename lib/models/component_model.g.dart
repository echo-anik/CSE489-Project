// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComponentModel _$ComponentModelFromJson(Map<String, dynamic> json) =>
    ComponentModel(
      id: json['id'] as String,
      category: json['category'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      specifications: json['specifications'] as Map<String, dynamic>,
      imageUrl: json['image_url'] as String?,
      tdp: (json['tdp'] as num?)?.toInt(),
      basePrice: (json['base_price'] as num?)?.toDouble(),
      socketType: json['socket_type'] as String?,
      ramType: json['ram_type'] as String?,
      maxRamSpeed: (json['max_ram_speed'] as num?)?.toInt(),
      formFactor: json['form_factor'] as String?,
      lengthMm: (json['length_mm'] as num?)?.toInt(),
      heightMm: (json['height_mm'] as num?)?.toInt(),
      generation: json['generation'] as String?,
      performanceTier: json['performance_tier'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      lastSynced: json['last_synced'] == null
          ? null
          : DateTime.parse(json['last_synced'] as String),
    );

Map<String, dynamic> _$ComponentModelToJson(ComponentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'name': instance.name,
      'brand': instance.brand,
      'model': instance.model,
      'specifications': instance.specifications,
      'image_url': instance.imageUrl,
      'tdp': instance.tdp,
      'base_price': instance.basePrice,
      'socket_type': instance.socketType,
      'ram_type': instance.ramType,
      'max_ram_speed': instance.maxRamSpeed,
      'form_factor': instance.formFactor,
      'length_mm': instance.lengthMm,
      'height_mm': instance.heightMm,
      'generation': instance.generation,
      'performance_tier': instance.performanceTier,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'last_synced': instance.lastSynced?.toIso8601String(),
    };

CPUSpecifications _$CPUSpecificationsFromJson(Map<String, dynamic> json) =>
    CPUSpecifications(
      cores: (json['cores'] as num).toInt(),
      threads: (json['threads'] as num).toInt(),
      baseClock: (json['base_clock'] as num).toDouble(),
      boostClock: (json['boost_clock'] as num?)?.toDouble(),
      socket: json['socket'] as String,
      tdp: (json['tdp'] as num).toInt(),
      integratedGraphics: json['integrated_graphics'] as String?,
      cacheMb: (json['cache_mb'] as num?)?.toInt(),
      maxRamSpeed: (json['max_ram_speed'] as num?)?.toInt(),
      pcieLanes: (json['pcie_lanes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CPUSpecificationsToJson(CPUSpecifications instance) =>
    <String, dynamic>{
      'cores': instance.cores,
      'threads': instance.threads,
      'base_clock': instance.baseClock,
      'boost_clock': instance.boostClock,
      'socket': instance.socket,
      'tdp': instance.tdp,
      'integrated_graphics': instance.integratedGraphics,
      'cache_mb': instance.cacheMb,
      'max_ram_speed': instance.maxRamSpeed,
      'pcie_lanes': instance.pcieLanes,
    };

GPUSpecifications _$GPUSpecificationsFromJson(Map<String, dynamic> json) =>
    GPUSpecifications(
      chipset: json['chipset'] as String,
      vramGb: (json['vram_gb'] as num).toInt(),
      vramType: json['vram_type'] as String,
      baseClock: (json['base_clock'] as num).toInt(),
      boostClock: (json['boost_clock'] as num?)?.toInt(),
      lengthMm: (json['length_mm'] as num).toInt(),
      tdp: (json['tdp'] as num).toInt(),
      pcieSlots: (json['pcie_slots'] as num).toDouble(),
      recommendedPsu: (json['recommended_psu'] as num?)?.toInt(),
      connectors: (json['connectors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$GPUSpecificationsToJson(GPUSpecifications instance) =>
    <String, dynamic>{
      'chipset': instance.chipset,
      'vram_gb': instance.vramGb,
      'vram_type': instance.vramType,
      'base_clock': instance.baseClock,
      'boost_clock': instance.boostClock,
      'length_mm': instance.lengthMm,
      'tdp': instance.tdp,
      'pcie_slots': instance.pcieSlots,
      'recommended_psu': instance.recommendedPsu,
      'connectors': instance.connectors,
    };

MotherboardSpecifications _$MotherboardSpecificationsFromJson(
  Map<String, dynamic> json,
) => MotherboardSpecifications(
  socket: json['socket'] as String,
  chipset: json['chipset'] as String,
  formFactor: json['form_factor'] as String,
  ramType: json['ram_type'] as String,
  ramSlots: (json['ram_slots'] as num).toInt(),
  maxRamGb: (json['max_ram_gb'] as num).toInt(),
  maxRamSpeed: (json['max_ram_speed'] as num).toInt(),
  m2Slots: (json['m2_slots'] as num?)?.toInt(),
  sataPorts: (json['sata_ports'] as num?)?.toInt(),
  pcieX16Slots: (json['pcie_x16_slots'] as num?)?.toInt(),
  usbPorts: (json['usb_ports'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toInt()),
  ),
);

Map<String, dynamic> _$MotherboardSpecificationsToJson(
  MotherboardSpecifications instance,
) => <String, dynamic>{
  'socket': instance.socket,
  'chipset': instance.chipset,
  'form_factor': instance.formFactor,
  'ram_type': instance.ramType,
  'ram_slots': instance.ramSlots,
  'max_ram_gb': instance.maxRamGb,
  'max_ram_speed': instance.maxRamSpeed,
  'm2_slots': instance.m2Slots,
  'sata_ports': instance.sataPorts,
  'pcie_x16_slots': instance.pcieX16Slots,
  'usb_ports': instance.usbPorts,
};

RAMSpecifications _$RAMSpecificationsFromJson(Map<String, dynamic> json) =>
    RAMSpecifications(
      type: json['type'] as String,
      speedMhz: (json['speed_mhz'] as num).toInt(),
      capacityGb: (json['capacity_gb'] as num).toInt(),
      modules: (json['modules'] as num).toInt(),
      cas: json['cas'] as String?,
      voltage: json['voltage'] as String?,
      rgb: json['rgb'] as bool?,
    );

Map<String, dynamic> _$RAMSpecificationsToJson(RAMSpecifications instance) =>
    <String, dynamic>{
      'type': instance.type,
      'speed_mhz': instance.speedMhz,
      'capacity_gb': instance.capacityGb,
      'modules': instance.modules,
      'cas': instance.cas,
      'voltage': instance.voltage,
      'rgb': instance.rgb,
    };

StorageSpecifications _$StorageSpecificationsFromJson(
  Map<String, dynamic> json,
) => StorageSpecifications(
  type: json['type'] as String,
  capacityGb: (json['capacity_gb'] as num).toInt(),
  interface: json['interface'] as String?,
  formFactor: json['form_factor'] as String?,
  readSpeed: (json['read_speed'] as num?)?.toInt(),
  writeSpeed: (json['write_speed'] as num?)?.toInt(),
  cache: json['cache'] as String?,
);

Map<String, dynamic> _$StorageSpecificationsToJson(
  StorageSpecifications instance,
) => <String, dynamic>{
  'type': instance.type,
  'capacity_gb': instance.capacityGb,
  'interface': instance.interface,
  'form_factor': instance.formFactor,
  'read_speed': instance.readSpeed,
  'write_speed': instance.writeSpeed,
  'cache': instance.cache,
};

PSUSpecifications _$PSUSpecificationsFromJson(Map<String, dynamic> json) =>
    PSUSpecifications(
      wattage: (json['wattage'] as num).toInt(),
      efficiency: json['efficiency'] as String,
      modular: json['modular'] as String,
      formFactor: json['form_factor'] as String?,
      connectors: (json['connectors'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    );

Map<String, dynamic> _$PSUSpecificationsToJson(PSUSpecifications instance) =>
    <String, dynamic>{
      'wattage': instance.wattage,
      'efficiency': instance.efficiency,
      'modular': instance.modular,
      'form_factor': instance.formFactor,
      'connectors': instance.connectors,
    };

CaseSpecifications _$CaseSpecificationsFromJson(Map<String, dynamic> json) =>
    CaseSpecifications(
      formFactor: (json['form_factor'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      maxGpuLength: (json['max_gpu_length'] as num?)?.toInt(),
      maxCpuCoolerHeight: (json['max_cpu_cooler_height'] as num?)?.toInt(),
      driveBays: (json['drive_bays'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      fanSlots: (json['fan_slots'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CaseSpecificationsToJson(CaseSpecifications instance) =>
    <String, dynamic>{
      'form_factor': instance.formFactor,
      'max_gpu_length': instance.maxGpuLength,
      'max_cpu_cooler_height': instance.maxCpuCoolerHeight,
      'drive_bays': instance.driveBays,
      'fan_slots': instance.fanSlots,
    };
