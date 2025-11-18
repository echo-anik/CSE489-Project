# Flutter PC Builder App - Project Specification

## Project Overview

A cross-platform Flutter mobile application for creating, validating, and managing custom PC configurations with real-time compatibility checking, PCPartPicker data integration, local retailer price scraping, and full offline support.

---

## Milestone 1: Wireframe and Schema Diagrams

**Priority: HIGHEST - Must complete first**

### Deliverables

1. **Wireframe Diagrams**: All app screens with user flow navigation

   - Splash screen
   - Authentication screens (login/register)
   - Component browsing by category
   - Component detail view
   - Build configurator
   - Saved builds list
   - Build templates
   - Component comparison
   - Build sharing/export
   - Settings/profile

2. **Database Schema Diagram**: Complete SQLite schema with relationships
   - Tables: `components`, `builds`, `build_components`, `prices`, `users`, `sync_queue`
   - Foreign keys and relationships
   - Indexes for performance
   - Field types and constraints

---

## Core Features (10 Requirements)

### 1. Component Browsing

- Browse and select PC components from **7 categories**:
  - CPU
  - GPU
  - Motherboard
  - RAM
  - Storage
  - PSU (Power Supply)
  - Case
- Display detailed specifications and images
- Cached images for offline viewing

### 2. Real-Time Compatibility Validation

- **Automatic checks** with color-coded feedback (green/yellow/red):
  - CPU-motherboard socket matching
  - RAM type compatibility (DDR4/DDR5)
  - PSU wattage requirements (TDP + 20% safety margin)
  - Physical clearances (GPU length, CPU cooler height)
  - Motherboard form factor vs case compatibility
- Works **completely offline** using local component specs

### 3. Build Management with Cloud Sync

- Save multiple PC build configurations to user account
- **Firebase Firestore** synchronization for cross-device access
- Manage, edit, rename, and delete saved builds
- **Offline-first**: All operations work without internet

### 4. Build Templates

- Pre-configured builds optimized for different use cases:
  - Budget Gaming
  - High-End Gaming
  - Workstation
  - Office PC
- All components customizable after selection

### 5. Performance Scores

- View estimated performance metrics:
  - Gaming capability rating
  - Productivity score
  - Bottleneck analysis with recommendations
- Calculated **offline** using component specifications

### 6. Power Consumption Calculator

- Calculate total build power consumption
- Automatic PSU recommendation based on:
  - Component TDP values
  - 20% safety margin
- Display wattage breakdown by component

### 7. Build Sharing and Export

- Share complete configurations via:
  - Shareable link (Firebase Dynamic Links)
  - Text export with full specifications
  - Downloadable image with component list
- Include compatibility report in exports

### 8. Search and Filter Components

- Advanced filtering by:
  - Brand
  - Specifications (cores, clock speed, capacity)
  - Price range
  - Generation
  - Performance tier
- Debounced search for performance
- Works offline on local database

### 9. User Authentication

- Email/password authentication via **Firebase Auth**
- Personalized build management
- Cross-device access to saved configurations
- Offline authentication bypass with cached credentials

### 10. Component Comparison

- Side-by-side comparison view
- Display specification differences in table format
- Compare up to 3-4 components simultaneously
- Help choose between similar components

---

## Additional Feature: Price Comparison

### Local Retailer Price Scraping

- Compare prices from local retailer websites
- **No APIs available** - use web scraping
- Backend scraper with **Puppeteer/Cheerio**
- Cache prices in SQLite with timestamps
- Display stale data warning when offline
- Show retailer names with clickable links
- **Note**: This is a university project, scraping is acceptable

---

## Technical Architecture

### Frontend: Flutter

- **State Management**: BLoC pattern
- **Navigation**: go_router
- **Architecture**: Feature-based clean architecture

### Backend: Node.js + Express

- REST API endpoints
- Price scraping service (Puppeteer/Cheerio)
- PCPartPicker data scraper
- Compatibility validation logic

### Database: Hybrid Approach

- **Local**: SQLite with sqflite package
  - Offline-first data access
  - Cache all components and builds
  - Sync queue for pending operations
- **Cloud**: Firebase Firestore
  - User data synchronization
  - Build backup and cross-device sync

