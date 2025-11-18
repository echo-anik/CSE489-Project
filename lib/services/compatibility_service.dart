import '../models/component_model.dart';
import '../models/compatibility_result.dart';

class CompatibilityService {
  // Main compatibility check method
  CompatibilityResult checkBuildCompatibility(Map<String, ComponentModel> components) {
    final errors = <CompatibilityIssue>[];
    final warnings = <CompatibilityIssue>[];

    // Check socket compatibility (CPU + Motherboard)
    _checkSocketCompatibility(components, errors);

    // Check RAM compatibility
    _checkRamCompatibility(components, errors, warnings);

    // Check power supply compatibility
    _checkPowerCompatibility(components, errors, warnings);

    // Check form factor compatibility (Motherboard + Case)
    _checkFormFactorCompatibility(components, errors);

    // Check clearance compatibility (GPU + Case)
    _checkClearanceCompatibility(components, errors, warnings);

    // Calculate compatibility score
    final score = _calculateCompatibilityScore(errors, warnings);

    return CompatibilityResult(
      isCompatible: errors.isEmpty,
      errors: errors,
      warnings: warnings,
      compatibilityScore: score,
    );
  }

  // Socket compatibility check
  void _checkSocketCompatibility(
    Map<String, ComponentModel> components,
    List<CompatibilityIssue> errors,
  ) {
    final cpu = components['cpu'];
    final motherboard = components['motherboard'];

    if (cpu == null || motherboard == null) return;

    final cpuSocket = cpu.socketType;
    final motherboardSocket = motherboard.socketType;

    if (cpuSocket != null && motherboardSocket != null && cpuSocket != motherboardSocket) {
      errors.add(CompatibilityIssue(
        category: 'socket',
        message: 'CPU socket ($cpuSocket) does not match motherboard socket ($motherboardSocket)',
        severity: IssueSeverity.error,
        affectedComponents: ['cpu', 'motherboard'],
      ));
    }
  }

  // RAM compatibility check
  void _checkRamCompatibility(
    Map<String, ComponentModel> components,
    List<CompatibilityIssue> errors,
    List<CompatibilityIssue> warnings,
  ) {
    final ram = components['ram'];
    final motherboard = components['motherboard'];

    if (ram == null || motherboard == null) return;

    final ramType = ram.ramType;
    final motherboardRamType = motherboard.ramType;

    // Check RAM type compatibility
    if (ramType != null && motherboardRamType != null && ramType != motherboardRamType) {
      errors.add(CompatibilityIssue(
        category: 'ram',
        message: 'RAM type ($ramType) does not match motherboard RAM type ($motherboardRamType)',
        severity: IssueSeverity.error,
        affectedComponents: ['ram', 'motherboard'],
      ));
    }

    // Check RAM speed warning
    final ramSpecs = ram.ramSpecs;
    final motherboardSpecs = motherboard.motherboardSpecs;

    if (ramSpecs != null && motherboardSpecs != null) {
      final ramSpeed = ramSpecs.speedMhz;
      final maxRamSpeed = motherboardSpecs.maxRamSpeed;

      if (ramSpeed > maxRamSpeed) {
        warnings.add(CompatibilityIssue(
          category: 'ram',
          message: 'RAM speed (${ramSpeed}MHz) exceeds motherboard maximum (${maxRamSpeed}MHz). RAM will run at ${maxRamSpeed}MHz',
          severity: IssueSeverity.warning,
          affectedComponents: ['ram', 'motherboard'],
        ));
      }
    }
  }

