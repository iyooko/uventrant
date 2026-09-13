const express = require('express');
const { Pool } = require('pg');

const router = express.Router();

const pool = new Pool({
  connectionString: process.env.POSTGRES_URI,
  ssl: { rejectUnauthorized: false }
});

// @route   GET /api/subjects/progress
// @desc    For each subject, count canonical_concepts linked via
//          concept_occurrences -> subsections -> textbook_units -> subjects
router.get('/progress', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT s.name,
              COUNT(DISTINCT co.canonical_concept_id) AS "conceptCount"
         FROM subjects s
         LEFT JOIN textbook_units tu ON tu.subject_id = s.id
         LEFT JOIN subsections sub ON sub.unit_id = tu.id
         LEFT JOIN concept_occurrences co ON co.subsection_id = sub.id
        GROUP BY s.id, s.name
        ORDER BY s.name`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

module.exports = router;