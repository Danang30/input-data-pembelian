const express = require('express');
const router = express.Router();
const db = require('../config/database');

// Halaman list produk dengan stock
router.get('/', (req, res) => {
    const query = `
        SELECT p.*, s.jumlah as stock 
        FROM produk p 
        LEFT JOIN stock s ON p.id = s.produk_id 
        ORDER BY p.id ASC
    `;
    
    db.query(query, (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Database error');
        }
        res.render('produk/index', { produk: results });
    });
});

module.exports = router;
