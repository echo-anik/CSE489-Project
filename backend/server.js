const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const compression = require('compression');
const admin = require('firebase-admin');
const dotenv = require('dotenv');

// Load environment variables
dotenv.config();

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(helmet());
app.use(cors());
app.use(compression());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Initialize Firebase Admin (if service account exists)
try {
  if (process.env.FIREBASE_SERVICE_ACCOUNT) {
    const serviceAccount = require(process.env.FIREBASE_SERVICE_ACCOUNT);
    admin.initializeApp({
      credential: admin.credential.cert(serviceAccount),
      databaseURL: process.env.FIREBASE_DATABASE_URL,
    });
    console.log('Firebase Admin initialized');
  }
} catch (error) {
  console.warn('Firebase Admin not initialized:', error.message);
}

// Request logging middleware
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Routes
app.get('/', (req, res) => {
  res.json({
    message: 'PC Builder API',
    version: '1.0.0',
    endpoints: {
      components: '/api/components',
      prices: '/api/prices',
      scrape: '/api/scrape',
      health: '/api/health',
    },
  });
});

// Health check endpoint
app.get('/api/health', (req, res) => {
  res.json({
    status: 'ok',
    timestamp: new Date().toISOString(),
    uptime: process.uptime(),
  });
});

// Components routes
const componentsRouter = express.Router();

componentsRouter.get('/', async (req, res) => {
  try {
    const { category, brand, minPrice, maxPrice } = req.query;
    
    // TODO: Implement database query
    res.json({
      message: 'Get components',
      filters: { category, brand, minPrice, maxPrice },
      data: [],
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

componentsRouter.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    
    // TODO: Implement database query
    res.json({
      message: 'Get component by ID',
      id,
      data: null,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

componentsRouter.post('/', async (req, res) => {
  try {
    const component = req.body;
    
    // TODO: Implement database insert
    res.status(201).json({
      message: 'Component created',
      data: component,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.use('/api/components', componentsRouter);

// Prices routes
const pricesRouter = express.Router();

pricesRouter.get('/component/:componentId', async (req, res) => {
  try {
    const { componentId } = req.params;
    
    // TODO: Implement database query for prices
    res.json({
      message: 'Get prices for component',
      componentId,
      data: [],
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

pricesRouter.get('/lowest/:componentId', async (req, res) => {
  try {
    const { componentId } = req.params;
    
    // TODO: Implement database query for lowest price
    res.json({
      message: 'Get lowest price for component',
      componentId,
      data: null,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.use('/api/prices', pricesRouter);

// Scraping routes
const scrapeRouter = express.Router();

scrapeRouter.post('/pcpartpicker', async (req, res) => {
  try {
    const { category } = req.body;
    
    if (!category) {
      return res.status(400).json({ error: 'Category is required' });
    }
    
    // TODO: Implement PCPartPicker scraper
    res.json({
      message: 'Scraping initiated',
      category,
      status: 'pending',
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

scrapeRouter.get('/status/:jobId', async (req, res) => {
  try {
    const { jobId } = req.params;
    
    // TODO: Implement job status tracking
    res.json({
      message: 'Scraping job status',
      jobId,
      status: 'unknown',
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.use('/api/scrape', scrapeRouter);

// Authentication middleware (for protected routes)
const verifyFirebaseToken = async (req, res, next) => {
  try {
    const authHeader = req.headers.authorization;
    
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({ error: 'Unauthorized: No token provided' });
    }
    
    const token = authHeader.split('Bearer ')[1];
    
    if (!admin.apps.length) {
      return res.status(500).json({ error: 'Firebase Admin not initialized' });
    }
    
    const decodedToken = await admin.auth().verifyIdToken(token);
    req.user = decodedToken;
    next();
  } catch (error) {
    console.error('Token verification error:', error);
    res.status(401).json({ error: 'Unauthorized: Invalid token' });
  }
};

// Protected route example
app.get('/api/user/profile', verifyFirebaseToken, (req, res) => {
  res.json({
    message: 'User profile',
    user: req.user,
  });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(err.status || 500).json({
    error: err.message || 'Internal server error',
    ...(process.env.NODE_ENV === 'development' && { stack: err.stack }),
  });
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({
    error: 'Not found',
    path: req.path,
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
  console.log(`Health check: http://localhost:${PORT}/api/health`);
});

// Graceful shutdown
process.on('SIGTERM', () => {
  console.log('SIGTERM signal received: closing HTTP server');
  server.close(() => {
    console.log('HTTP server closed');
    process.exit(0);
  });
});

module.exports = app;
