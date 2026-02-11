const http = require('http');
const fs = require('fs');
const path = require('path');
const url = require('url');

const PORT = 3000;
const WEBAPP_DIR = path.join(__dirname, 'webapp');

// MIME types
const mimeTypes = {
    '.html': 'text/html',
    '.jsp': 'text/html',  // Serve JSP as HTML for client-side viewing
    '.css': 'text/css',
    '.js': 'text/javascript',
    '.json': 'application/json',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.gif': 'image/gif',
    '.svg': 'image/svg+xml',
    '.ico': 'image/x-icon',
    '.webp': 'image/webp'
};

const server = http.createServer((req, res) => {
    let filePath = path.join(WEBAPP_DIR, url.parse(req.url).pathname);

    // Default to index.jsp
    if (filePath === WEBAPP_DIR + '\\' || filePath === WEBAPP_DIR + '/') {
        filePath = path.join(WEBAPP_DIR, 'index.jsp');
    }

    // Get file extension
    const ext = path.extname(filePath).toLowerCase();
    const contentType = mimeTypes[ext] || 'application/octet-stream';

    // Read and serve file
    fs.readFile(filePath, (err, content) => {
        if (err) {
            if (err.code === 'ENOENT') {
                res.writeHead(404, { 'Content-Type': 'text/html' });
                res.end('<h1>404 - File Not Found</h1>', 'utf-8');
            } else {
                res.writeHead(500);
                res.end('Server Error: ' + err.code, 'utf-8');
            }
        } else {
            res.writeHead(200, { 'Content-Type': contentType });
            res.end(content, 'utf-8');
        }
    });
});

server.listen(PORT, () => {
    console.log('\n========================================');
    console.log('🚀 FoodExpress Server Running!');
    console.log('========================================');
    console.log(`📍 Local:   http://localhost:${PORT}/`);
    console.log(`📁 Serving: ${WEBAPP_DIR}`);
    console.log('========================================');
    console.log('\n✨ Your Food Delivery App is ready!');
    console.log('\n📌 Test Credentials:');
    console.log('   Admin:    admin@foodexpress.com / admin123');
    console.log('   Customer: john@example.com / password123');
    console.log('\n⚡ Features Available:');
    console.log('   ✅ All 8 pages with animations');
    console.log('   ✅ Cart system with localStorage');
    console.log('   ✅ Responsive design');
    console.log('   ✅ All UI interactions');
    console.log('\n⚠️  Note: Backend features (login, database)');
    console.log('   require Tomcat + Maven setup');
    console.log('\n🛑 Press Ctrl+C to stop the server');
    console.log('========================================\n');
});
