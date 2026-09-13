require('dotenv').config();
const fs = require('fs');
const { Client } = require('pg');

async function main() {
  console.log("Starting seed...");

  const sql = fs.readFileSync(
    "server/db/seeds/002_physics_g9_unit1_concepts.sql",
    "utf8"
  );

  const client = new Client({
    connectionString: process.env.POSTGRES_URI,
    ssl: { rejectUnauthorized: false }
  });

  try {
    console.log("Connecting to PostgreSQL...");
    await client.connect();
    console.log("Connected.");

    await client.query(sql);
    console.log("SEED SUCCESS");

  } catch (err) {
    console.error("SEED FAILED:");
    console.error(err);
    process.exitCode = 1;
  } finally {
    await client.end().catch(() => {});
  }
}

main();
