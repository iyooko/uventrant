const express = require('express');
const {
  findConcepts,
  getConceptContext,
  getPrerequisiteChain
} = require('../services/conceptRetrieval');

const router = express.Router();

// @route   GET /api/concepts/search?q=...
// @desc    Find up to 5 canonical concepts matching q (exact, prefix, contains)
router.get('/search', async (req, res) => {
  const rawQuery = req.query.q;
  if (typeof rawQuery !== 'string') {
    return res.status(400).json({ message: 'Query parameter "q" is required and must be a string' });
  }

  const q = rawQuery.trim();
  if (q.length === 0) {
    return res.status(400).json({ message: 'Query parameter "q" must not be empty' });
  }
  if (q.length > 100) {
    return res.status(400).json({ message: 'Query parameter "q" must be at most 100 characters' });
  }

  try {
    const concepts = await findConcepts(q);
    res.json(concepts);
  } catch (err) {
    res.status(500).json({ message: err.message.replace(/postgres(ql)?:\/\/\S+/gi, '[redacted]') });
  }
});

// @route   GET /api/concepts/:id/context
// @desc    Get concept details, curriculum sources, direct prerequisites, and full prerequisite chain
router.get('/:id/context', async (req, res) => {
  const rawId = req.params.id;
  if (!/^\d+$/.test(rawId)) {
    return res.status(400).json({ message: 'Concept id must be a positive integer' });
  }

  const conceptId = Number(rawId);
  if (!Number.isSafeInteger(conceptId) || conceptId <= 0) {
    return res.status(400).json({ message: 'Concept id must be a positive integer' });
  }

  try {
    const context = await getConceptContext(conceptId);
    if (!context) {
      return res.status(404).json({ message: 'Concept not found' });
    }

    const chain = await getPrerequisiteChain(conceptId);
    const prerequisites = chain.filter((item) => item.depth === 1);

    res.json({
      concept: {
        id: context.id,
        name: context.name,
        description: context.description
      },
      sources: context.sources,
      prerequisites,
      chain
    });
  } catch (err) {
    res.status(500).json({ message: err.message.replace(/postgres(ql)?:\/\/\S+/gi, '[redacted]') });
  }
});

module.exports = router;
