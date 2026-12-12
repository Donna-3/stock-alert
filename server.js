const express = require('express');
const pool = require('./db');

const app = express();
const PORT = 3000;

app.use(express.static('public'));

// Shows the server is running.
app.get('/', (req, res) => {
  res.json({ message: 'stock-alert API is running' });
});

// Lists all stores.
app.get('/stores', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM stores');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error' });
  }
});

// Lists products at risk of running out in one store.
// Example: /stores/1/at-risk?days=3
app.get('/stores/:id/at-risk', async (req, res) => {
  const storeId = Number(req.params.id);
  const days = Number(req.query.days) || 3;

  try {
    const [rows] = await pool.query(
      `SELECT p.name AS product,
              c.name AS category,
              i.quantity_in_store,
              ROUND(i.quantity_in_store / i.avg_daily_sales, 1) AS days_until_empty
       FROM inventory i
       JOIN products p ON p.product_id = i.product_id
       JOIN categories c ON c.category_id = p.category_id
       WHERE i.store_id = ?
         AND i.quantity_in_store / i.avg_daily_sales < ?
       ORDER BY days_until_empty`,
      [storeId, days]
    );
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error' });
  }
});

app.listen(PORT, () => {
  console.log(`stock-alert running at http://localhost:${PORT}`);
});