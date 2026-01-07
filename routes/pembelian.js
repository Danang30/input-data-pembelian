const express = require('express');
const router = express.Router();
const db = require('../config/database');

// Halaman list pembelian
router.get('/', (req, res) => {
    const query = `
        SELECT p.*, pr.nama_produk, pr.kode_produk 
        FROM pembelian p 
        JOIN produk pr ON p.produk_id = pr.id 
        ORDER BY p.tanggal_pembelian DESC
    `;
    
    db.query(query, (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Database error');
        }
        res.render('pembelian/index', { pembelian: results });
    });
});

// Halaman form tambah pembelian
router.get('/tambah', (req, res) => {
    const query = `
        SELECT p.*, s.jumlah as stock 
        FROM produk p 
        LEFT JOIN stock s ON p.id = s.produk_id 
        WHERE s.jumlah > 0
    `;
    
    db.query(query, (err, products) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Database error');
        }
        res.render('pembelian/tambah', { products });
    });
});

// Proses tambah pembelian
router.post('/', (req, res) => {
    const { produk_id, jumlah } = req.body;
    
    // Get product info
    db.query('SELECT * FROM produk WHERE id = ?', [produk_id], (err, products) => {
        if (err || products.length === 0) {
            return res.status(400).send('Produk tidak ditemukan');
        }
        
        const product = products[0];
        
        // Check stock
        db.query('SELECT jumlah FROM stock WHERE produk_id = ?', [produk_id], (err, stocks) => {
            if (err || stocks.length === 0) {
                return res.status(400).send('Stock tidak ditemukan');
            }
            
            const stock = stocks[0].jumlah;
            
            if (stock < jumlah) {
                return res.status(400).send('Stock tidak mencukupi');
            }
            
            // Generate kode pembelian
            const kodePembelian = 'PBL' + Date.now();
            const totalHarga = product.harga * jumlah;
            
            // Insert pembelian
            const queryInsert = `
                INSERT INTO pembelian (kode_pembelian, produk_id, jumlah, total_harga) 
                VALUES (?, ?, ?, ?)
            `;
            
            db.query(queryInsert, [kodePembelian, produk_id, jumlah, totalHarga], (err) => {
                if (err) {
                    console.error(err);
                    return res.status(500).send('Error menyimpan pembelian');
                }
                
                // Update stock
                const newStock = stock - jumlah;
                db.query('UPDATE stock SET jumlah = ? WHERE produk_id = ?', [newStock, produk_id], (err) => {
                    if (err) {
                        console.error(err);
                    }
                    res.redirect('/pembelian');
                });
            });
        });
    });
});

// Cancel pembelian
router.post('/:id/cancel', (req, res) => {
    const { id } = req.params;
    const { keterangan } = req.body;
    
    // Get pembelian info
    db.query('SELECT * FROM pembelian WHERE id = ?', [id], (err, results) => {
        if (err || results.length === 0) {
            return res.status(400).send('Pembelian tidak ditemukan');
        }
        
        const pembelian = results[0];
        
        if (pembelian.status === 'dibatalkan') {
            return res.status(400).send('Pembelian sudah dibatalkan');
        }
        
        // Update status pembelian
        const queryUpdate = 'UPDATE pembelian SET status = ?, keterangan = ? WHERE id = ?';
        db.query(queryUpdate, ['dibatalkan', keterangan, id], (err) => {
            if (err) {
                console.error(err);
                return res.status(500).send('Error membatalkan pembelian');
            }
            
            // Kembalikan stock
            db.query('SELECT jumlah FROM stock WHERE produk_id = ?', [pembelian.produk_id], (err, stocks) => {
                if (err || stocks.length === 0) {
                    return res.redirect('/pembelian');
                }
                
                const newStock = stocks[0].jumlah + pembelian.jumlah;
                db.query('UPDATE stock SET jumlah = ? WHERE produk_id = ?', [newStock, pembelian.produk_id], (err) => {
                    if (err) {
                        console.error(err);
                    }
                    res.redirect('/pembelian');
                });
            });
        });
    });
});

module.exports = router;