### Authentication: Firebase Auth

- Email/password authentication
- Token storage with flutter_secure_storage
- Offline authentication support

### Data Source: PCPartPicker

- Backend scraper fetches component data
- Specifications, images, categories
- Populate local SQLite database
- Periodic background sync

---

## Key Technical Requirements

### Offline Support (MANDATORY)

- App must work **completely offline**
- All core features accessible without internet:
  - Browse components (cached)
  - Create/edit builds
  - Compatibility validation
  - Performance calculations
  - View saved builds
- Sync operations queued when offline
- Automatic sync when connection restored

### Local Database Schema

Tables required:

1. **components**: id, category, name, brand, specs (JSON), image_url, tdp, price, last_synced
2. **builds**: id, user_id, name, created_at, updated_at, is_template, performance_score
3. **build_components**: build_id, component_id, category
4. **prices**: component_id, retailer, price, url, scraped_at
5. **users**: id, email, firebase_uid, created_at
6. **sync_queue**: id, operation, table_name, record_id, data (JSON), created_at

### Caching Strategy

- **Component images**: cached_network_image with disk cache
- **Component data**: SQLite cache-first, API fallback
- **Prices**: 24-hour cache, show timestamp
- **Builds**: Local SQLite primary, Firestore backup

### Data Sync Strategy

- **Two-way synchronization** between SQLite and Firestore
- Conflict resolution: Last-write-wins based on timestamps
- Sync queue for offline operations
- Background sync with workmanager package
- Manual sync trigger option

---

## Project Structure

lib/
├── core/
│ ├── database/
│ │ └── database_helper.dart # SQLite setup and migrations
│ ├── network/
│ │ └── api_client.dart # Dio configuration
│ └── utils/
├── models/
│ ├── component.dart
│ ├── build.dart
│ ├── compatibility_result.dart
│ └── price.dart
├── repositories/
│ ├── component_repository.dart # Cache-first data access
│ ├── build_repository.dart
│ └── price_repository.dart
├── services/
│ ├── sync_service.dart # Background sync
│ ├── compatibility_service.dart # Offline validation
│ ├── performance_analyzer.dart # Score calculations
│ └── auth_service.dart
├── features/
│ ├── auth/
│ ├── components/
│ │ ├── screens/
│ │ ├── widgets/
│ │ └── bloc/
│ ├── build_configurator/
│ ├── saved_builds/
│ ├── comparison/
│ └── sharing/
└── main.dart

Backend:
backend/
├── routes/
│ ├── auth.js
│ ├── components.js
│ ├── builds.js
│ └── prices.js
├── services/
│ ├── pcPartPickerScraper.js # Scrape component data
│ ├── retailerScraper.js # Scrape local prices
│ └── compatibilityChecker.js
├── models/
└── server.js

---

## Key Flutter Packages

### Essential

- `flutter_bloc` - State management
- `sqflite` - Local database
- `dio` - HTTP client
- `firebase_auth` - Authentication
- `cloud_firestore` - Cloud database
- `flutter_secure_storage` - Token storage

### Features

- `cached_network_image` - Image caching
- `go_router` - Navigation
- `workmanager` - Background sync
- `share_plus` - Sharing functionality
- `url_launcher` - Open retailer links
- `screenshot` - Generate build images
- `fl_chart` - Performance graphs
- `json_serializable` - JSON parsing

### Development

- `connectivity_plus` - Network detection
- `path_provider` - File paths
- `intl` - Date formatting

---

## Component Categories and Required Specs

### CPU

- Socket type (LGA1700, AM5, etc.)
- Cores/Threads
- Base/Boost clock
- TDP
- Integrated graphics (yes/no)
- Generation

### GPU

- Chipset
- VRAM amount and type
- Length (mm)
- TDP
- Power connectors
- Performance tier

### Motherboard

- Socket type
- Chipset
- RAM type (DDR4/DDR5)
- RAM slots
- Max RAM capacity
- Form factor (ATX, mATX, Mini-ITX)
- PCIe slots

### RAM

- Type (DDR4/DDR5)
- Capacity
- Speed (MHz)
- Latency (CL)
- Kit configuration (2x8GB, etc.)