  // Power supply compatibility check
  void _checkPowerCompatibility(
    Map<String, ComponentModel> components,
    List<CompatibilityIssue> errors,
    List<CompatibilityIssue> warnings,
  ) {
    final psu = components['psu'];
    if (psu == null) return;

    // Calculate total TDP
    int totalTdp = 0;
    components.forEach((category, component) {
      if (component.tdp != null) {
        totalTdp += component.tdp!;
      }
    });

    final psuSpecs = psu.psuSpecs;
    if (psuSpecs == null) return;

    final psuWattage = psuSpecs.wattage;
    
    // Recommended wattage with 20% headroom
    final recommendedWattage = (totalTdp * 1.2).round();

    if (psuWattage < totalTdp) {
      errors.add(CompatibilityIssue(
        category: 'power',
        message: 'PSU wattage (${psuWattage}W) is insufficient for total TDP (${totalTdp}W). Recommended: ${recommendedWattage}W',
        severity: IssueSeverity.error,
        affectedComponents: ['psu'],
      ));
    } else if (psuWattage < recommendedWattage) {
      warnings.add(CompatibilityIssue(
        category: 'power',
        message: 'PSU wattage (${psuWattage}W) has insufficient headroom. Recommended: ${recommendedWattage}W for 20% headroom',
        severity: IssueSeverity.warning,
        affectedComponents: ['psu'],
      ));
    }
  }

  // Form factor compatibility check
  void _checkFormFactorCompatibility(
    Map<String, ComponentModel> components,
    List<CompatibilityIssue> errors,
  ) {
    final motherboard = components['motherboard'];
    final pcCase = components['case'];

    if (motherboard == null || pcCase == null) return;

    final motherboardFormFactor = motherboard.formFactor;
    final caseSpecs = pcCase.caseSpecs;

    if (motherboardFormFactor != null && caseSpecs != null) {
      final supportedFormFactors = caseSpecs.formFactor;

      if (!supportedFormFactors.contains(motherboardFormFactor)) {
        errors.add(CompatibilityIssue(
          category: 'form_factor',
          message: 'Motherboard form factor ($motherboardFormFactor) is not supported by case (supports: ${supportedFormFactors.join(', ')})',
          severity: IssueSeverity.error,
          affectedComponents: ['motherboard', 'case'],
        ));
      }
    }
  }

  // Clearance compatibility check
  void _checkClearanceCompatibility(
    Map<String, ComponentModel> components,
    List<CompatibilityIssue> errors,
    List<CompatibilityIssue> warnings,
  ) {
    final gpu = components['gpu'];
    final pcCase = components['case'];

    if (gpu == null || pcCase == null) return;

    final caseSpecs = pcCase.caseSpecs;
    if (caseSpecs == null) return;

    // Check GPU clearance
    final gpuLength = gpu.lengthMm;
    final maxGpuLength = caseSpecs.maxGpuLength;

    if (gpuLength != null && maxGpuLength != null && gpuLength > maxGpuLength) {
      errors.add(CompatibilityIssue(
        category: 'clearance',
        message: 'GPU length (${gpuLength}mm) exceeds case maximum (${maxGpuLength}mm)',
        severity: IssueSeverity.error,
        affectedComponents: ['gpu', 'case'],
      ));
    }

    // Check CPU cooler clearance (if cooler exists)
    // Note: This would require a CPU Cooler category which we don't have yet
    // Placeholder for future implementation
  }

  // Calculate compatibility score
  int _calculateCompatibilityScore(
    List<CompatibilityIssue> errors,
    List<CompatibilityIssue> warnings,
  ) {
    if (errors.isEmpty && warnings.isEmpty) return 100;
    
    int score = 100;
    
    // Deduct 20 points per error
    score -= errors.length * 20;
    
    // Deduct 5 points per warning
    score -= warnings.length * 5;
    
    return score.clamp(0, 100);
  }

