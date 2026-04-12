const express = require('express');
const router = express.Router();
const db = require('../db');

// GET /api/stats  — Dashboard summary
router.get('/', async (req, res) => {
    try {
        const [[stats]] = await db.query('SELECT * FROM dashboard_stats');
        res.json(stats || { total_suppliers: 0, pending_requests: 0, total_orders: 0, total_revenue: 0 });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
