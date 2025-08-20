const express = require('express');
const router = express.Router();
const db = require('../config/db');

router.get('/', async (req, res) => {
  try {
    const [rows] = await db.query("SELECT id, slot_time, capacity, booked FROM slots WHERE slot_time >= NOW() ORDER BY slot_time LIMIT 48");
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

module.exports = router;
