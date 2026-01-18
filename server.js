// backend/server.js
const express = require('express');
const cors = require('cors');
const pool = require('./db');

const app = express();
app.use(cors());
app.use(express.json());

const PORT = 5000;

// GET /alerts  -> Module 1
app.get('/alerts', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM alerts ORDER BY alert_time DESC');
    res.json(rows);
  } catch (err) {
    console.error('Error fetching alerts:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// POST /alerts -> create new alert (for frontend form)
app.post('/alerts', async (req, res) => {
  try {
    const { disaster_type, location, alert_message } = req.body;
    if (!disaster_type || !location || !alert_message) {
      return res.status(400).json({ error: 'Missing fields' });
    }

    const alertTime = new Date(); // current timestamp
    const sql = 'INSERT INTO alerts (disaster_type, location, alert_message, alert_time) VALUES (?, ?, ?, ?)';
    const [result] = await pool.query(sql, [disaster_type, location, alert_message, alertTime]);

    // fetch the inserted row to return full record (including auto id)
    const [rows] = await pool.query('SELECT * FROM alerts WHERE alert_id = ?', [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    console.error('Error inserting alert:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// GET /locations -> Module 2
app.get('/locations', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM user_locations ORDER BY last_updated DESC');
    res.json(rows);
  } catch (err) {
    console.error('Error fetching locations:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// GET /tasks -> Module 3
app.get('/tasks', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM rescue_tasks ORDER BY task_id');
    res.json(rows);
  } catch (err) {
    console.error('Error fetching tasks:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

app.listen(PORT, () => {
  console.log(`✅ Server started on http://localhost:${PORT}`);
});
