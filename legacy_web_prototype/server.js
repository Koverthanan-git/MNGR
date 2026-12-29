const http = require('http'), fs = require('fs'), path = require('path'), os = require('os');
const KEY = process.env.FAMILY_KEY, PORT = process.env.PORT || 8080;
if (!KEY) { console.error('Set FAMILY_KEY (your family passcode) first.'); process.exit(1); }
const DATA = path.join(__dirname, 'data.json');
const FILES = { '/': 'index.html', '/core.js': 'core.js', '/finance.js': 'finance.js', '/rental.js': 'rental.js' };
const KINDS = ['account', 'txn', 'tenant', 'rent'];
// A damaged data file must stop the server, never be silently replaced.
const db = fs.existsSync(DATA) ? JSON.parse(fs.readFileSync(DATA, 'utf8')) : {};

function save() {
  if (fs.existsSync(DATA)) fs.copyFileSync(DATA, `${DATA}.${new Date().toISOString().slice(0, 10)}.bak`);
  fs.writeFileSync(DATA + '.tmp', JSON.stringify(db));
  fs.renameSync(DATA + '.tmp', DATA);
}
const valid = r => r && typeof r.id === 'string' && /^[a-z0-9]{8,40}$/.test(r.id) &&
  KINDS.includes(r.kind) && Number.isFinite(r.updatedAt) &&
  ['amount', 'opening', 'rent'].every(f => r[f] === undefined || Number.isSafeInteger(r[f]));

// Newest edit of each record wins; deletions are kept as markers so they sync too.
function merge(changes) {
  let changed = false;
  for (const r of changes.filter(valid)) {
    r.updatedAt = Math.min(r.updatedAt, Date.now());
    if (!db[r.id] || r.updatedAt > db[r.id].updatedAt) { db[r.id] = r; changed = true; }
  }
  if (changed) save();
}

http.createServer((req, res) => {
  const send = (code, body, type = 'application/json') => {
    res.writeHead(code, { 'Content-Type': type + '; charset=utf-8', 'Cache-Control': 'no-store' });
    res.end(body);
  };
  if (req.method === 'POST' && req.url === '/api/sync') {
    if (req.headers['x-family-key'] !== encodeURIComponent(KEY)) return send(401, '{}');
    let body = '';
    req.on('data', c => { body += c; if (body.length > 5e6) req.destroy(); });
    req.on('end', () => {
      let changes;
      try { changes = JSON.parse(body).changes; } catch { return send(400, '{}'); }
      if (!Array.isArray(changes)) return send(400, '{}');
      try { merge(changes); } catch (e) { console.error(e); return send(500, '{}'); }
      send(200, JSON.stringify({ records: Object.values(db) }));
    });
    return;
  }
  const file = FILES[req.url];
  if (!file) return send(404, '{}');
  send(200, fs.readFileSync(path.join(__dirname, 'public', file)), file.endsWith('.js') ? 'text/javascript' : 'text/html');
}).listen(PORT, () => {
  Object.values(os.networkInterfaces()).flat()
    .filter(i => i.family === 'IPv4' && !i.internal)
    .forEach(i => console.log(`Open on your devices: http://${i.address}:${PORT}`));
  console.log(`On this computer: http://localhost:${PORT}`);
});
