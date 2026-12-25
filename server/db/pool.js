const { Pool } = require('pg');

if (!process.env.POSTGRES_URI) {
  console.error('Missing required environment variable: POSTGRES_URI');
}

const pool = new Pool({
  connectionString: process.env.POSTGRES_URI,
  ssl: { rejectUnauthorized: false }
});

module.exports = pool;
