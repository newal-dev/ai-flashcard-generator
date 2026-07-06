/**
 * Database Configuration
 * sets up the connection to postgres using sequelize
 * Handles connection pooling and SSL automaticall when we're in production
 */

const { Sequelize } = require('sequelize');
const logger = require('../utils/logger');

// Determine if we're in production
const isProduction = process.env.NODE_ENV === 'production';

// Configure SSL for production on Render, Heroku
const sslConfig = isProduction ? {
  dialectOptions: {
    ssl: {
      require: true,
      rejectUnauthorized: false // Required for some cloud providers
    }
  }
} : {};

// Create Sequelize instance
const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASSWORD,
  {
    host: process.env.DB_HOST,
    port: process.env.DB_PORT || 5432,
    dialect: 'postgres',
    logging: (msg) => logger.debug(msg), // only shows up if logger is in debug mode
    pool: {
      max: 10, // Maximum number of connections
      min: 0, // Minimum number of connections
      acquire: 30000, // Maximum time to wait for connection
      idle: 10000 // Maximum time connection can be idle
    },
    ...sslConfig
  }
);

// Quick check to make sure db is reachable
const testConnection = async () => {
  try {
    await sequelize.authenticate();
    logger.info('Database connection established successfully.');
    return true;
  } catch (error) {
    logger.error('Unable to connect to the database:', error);
    return false;
  }
};

module.exports = {
  sequelize,
  testConnection
};