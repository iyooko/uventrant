require('dotenv').config();
const { Client } = require('pg');
const fs = require('fs');
const path = require('path');

async function run() {
  const client = new Client({ connectionString: process.env.POSTGRES_URI, ssl: { rejectUnauthorized: false } });
  await client.connect();

  const dir = path.join(__dirname, 'db', 'migrations');
  const files = fs.readdirSync(dir).sort();

  for (const file of files) {
    console.log(`Running ${file}...`);
    const sql = fs.readFileSync(path.join(dir, file), 'utf8');
    await client.query(sql);
    console.log(`✓ ${file} applied`);
  }

  await client.end();
  console.log('All migrations applied successfully.');
}

run().catch((err) => {
  console.error('Migration failed:', err.message);
  process.exit(1);
});