### Storage

- Type (SSD/HDD)
- Interface (NVMe, SATA)
- Capacity
- Read/Write speeds

### PSU

- Wattage
- Efficiency rating (80+ Bronze, Gold, etc.)
- Modular/Non-modular
- Form factor (ATX, SFX)

### Case

- Form factor support
- Max GPU length
- Max CPU cooler height
- PSU form factor

---

## Compatibility Rules

### Critical Validations (Red - Incompatible)

1. CPU socket ≠ Motherboard socket
2. RAM type ≠ Motherboard RAM type
3. Total TDP > PSU wattage × 0.8
4. GPU length > Case max GPU length
5. Motherboard form factor > Case supported size

### Warnings (Yellow - Caution)

1. PSU wattage < (Total TDP × 1.2)
2. RAM speed > Motherboard max speed
3. CPU cooler height near case limit (within 5mm)
4. Only using 1 RAM stick (performance loss)

### Good (Green - Compatible)

- All checks pass
- Adequate headroom on PSU
- All components fit comfortably

---

## Price Scraping Details

### Target Local Retailers

- **To be determined based on location**
- Recommend starting with 2-3 major retailers
- Need to identify HTML structure for each

### Scraping Strategy

- Backend service with rate limiting
- 5-second delays between requests
- 24-hour price cache
- Store: retailer name, price, URL, timestamp
- Error handling for changed website structure

### Privacy Note

- For educational/university project purposes only
- Implement respectful scraping practices
- Cache aggressively to minimize requests

---

## Further Considerations - DECISIONS MADE

### 1. Backend Hosting and Scraping

**Decision**: Node.js backend on Railway/Render with node-cron for scheduled scraping

### 2. Component Database Initialization

**Decision**: Scrape most info from PCPartPicker, seed initial database via backend

### 3. Offline Functionality

**Decision**: MANDATORY - Full offline support with SQLite + Firestore sync

### 4. Image Storage

**Decision**: Cache external image URLs with cached_network_image package

---

## Open Questions for Further Clarification

### 1. PCPartPicker Scraping Rate Limits

- **Option A**: 5-second delays with 24-hour cache
- **Option B**: Weekly full sync with daily price updates
- **Option C**: User-triggered manual sync only

### 2. Local Retailer Identification

- Which specific local retailers should be targeted?
- Need website URLs and example product pages

### 3. Sync Conflict Resolution

- **Option A**: Timestamp-based last-write-wins
- **Option B**: Create duplicate builds with conflict suffix
- **Option C**: Merge non-conflicting fields automatically

### 4. Component Data Refresh Frequency

- **Option A**: Daily automated sync
- **Option B**: Weekly sync with manual trigger
- **Option C**: On-demand when user requests refresh

---

## Development Phases

### Phase 1: Milestone 1 (CURRENT PRIORITY)

- Create wireframe diagrams (all screens)
- Design database schema diagram
- Document user flows

### Phase 2: Foundation

- Initialize Flutter project
- Set up Node.js backend
- Implement Firebase Auth
- Create SQLite schema

### Phase 3: Core Features

- Component browsing
- Build configurator
- Compatibility validation
- Save/load builds

### Phase 4: Advanced Features

- Price scraping and comparison
- Performance analysis
- Build templates
- Component comparison

### Phase 5: Sharing and Polish

- Build sharing
- Export functionality
- UI/UX refinements
- Testing

---

## Success Criteria

### Functional

- ✅ All 10 core features implemented
- ✅ Works completely offline
- ✅ Real-time compatibility validation
- ✅ Price comparison from local retailers
- ✅ Cross-device sync

### Technical

- ✅ Clean architecture
- ✅ Proper error handling
- ✅ Efficient caching
- ✅ Smooth performance
- ✅ Responsive UI

### User Experience

- ✅ Intuitive navigation
- ✅ Clear compatibility feedback
- ✅ Fast component browsing
- ✅ Reliable offline operation
- ✅ Easy build sharing

---

## Notes

- This is a **university project**
- Web scraping without API is acceptable for educational purposes
- Focus on functionality over visual polish
- Prioritize offline capability as core requirement
- Start with Milestone 1 deliverables before coding
