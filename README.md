# PC Builder Mobile App

A comprehensive Flutter mobile application for building custom PCs with real-time compatibility checking, performance scoring, price comparison, and build sharing.

## Features

### ✅ Implemented

1. **Component Browsing**

   - Browse components by 7 categories (CPU, GPU, Motherboard, RAM, Storage, PSU, Case)
   - Search and filter by brand, price, performance tier
   - Detailed component specifications
   - Component images with caching

2. **Build Configurator**

   - Interactive component selection
   - Real-time compatibility validation
   - Performance scoring (Gaming, Productivity)
   - Automatic price and TDP calculation
   - Compatibility warnings and errors

3. **Saved Builds**

   - Save and manage multiple builds
   - Template builds for quick start
   - Build comparison
   - Performance metrics

4. **Authentication**

   - Email/password authentication via Firebase
   - Secure local storage
   - Profile management

5. **Offline-First Architecture**

   - SQLite local database
   - Automatic sync with Firestore
   - Works without internet connection

6. **Backend API**
   - Express.js REST API
   - PCPartPicker web scraping
   - Price tracking from multiple retailers

### 🚧 Pending Implementation

1. **Firebase Configuration** - Add Firebase config files
2. **Database Integration** - Connect UI to database operations
3. **Background Sync** - Implement workmanager for background sync
4. **Build Sharing** - Share via link, text, or image
5. **Price Comparison** - Live price updates from retailers

## Tech Stack

### Frontend (Flutter)

- **Framework**: Flutter 3.38.1 / Dart 3.10.0
- **State Management**: flutter_bloc 8.1.6
- **Navigation**: go_router 14.8.1
- **Local Database**: sqflite 2.4.2
- **Firebase**: firebase_auth 5.7.0, cloud_firestore 5.6.12
- **Networking**: dio 5.9.0
- **Image Caching**: cached_network_image 3.4.1

### Backend (Node.js)

- **Runtime**: Node.js 20.19.5 LTS
- **Framework**: Express 4.21.2
- **Web Scraping**: Cheerio 1.0.0, Axios 1.7.9
- **Authentication**: Firebase Admin 13.0.1

## Project Structure

```
lib/
├── core/
│   ├── constants/          # App-wide constants
│   ├── database/           # SQLite database layer
│   ├── navigation/         # Bottom navigation
│   ├── routes/             # Go Router configuration
│   └── theme/              # App theme (light/dark)
├── models/                 # Data models with json_serializable
├── repositories/           # Data repositories
├── services/               # Business logic services
└── features/
    ├── auth/               # Authentication (login, register)
    ├── components/         # Component browsing
    ├── build_configurator/ # Build configuration
    ├── saved_builds/       # Build management
    └── profile/            # User profile
```

## Getting Started

### Prerequisites

- Flutter SDK 3.38.1+
- Dart 3.10.0+
- Node.js 20+
- Firebase project
- Android Studio / VS Code

### Installation

1. **Clone the repository**

   ```bash
   cd /home/ub41201/final/489_Project
   ```

2. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization code**

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Configure Firebase** (Required)

   - Create a Firebase project at https://console.firebase.google.com
   - Enable Authentication (Email/Password)
   - Enable Cloud Firestore
   - Enable Firebase Storage

   For Android:

   - Download `google-services.json`
   - Place in `android/app/`

   For iOS:

   - Download `GoogleService-Info.plist`
   - Place in `ios/Runner/`

5. **Install backend dependencies**

   ```bash
   cd backend
   npm install
   ```

6. **Configure backend environment**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

### Running the App

**Flutter App:**

```bash
flutter run
```

**Backend Server:**

```bash
cd backend
npm start
```

## Database Schema

### Tables

- **users** - User accounts and profiles
- **components** - PC components with specifications
- **builds** - User builds and templates
- **build_components** - Components in builds (many-to-many)
- **prices** - Component prices from retailers
- **sync_queue** - Offline sync queue

See `database_schema.md` for detailed schema documentation.

## Compatibility Rules

### Critical Errors (Red)

- CPU socket mismatch with motherboard
- RAM type incompatibility
- Insufficient PSU wattage
- GPU too long for case
- Motherboard form factor not supported by case

### Warnings (Yellow)

- Insufficient PSU headroom (< 20%)
- RAM speed exceeds motherboard maximum
- CPU cooler height exceeds case clearance

## Performance Scoring

**Gaming Score** = GPU × 0.5 + CPU × 0.3 + RAM × 0.1 + Storage × 0.1

**Productivity Score** = CPU × 0.4 + RAM × 0.3 + GPU × 0.2 + Storage × 0.1

Performance Tiers: High-End (80-100), Mid-Range (60-79), Budget (40-59), Entry-Level (0-39)

## API Endpoints

### Components

- `GET /api/components` - List components with filters
- `GET /api/components/:id` - Get component details
- `POST /api/components` - Create component

### Prices

- `GET /api/prices/component/:id` - Get prices for component
- `GET /api/prices/lowest/:id` - Get lowest price

### Scraping

- `POST /api/scrape/pcpartpicker` - Initiate scraping
- `GET /api/scrape/status/:jobId` - Check scraping status

## Development

### Code Generation

After modifying model files:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Analysis

```bash
flutter analyze
```

### Testing

```bash
flutter test
```

### Backend Testing

```bash
cd backend
npm test  # (when tests are implemented)
```

## Architecture

### Offline-First

- All data stored in SQLite first
- Background sync to Firestore
- Sync queue tracks pending operations
- Last-write-wins conflict resolution

### Clean Architecture

- **Models**: Data structures
- **Repositories**: Data access layer
- **Services**: Business logic
- **BLoC**: State management
- **UI**: Presentation layer

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run `flutter analyze` and fix issues
5. Submit a pull request

## Known Issues

- Firebase configuration files not included (add manually)
- Some deprecated methods used (Flutter 3.x API changes)
- Scraping may be blocked by PCPartPicker (use delays)
- Background sync not yet implemented

## Future Enhancements

- [ ] Build comparison side-by-side
- [ ] Price history charts
- [ ] Component reviews and ratings
- [ ] Build templates marketplace
- [ ] AR case visualization
- [ ] Bottleneck calculator
- [ ] Overclocking recommendations

## License

MIT License - See LICENSE file

## Support

For issues and questions:

- Open an issue on GitHub
- Check documentation in `/docs`
- Review database schema in `database_schema.md`

---

**Last Updated**: November 2025  
**Version**: 1.0.0  
**Status**: Core features complete, Firebase configuration pending