  // Calculate performance scores
  PerformanceScores calculatePerformanceScores(Map<String, ComponentModel> components) {
    final cpu = components['cpu'];
    final gpu = components['gpu'];
    final ram = components['ram'];
    final storage = components['storage'];

    // Get performance tier values (High-End: 10, Mid-Range: 7, Budget: 4, Entry-Level: 1)
    int getCpuScore() {
      if (cpu == null) return 0;
      return _getPerformanceTierValue(cpu.performanceTier);
    }

    int getGpuScore() {
      if (gpu == null) return 0;
      return _getPerformanceTierValue(gpu.performanceTier);
    }

    int getRamScore() {
      if (ram == null) return 0;
      final ramSpecs = ram.ramSpecs;
      if (ramSpecs == null) return 5;
      
      // Score based on capacity and speed
      int capacityScore = (ramSpecs.capacityGb / 4).clamp(0, 10).round();
      int speedScore = ((ramSpecs.speedMhz - 2400) / 200).clamp(0, 10).round();
      return ((capacityScore + speedScore) / 2).round();
    }

    int getStorageScore() {
      if (storage == null) return 0;
      final storageSpecs = storage.storageSpecs;
      if (storageSpecs == null) return 5;
      
      // SSDs get higher scores
      if (storageSpecs.type.toLowerCase().contains('ssd')) {
        return storageSpecs.type.toLowerCase().contains('nvme') ? 10 : 8;
      }
      return 4; // HDD
    }

    // Gaming Score: GPU 50%, CPU 30%, RAM 10%, Storage 10%
    final gamingScore = (
      getGpuScore() * 0.5 +
      getCpuScore() * 0.3 +
      getRamScore() * 0.1 +
      getStorageScore() * 0.1
    ).round() * 10; // Scale to 0-100

    // Productivity Score: CPU 40%, RAM 30%, GPU 20%, Storage 10%
    final productivityScore = (
      getCpuScore() * 0.4 +
      getRamScore() * 0.3 +
      getGpuScore() * 0.2 +
      getStorageScore() * 0.1
    ).round() * 10; // Scale to 0-100

    return PerformanceScores(
      gamingScore: gamingScore.clamp(0, 100),
      productivityScore: productivityScore.clamp(0, 100),
    );
  }

  int _getPerformanceTierValue(String? tier) {
    if (tier == null) return 5;
    
    switch (tier.toLowerCase()) {
      case 'high-end':
      case 'flagship':
        return 10;
      case 'mid-range':
      case 'performance':
        return 7;
      case 'budget':
      case 'mainstream':
        return 4;
      case 'entry-level':
      case 'basic':
        return 1;
      default:
        return 5;
    }
  }

  // Calculate bottleneck analysis
  BottleneckAnalysis analyzeBottlenecks(Map<String, ComponentModel> components) {
    final cpu = components['cpu'];
    final gpu = components['gpu'];
    final ram = components['ram'];

    if (cpu == null || gpu == null) {
      return BottleneckAnalysis(
        hasBottleneck: false,
        bottleneckComponent: null,
        bottleneckPercentage: 0,
        recommendation: null,
      );
    }

    final cpuScore = _getPerformanceTierValue(cpu.performanceTier);
    final gpuScore = _getPerformanceTierValue(gpu.performanceTier);

    final diff = (cpuScore - gpuScore).abs();
    
    if (diff >= 3) {
      final isGpuBottleneck = gpuScore < cpuScore;
      final bottleneckPercentage = ((diff / 10) * 100).round();

      return BottleneckAnalysis(
        hasBottleneck: true,
        bottleneckComponent: isGpuBottleneck ? 'gpu' : 'cpu',
        bottleneckPercentage: bottleneckPercentage,
        recommendation: isGpuBottleneck
            ? 'Consider upgrading your GPU to match CPU performance'
            : 'Consider upgrading your CPU to match GPU performance',
      );
    }

    // Check RAM bottleneck
    if (ram != null) {
      final ramSpecs = ram.ramSpecs;
      if (ramSpecs != null && ramSpecs.capacityGb < 16 && cpuScore >= 7) {
        return BottleneckAnalysis(
          hasBottleneck: true,
          bottleneckComponent: 'ram',
          bottleneckPercentage: 20,
          recommendation: 'Consider upgrading to 16GB+ RAM for better performance',
        );
      }
    }

    return BottleneckAnalysis(
      hasBottleneck: false,
      bottleneckComponent: null,
      bottleneckPercentage: 0,
      recommendation: null,
    );
  }
}

class PerformanceScores {
  final int gamingScore;
  final int productivityScore;

  PerformanceScores({
    required this.gamingScore,
    required this.productivityScore,
  });
}

class BottleneckAnalysis {
  final bool hasBottleneck;
  final String? bottleneckComponent;
  final int bottleneckPercentage;
  final String? recommendation;

  BottleneckAnalysis({
    required this.hasBottleneck,
    this.bottleneckComponent,
    required this.bottleneckPercentage,
    this.recommendation,
  });
}
