const express = require('express');
const bodyParser = require('body-parser');
const methodOverride = require('method-override');
const path = require('path');

const app = express();
const PORT = 3010;

// Middleware
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
app.use(methodOverride('_method'));
app.use(express.static('public'));

// View engine
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

// Routes
const pembelianRoutes = require('./routes/pembelian');
const produkRoutes = require('./routes/produk');

app.use('/pembelian', pembelianRoutes);
app.use('/produk', produkRoutes);

// Home route
app.get('/', (req, res) => {
    res.redirect('/pembelian');
});

// Start server
app.listen(PORT, () => {
    console.log(`Server berjalan di http://localhost:${PORT}`);
    console.log('Tekan Ctrl+C untuk stop server');
});
