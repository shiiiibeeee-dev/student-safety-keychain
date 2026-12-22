const http = require('node:http');

const server = http.createServer((req, res) => {
  res.setHeader('Content-Type', 'application/json');
  if (req.method === 'GET' && req.url === '/health') {
    res.writeHead(200);
    return res.end(JSON.stringify({ ok: true, service: 'stuguard-api', mode: 'test' }));
  }
  if (req.method === 'POST' && req.url === '/api/emergency/trigger') {
    let body = '';
    req.on('data', chunk => body += chunk);
    req.on('end', () => {
      let event;
      try { event = JSON.parse(body || '{}'); }
      catch { res.writeHead(400); return res.end(JSON.stringify({ error: 'Invalid JSON' })); }
      // Test-mode only: no notifications, calls, police or cyber-cell integration.
      res.writeHead(202);
      res.end(JSON.stringify({
        accepted: true,
        testMode: true,
        eventType: event.eventType || 'SOS',
        message: 'Test event recorded in response only; no external alert sent.'
      }));
    });
    return;
  }
  res.writeHead(404);
  res.end(JSON.stringify({ error: 'Not found' }));
});

const port = Number(process.env.PORT || 8080);
if (require.main === module) server.listen(port, () => console.log(`STU-GUARD test API listening on ${port}`));
module.exports = server;
