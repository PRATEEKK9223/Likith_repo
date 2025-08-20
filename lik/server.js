require('dotenv').config();
const path = require('path');
const express = require('express');
const app = express();
const db = require('./src/config/db');
const slotsUtil = require('./src/utils/slots');

const itemsRouter = require('./src/routes/items');
const ordersRouter = require('./src/routes/orders');
const dashboardRouter = require('./src/routes/dashboard');
const slotsRouter = require('./src/routes/slots');

// View engine & static
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'src', 'views'));
app.use(express.static(path.join(__dirname, 'src', 'public')));
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// Home redirects to menu
app.get('/', (req, res) => res.redirect('/menu'));

// Routes
app.use('/', itemsRouter);       // /menu
app.use('/', ordersRouter);      // /order, /status/:id
app.use('/dashboard', dashboardRouter); // /dashboard, /dashboard/update-status
app.use('/slots', slotsRouter);  // /slots (JSON)

// Health
app.get('/health', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT 1 + 1 AS ok');
    res.json({ ok: true, db: rows[0].ok === 2 });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, async () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
  // Ensure today's slots exist
  await slotsUtil.ensureTodaySlots();
  console.log('✅ Today slots ensured');
});
