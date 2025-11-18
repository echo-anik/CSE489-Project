# PC Builder Backend API

Express.js backend server for the PC Builder mobile application. Handles component data scraping from PCPartPicker, price tracking, and authentication.

## Features

- **Component Data Scraping**: Automated scraping of PC components from PCPartPicker
- **RESTful API**: Endpoints for components, prices, and user authentication
- **Firebase Authentication**: Secure user authentication with Firebase Admin SDK
- **Rate Limiting**: Respectful scraping with configurable delays
- **Error Handling**: Comprehensive error handling and logging

## Prerequisites

- Node.js 18+ (recommended 20 LTS)
- npm or yarn
- Firebase project (for authentication)

## Installation

1. Install dependencies:

```bash
npm install
```

2. Create environment file:

```bash
cp .env.example .env
```

3. Configure environment variables in `.env`:

   - `PORT`: Server port (default: 3000)
   - `FIREBASE_SERVICE_ACCOUNT`: Path to Firebase service account key
   - `FIREBASE_DATABASE_URL`: Firebase database URL
   - Other configuration options

4. Add Firebase service account key:
   - Download service account key from Firebase Console
   - Place it in `backend/config/serviceAccountKey.json`

## Usage

### Development Mode

```bash
npm run dev
```

### Production Mode

```bash
npm start
```

## API Endpoints

### Health Check

```
GET /api/health
```

Returns server status and uptime.

### Components

#### Get All Components

```
GET /api/components?category=cpu&brand=AMD&minPrice=100&maxPrice=500
```

Query Parameters:

- `category`: Filter by component category (cpu, gpu, motherboard, ram, storage, psu, case)
- `brand`: Filter by brand name
- `minPrice`: Minimum price filter
- `maxPrice`: Maximum price filter

#### Get Component by ID

```
GET /api/components/:id
```

#### Create Component

```
POST /api/components
Content-Type: application/json

{
  "name": "AMD Ryzen 9 7950X",
  "category": "cpu",
  "brand": "AMD",
  ...
}
```

### Prices

#### Get Prices for Component

```
GET /api/prices/component/:componentId
```

Returns all available prices for a specific component.

#### Get Lowest Price

```
GET /api/prices/lowest/:componentId
```

Returns the lowest available price for a component.

### Scraping

#### Initiate Scraping

```
POST /api/scrape/pcpartpicker
Content-Type: application/json

{
  "category": "cpu"
}
```

Initiates scraping for specified category.

#### Check Scraping Status

```
GET /api/scrape/status/:jobId
```

Returns status of a scraping job.

### Authentication

Protected routes require Firebase authentication token in header:

```
Authorization: Bearer <firebase-id-token>
```

#### User Profile (Protected)

```
GET /api/user/profile
```

## Project Structure

```
backend/
├── config/              # Configuration files
├── middleware/          # Express middleware
├── models/              # Data models
├── routes/              # API routes
├── services/
│   └── scrapers/       # Web scraping services
├── utils/              # Utility functions
├── .env.example        # Environment variables template
├── package.json        # Dependencies
└── server.js           # Main server file
```

## Web Scraping

The backend uses Cheerio for scraping PCPartPicker. Key features:

- **Rate Limiting**: 5-second delay between requests
- **Retry Logic**: Automatic retry on failures (max 3 retries)
- **Respectful Scraping**: User-agent headers and proper delays
- **Error Handling**: Graceful handling of scraping errors

### Scraping Example

```javascript
const PCPartPickerScraper = require("./services/scrapers/pcpartpicker_scraper");

const scraper = new PCPartPickerScraper();
const cpus = await scraper.scrapeCPUs(50);
```

## Error Handling

All API endpoints return consistent error responses:

```json
{
  "error": "Error message",
  "stack": "Stack trace (development only)"
}
```

HTTP Status Codes:

- `200`: Success
- `201`: Created
- `400`: Bad Request
- `401`: Unauthorized
- `404`: Not Found
- `500`: Internal Server Error

## Security

- **Helmet**: Security headers
- **CORS**: Configurable CORS settings
- **Firebase Admin**: Secure authentication verification
- **Input Validation**: Request validation (to be implemented)

## Development

### Adding New Endpoints

1. Create route file in `routes/`
2. Implement route logic
3. Register route in `server.js`

### Adding New Scrapers

1. Create scraper file in `services/scrapers/`
2. Implement scraping logic with proper delays
3. Export scraper class

### Testing

```bash
# Run tests (when implemented)
npm test

# Check endpoint manually
curl http://localhost:3000/api/health
```

## Deployment

### Environment Variables

Ensure all production environment variables are set:

- `NODE_ENV=production`
- `PORT`: Production port
- `FIREBASE_SERVICE_ACCOUNT`: Path to service account
- Other production configurations

### Running in Production

```bash
npm start
```

Or use a process manager like PM2:

```bash
pm2 start server.js --name pcbuilder-api
```

## Notes

- **Scraping Limitations**: PCPartPicker may block excessive requests. Always use delays and respect robots.txt
- **Firebase Setup**: Requires Firebase project with Authentication enabled
- **Database**: Currently uses in-memory storage. Implement MongoDB/PostgreSQL for production
- **Rate Limiting**: Consider implementing API rate limiting for production

## License

MIT
