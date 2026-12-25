const pool = require('../db/pool');

function escapeLike(value) {
  return value.replace(/[\\%_]/g, '\\$&');
}

async function findConcepts(text) {
  const query = String(text ?? '').trim();
  if (!query) {
    return [];
  }

  const escaped = escapeLike(query);
  const result = await pool.query(
    `SELECT id, name, description
       FROM canonical_concepts
      WHERE name ILIKE $3 ESCAPE '\\'
      ORDER BY
        CASE
          WHEN LOWER(name) = LOWER($1) THEN 0
          WHEN name ILIKE $2 ESCAPE '\\' THEN 1
          ELSE 2
        END,
        LENGTH(name),
        name
      LIMIT 5`,
    [query, `${escaped}%`, `%${escaped}%`]
  );

  return result.rows;
}

async function getConceptContext(conceptId) {
  const conceptResult = await pool.query(
    `SELECT id, name, description
       FROM canonical_concepts
      WHERE id = $1`,
    [conceptId]
  );

  if (conceptResult.rows.length === 0) {
    return null;
  }

  const sourcesResult = await pool.query(
    `SELECT g.number AS grade,
            tu.unit_number,
            tu.title AS unit_title,
            sub.title AS subsection_title,
            sub.page_number
       FROM concept_occurrences co
       JOIN subsections sub ON sub.id = co.subsection_id
       JOIN textbook_units tu ON tu.id = sub.unit_id
       JOIN grades g ON g.id = tu.grade_id
      WHERE co.canonical_concept_id = $1
      ORDER BY g.number, tu.unit_number, sub.page_number NULLS LAST, sub.title`,
    [conceptId]
  );

  const concept = conceptResult.rows[0];
  return {
    id: concept.id,
    name: concept.name,
    description: concept.description,
    sources: sourcesResult.rows
  };
}

async function getPrerequisiteChain(conceptId, maxDepth = 6) {
  const depthLimit = Number.isInteger(maxDepth) && maxDepth > 0 ? maxDepth : 6;

  const result = await pool.query(
    `WITH RECURSIVE chain AS (
       SELECT cr.from_concept_id AS concept_id,
              1 AS depth,
              cr.evidence_tier
         FROM concept_relationships cr
        WHERE cr.to_concept_id = $1
          AND cr.relationship_type = 'prerequisite'

       UNION

       SELECT cr.from_concept_id AS concept_id,
              ch.depth + 1 AS depth,
              cr.evidence_tier
         FROM concept_relationships cr
         JOIN chain ch ON cr.to_concept_id = ch.concept_id
        WHERE cr.relationship_type = 'prerequisite'
          AND ch.depth < $2
          AND cr.from_concept_id <> $1
     ),
     ranked AS (
       SELECT DISTINCT ON (c.id)
              c.id,
              c.name,
              ch.depth,
              ch.evidence_tier
         FROM chain ch
         JOIN canonical_concepts c ON c.id = ch.concept_id
        ORDER BY
          c.id,
          ch.depth ASC,
          CASE ch.evidence_tier
            WHEN 'SOURCE_EXPLICIT' THEN 1
            WHEN 'SOURCE_SUPPORTED' THEN 2
            WHEN 'PEDAGOGICAL_INFERENCE' THEN 3
            WHEN 'UNRESOLVED' THEN 4
          END
     )
     SELECT id, name, depth, evidence_tier
       FROM ranked
      ORDER BY depth ASC, name ASC`,
    [conceptId, depthLimit]
  );

  return result.rows;
}

module.exports = {
  findConcepts,
  getConceptContext,
  getPrerequisiteChain
};
