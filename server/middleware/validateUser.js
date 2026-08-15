/**
 * Middleware to validate user input fields (name, email).
 */
const validateUser = (req, res, next) => {
  const { name, email } = req.body;

  // Validate name
  if (name === undefined || name === null) {
    return res.status(400).json({ error: 'Name is required' });
  }
  if (typeof name !== 'string') {
    return res.status(400).json({ error: 'Name must be a string' });
  }
  const trimmedName = name.trim();
  if (trimmedName.length < 2) {
    return res.status(400).json({ error: 'Name must be at least 2 characters long' });
  }
  if (trimmedName.length > 50) {
    return res.status(400).json({ error: 'Name cannot exceed 50 characters' });
  }

  // Validate email
  if (email === undefined || email === null) {
    return res.status(400).json({ error: 'Email is required' });
  }
  if (typeof email !== 'string') {
    return res.status(400).json({ error: 'Email must be a string' });
  }
  const trimmedEmail = email.trim();
  // Simple, standard, lightweight email validation regex
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if (!emailRegex.test(trimmedEmail)) {
    return res.status(400).json({ error: 'Invalid email format' });
  }

  // Sanitize body fields
  req.body.name = trimmedName;
  req.body.email = trimmedEmail.toLowerCase();

  next();
};

module.exports = validateUser;
