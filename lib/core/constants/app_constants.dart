// Component Categories
const List<String> componentCategories = [
  'cpu',
  'gpu',
  'motherboard',
  'ram',
  'storage',
  'psu',
  'case',
];

const Map<String, String> componentCategoryNames = {
  'cpu': 'CPU',
  'gpu': 'GPU',
  'motherboard': 'Motherboard',
  'ram': 'RAM',
  'storage': 'Storage',
  'psu': 'PSU',
  'case': 'Case',
};

// Performance Tiers
const List<String> performanceTiers = [
  'High-End',
  'Mid-Range',
  'Budget',
  'Entry-Level',
];

// Socket Types
const List<String> cpuSockets = [
  'AM5',
  'AM4',
  'LGA1700',
  'LGA1200',
  'sTRX4',
];

// RAM Types
const List<String> ramTypes = [
  'DDR5',
  'DDR4',
  'DDR3',
];

// Form Factors
const List<String> motherboardFormFactors = [
  'ATX',
  'Micro ATX',
  'Mini ITX',
  'E-ATX',
];

const List<String> caseFormFactors = [
  'Full Tower',
  'Mid Tower',
  'Mini Tower',
  'Small Form Factor',
];

// PSU Efficiency Ratings
const List<String> psuEfficiencyRatings = [
  '80+ Titanium',
  '80+ Platinum',
  '80+ Gold',
  '80+ Silver',
  '80+ Bronze',
  '80+',
];

// PSU Modularity
const List<String> psuModularity = [
  'Full Modular',
  'Semi Modular',
  'Non Modular',
];

// Storage Types
const List<String> storageTypes = [
  'NVMe SSD',
  'SATA SSD',
  'M.2 SSD',
  'HDD',
];

// Brands
const Map<String, List<String>> componentBrands = {
  'cpu': ['AMD', 'Intel'],
  'gpu': ['NVIDIA', 'AMD', 'Intel'],
  'motherboard': ['ASUS', 'MSI', 'Gigabyte', 'ASRock', 'EVGA'],
  'ram': ['Corsair', 'G.Skill', 'Kingston', 'Crucial', 'TeamGroup'],
  'storage': ['Samsung', 'WD', 'Seagate', 'Crucial', 'Kingston'],
  'psu': ['Corsair', 'EVGA', 'Seasonic', 'be quiet!', 'Thermaltake'],
  'case': ['NZXT', 'Corsair', 'Fractal Design', 'Lian Li', 'Cooler Master'],
};

// Database Constants
const String databaseName = 'pc_builder.db';
const int databaseVersion = 1;

// Sync Constants
const int syncBatchSize = 50;
const Duration syncInterval = Duration(minutes: 15);
const int maxSyncRetries = 3;

// Price Constants
const Duration priceValidityDuration = Duration(hours: 24);
const int maxPricesPerComponent = 10;

// Search Constants
const int searchDebounceMilliseconds = 300;
const int searchMinCharacters = 2;

// UI Constants
const double defaultPadding = 16.0;
const double defaultBorderRadius = 12.0;
const double cardElevation = 2.0;

// Animation Durations
const Duration shortAnimationDuration = Duration(milliseconds: 200);
const Duration mediumAnimationDuration = Duration(milliseconds: 300);
const Duration longAnimationDuration = Duration(milliseconds: 500);

// Image Constants
const String placeholderImageUrl = 'https://via.placeholder.com/150';
const int imageCacheMaxAge = 7; // days
const int imageMemoryCacheSize = 100; // MB

// Error Messages
const String errorGeneric = 'An error occurred. Please try again.';
const String errorNetwork = 'Network error. Please check your connection.';
const String errorAuth = 'Authentication failed. Please sign in again.';
const String errorNotFound = 'Item not found.';
const String errorPermission = 'Permission denied.';

// Success Messages
const String successSaved = 'Saved successfully';
const String successDeleted = 'Deleted successfully';
const String successUpdated = 'Updated successfully';
const String successShared = 'Shared successfully';

// Validation Constants
const int minPasswordLength = 6;
const int maxBuildNameLength = 50;
const int maxComponentNameLength = 100;

// Sharing Constants
const String shareUrlScheme = 'pcbuilder';
const String shareDomain = 'pcbuilder.app';
