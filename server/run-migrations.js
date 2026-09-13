require('dotenv').config();
const { Client } = require('pg');
const fs = require('fs');
const path = require('path');

const CREATE_TABLE_RE = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?([a-zA-Z_][a-zA-Z0-9_]*)/g;

async function run() {
  if (!process.env.POSTGRES_URI) {
    throw new Error('POSTGRES_URI is not set in server/.env');
  }

  const client = new Client({ connectionString: process.env.POSTGRES_URI, ssl: { rejectUnauthorized: false } });
  await client.connect();

  try {
    // Tracking table must exist before any migration logic runs.
    const tabletileSql = `
      CREATE TABLE IF NOT EXISTS schema_migrations (
        id         SERIAL PRIMARY KEY,
        filename   TEXT NOT NULL UNIQUE,
        applied_at TIMESTAMPTZ NOT NULL DEFAULT now()
      )`;
    await client.query(tabletileSql);

    const dir = path.join(__dirname, 'db', 'migrations');
    const files = fs
      .readdirSync(dir)
      .filter((f) => f.endsWith('.sql'))
      .sort();

    for (const file of files) {
      const already = await client.query('SELECT 1 FROM schema_migrations WHERE filename = $1', [file]);
      if (already.rowCount > 0) {
        console.log(`↷ ${file} skipped (already applied)`);
        continue;
      }

      const sql = fs.readFileSync(path.join(dir, file), 'utf8');
      const createdTables = [...sql.matchAll(CREATE_TABLE_RE)].map((m) => m[1]);

      if (createdTables.length > 0) {
        // Backfill: if every table this file creates already exists, the file
        // was applied before tracking began — register it without re-running.
        // A partial match is ambiguous and needs human review, so we stop.
        const exist = await client.query(
          `SELECT table_name
             FROM information_schema.tables
            WHERE table_schema = 'public' AND table_name = ANY($1)`,
          [createdTables]
        );
        const existing = new Set(exist.rows.map((r) => r.table_name));
        const found = existing.size;

        if (found === createdTables.length) {
          await client.query('INSERT INTO schema_migrations (filename) VALUES ($1) ON CONFLICT DO NOTHING', [file]);
          console.log(`↷ ${file} registered (already applied pre-tracking)`);
          continue;
        }
        if (found > 0) {
          const missing = createdTables.filter((t) => !existing.has(t));
          throw new Error(
            `${file}: only ${found}/${createdTables.length} tables exist; missing: ` +
            `${missing.join(', ')} — partial state is ambiguous, requires manual review.`
          );
        }
      }

      // Files with no extracted CREATE TABLE (pure ALTER/index/etc.) and
      // files whose tables don't exist yet run normally. On success we record
      // them; on failure nothing is recorded and the run stops.
      await client.query(sql);
      await client.query('INSERT INTO schema_migrations (filename) VALUES ($1) ON CONFLICT DO NOTHING', [file]);
      console.log(`✓ ${file} applied`);
    }

    console.log('All migrations applied successfully.');
  } finally {
    await client.end();
  }
}

run().catch((err) => {
  console.error('Migration failed:', err.message);
  process.exit(1);
});