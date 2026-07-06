/*
 * Server Entry Point
 * initialize the Express server, connects to database, and sets up the main application middleware.
 */

require('dotenv').config();

const app = require('./src/app');
const { sequelize } = require('./src/config/database');
const logger = require('./src/utils/logger');

const PORT = process.env.PORT || 5000;

/*
 * Start the server only after successful database connection so we don't have request without a databse
 */
const startServer = async () => {
  try {
    // Test database connection
    await sequelize.authenticate();
    logger.info('Database connection established successfully.');
    
    // Sync database models (creates tables if they don't exist)
    // In production, use migrations instead
    await sequelize.sync({ alter: true });
    logger.info('Database models synchronized.');

    // Start Express server
    app.listen(PORT, () => {
      logger.info(`Server is running on port ${PORT}`);
      logger.info(`Environment: ${process.env.NODE_ENV}`);
      logger.info(`API URL: http://localhost:${PORT}/api`);
    });
  } catch (error) {
    logger.error('Unable to start server:', error);
    process.exit(1);
  }
};

// Handle unhandled promise rejections
process.on('unhandledRejection', (err) => {
  logger.error('UNHANDLED REJECTION!!! Shutting down...');
  logger.error(err.name, err.message);
  process.exit(1);
});

// Handle uncaught exceptions
process.on('uncaughtException', (err) => {
  logger.error('UNCAUGHT EXCEPTION!!! Shutting down...');
  logger.error(err.name, err.message);
  process.exit(1);
});

startServer();