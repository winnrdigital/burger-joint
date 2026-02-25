#!/usr/bin/env node

import http from 'http';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
import https from 'https';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const PORT = 8899;
const DATA_FILE = path.join(__dirname, 'mc-data.json');
const ACTIVITY_FILE = path.join(__dirname, 'mc-activity.json');
const HTML_FILE = path.join(__dirname, 'mission-control.html');

const SERVER_START_TIME = Date.now();

// Utility: Read JSON file safely
function readJSON(filePath, defaultValue = null) {
  try {
    if (fs.existsSync(filePath)) {
      return JSON.parse(fs.readFileSync(filePath, 'utf-8'));
    }
  } catch (err) {
    console.error(`Error reading ${filePath}:`, err.message);
  }
  return defaultValue;
}

// Utility: Write JSON file safely
function writeJSON(filePath, data) {
  try {
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf-8');
    return true;
  } catch (err) {
    console.error(`Error writing ${filePath}:`, err.message);
    return false;
  }
}

// Create sample data
function createSampleData() {
  const today = new Date();
  const tomorrow = new Date(today);
  tomorrow.setDate(tomorrow.getDate() + 1);
  const tomorrowStr = tomorrow.toISOString().split('T')[0];
  
  const nextWeek = new Date(today);
  nextWeek.setDate(nextWeek.getDate() + 7);
  const nextWeekStr = nextWeek.toISOString().split('T')[0];
  
  const todayStr = today.toISOString().split('T')[0];

  return {
    currentTab: 'dashboard',
    currentTask: null,
    currentClient: null,
    currentAgent: null,
    currentMeeting: null,
    tasks: [
      { id: 1, title: 'Build video curation system', description: 'Implement RSS ingest and video preview', column: 'in-progress', priority: 'high', dueDate: '2026-03-15' },
      { id: 2, title: 'Design subscription tiers', description: 'Plan paid features and pricing', column: 'backlog', priority: 'medium', dueDate: '2026-04-01' },
      { id: 3, title: 'Client site maintenance', description: 'Fix Voxel + Paid Members conflict', column: 'in-progress', priority: 'high', dueDate: '2026-02-28' }
    ],
    priorities: [
      'Launch terrain.tv MVP',
      'Scale agency to $20k/month',
      'Implement Stripe integration',
      'Document Private House workflow'
    ],
    notes: '',
    activityLog: [
      { time: 'Now', text: 'Server initialized with sample data' }
    ],
    clients: [
      { id: 1, name: 'The Way Forward', value: 5000, status: 'active', startDate: '2026-01-15' },
      { id: 2, name: 'Acme Corp', value: 3500, status: 'active', startDate: '2025-11-01' },
      { id: 3, name: 'Tech Startup', value: 2000, status: 'pending', startDate: '2026-02-01' }
    ],
    monthlyRevenue: [6000, 7500, 8200, 8500, 9000, 10500],
    agents: [
      { 
        id: 1, name: 'Merlin', role: 'Primary Assistant', status: 'online',
        model: 'gpt-4o-mini', avatar: '🧙',
        description: 'Your primary AI assistant. Handles daily tasks, research, writing, and coordination.',
        capabilities: ['Task coordination', 'Research', 'Writing', 'Code review', 'Email management'],
        activityLog: [
          { time: '2 min ago', text: 'Updated MEMORY.md with session notes' },
          { time: '1 hour ago', text: 'Completed competitor analysis' }
        ]
      },
      { 
        id: 2, name: 'Architect', role: 'Infrastructure & Design', status: 'online',
        model: 'claude-sonnet', avatar: '🏗️',
        description: 'Specialized in system architecture and technical design.',
        capabilities: ['Architecture design', 'System planning', 'Infrastructure setup', 'Performance optimization'],
        activityLog: [
          { time: '30 min ago', text: 'Reviewed terrain.tv phase 2 architecture' }
        ]
      },
      { 
        id: 3, name: 'Code Scout', role: 'Development & QA', status: 'busy',
        model: 'gpt-4o', avatar: '⚙️',
        description: 'Handles code implementation and quality assurance.',
        capabilities: ['Code implementation', 'Bug fixing', 'Testing', 'Performance tuning'],
        activityLog: [
          { time: '15 min ago', text: 'Deploying partner redirect to production' }
        ]
      }
    ],
    decisions: [
      { id: 1, date: '2026-02-23', question: 'Should we prioritize Paid Members or terrain.tv MVP?', summary: 'Decided to focus on terrain.tv MVP first. Way Forward is stable.', agents: ['Merlin', 'Architect'] }
    ],
    meetings: [
      { id: 1, title: 'Weekly Sync - Terrain.tv', dateTime: `${tomorrowStr}T10:00`, attendees: 'Architect, Code Scout', type: 'zoom', prepNotes: 'Review MVP progress', agendaItems: [{ text: 'MVP status', completed: false }], notes: '', actionItems: [] }
    ],
    intel: [
      { id: 1, title: 'Terrain Theory Research Published', summary: 'Major findings on biological terrain.', category: 'terrain-updates', importance: 'hot', source: 'https://example.com', dateAdded: todayStr },
      { id: 2, title: 'GPT-5 Preview', summary: 'OpenAI releases next generation model.', category: 'ai-news', importance: 'notable', source: 'https://openai.com', dateAdded: todayStr }
    ],
    expandedMeeting: null,
    intelFilters: { category: '', importance: '' },
    lastSync: new Date().toISOString()
  };
}

// Initialize data files if they don't exist
function initializeDataFiles() {
  if (!fs.existsSync(DATA_FILE)) {
    const defaultData = createSampleData();
    writeJSON(DATA_FILE, defaultData);
    console.log('✓ Created mc-data.json with sample data');
  }

  if (!fs.existsSync(ACTIVITY_FILE)) {
    const defaultActivity = [
      {
        timestamp: new Date().toISOString(),
        type: 'system',
        message: 'Mission Control server started'
      }
    ];
    writeJSON(ACTIVITY_FILE, defaultActivity);
    console.log('✓ Created mc-activity.json');
  }
}

// Fetch weather from wttr.in
function getWeather(city, callback) {
  const url = `https://wttr.in/${city}?format=j1`;
  
  https.get(url, { timeout: 5000 }, (res) => {
    let data = '';
    res.on('data', chunk => data += chunk);
    res.on('end', () => {
      try {
        const json = JSON.parse(data);
        const current = json.current_condition[0];
        callback(null, {
          temperature: current.temp_C,
          condition: current.weatherDesc[0].value,
          feelsLike: current.FeelsLikeC,
          humidity: current.humidity,
          windSpeed: current.windspeedKmph,
          lastUpdated: new Date().toISOString()
        });
      } catch (err) {
        callback(err);
      }
    });
  }).on('error', callback).on('timeout', function() {
    this.destroy();
    callback(new Error('Weather request timeout'));
  });
}

// HTTP Request Handler
const server = http.createServer((req, res) => {
  // CORS headers
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    res.writeHead(200);
    res.end();
    return;
  }

  // Route: Serve mission-control.html at root
  if (req.url === '/' && req.method === 'GET') {
    if (fs.existsSync(HTML_FILE)) {
      res.writeHead(200, { 'Content-Type': 'text/html' });
      res.end(fs.readFileSync(HTML_FILE, 'utf-8'));
    } else {
      res.writeHead(404, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ error: 'mission-control.html not found' }));
    }
    return;
  }

  // Route: GET /mc/status
  if (req.url === '/mc/status' && req.method === 'GET') {
    const uptime = Math.floor((Date.now() - SERVER_START_TIME) / 1000);
    const status = {
      server: 'online',
      uptime: uptime,
      uptimeFormatted: `${Math.floor(uptime / 60)}m ${uptime % 60}s`,
      timestamp: new Date().toISOString(),
      port: PORT
    };
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify(status));
    return;
  }

  // Route: GET /mc/data
  if (req.url === '/mc/data' && req.method === 'GET') {
    const data = readJSON(DATA_FILE, {});
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify(data));
    return;
  }

  // Route: POST /mc/data
  if (req.url === '/mc/data' && req.method === 'POST') {
    let body = '';
    req.on('data', chunk => body += chunk);
    req.on('end', () => {
      try {
        const data = JSON.parse(body);
        data.lastSync = new Date().toISOString();
        if (writeJSON(DATA_FILE, data)) {
          res.writeHead(200, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ success: true, message: 'Data saved', lastSync: data.lastSync }));
          console.log(`[${new Date().toLocaleTimeString()}] Data synced`);
        } else {
          res.writeHead(500, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Failed to save data' }));
        }
      } catch (err) {
        res.writeHead(400, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'Invalid JSON' }));
      }
    });
    return;
  }

  // Route: GET /mc/weather?city=Medford
  if (req.url.startsWith('/mc/weather') && req.method === 'GET') {
    const urlParams = new URL(req.url, `http://${req.headers.host}`);
    const city = urlParams.searchParams.get('city') || 'Medford';
    
    getWeather(city, (err, weatherData) => {
      if (err) {
        console.error(`Weather fetch error for ${city}:`, err.message);
        res.writeHead(503, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'Weather service unavailable', city }));
      } else {
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ city, ...weatherData }));
        console.log(`[${new Date().toLocaleTimeString()}] Weather fetched for ${city}`);
      }
    });
    return;
  }

  // Route: GET /mc/activity
  if (req.url === '/mc/activity' && req.method === 'GET') {
    const activity = readJSON(ACTIVITY_FILE, []);
    const recent = activity.slice(-50);
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ entries: recent, total: activity.length }));
    return;
  }

  // Route: POST /mc/activity
  if (req.url === '/mc/activity' && req.method === 'POST') {
    let body = '';
    req.on('data', chunk => body += chunk);
    req.on('end', () => {
      try {
        const entry = JSON.parse(body);
        entry.timestamp = new Date().toISOString();
        const activity = readJSON(ACTIVITY_FILE, []);
        activity.push(entry);
        if (writeJSON(ACTIVITY_FILE, activity)) {
          res.writeHead(200, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ success: true, message: 'Activity logged', entry }));
          console.log(`[${new Date().toLocaleTimeString()}] Activity logged: ${entry.message}`);
        } else {
          res.writeHead(500, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Failed to log activity' }));
        }
      } catch (err) {
        res.writeHead(400, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'Invalid JSON' }));
      }
    });
    return;
  }

  // 404
  res.writeHead(404, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ error: 'Endpoint not found', path: req.url }));
});

// Start server
initializeDataFiles();
server.listen(PORT, '127.0.0.1', () => {
  console.log('\n╔════════════════════════════════════════════════╗');
  console.log('║    🚀 Mission Control Server                   ║');
  console.log('╠════════════════════════════════════════════════╣');
  console.log(`║ 🌐 http://localhost:${PORT}                      ║`);
  console.log('║ 📊 Dashboard at root (/)                       ║');
  console.log('║ 📡 API endpoints available at /mc/*            ║');
  console.log('╠════════════════════════════════════════════════╣');
  console.log('║ Available Endpoints:                           ║');
  console.log('║  GET  /mc/status       — Server status         ║');
  console.log('║  GET  /mc/data         — Load dashboard data   ║');
  console.log('║  POST /mc/data         — Save dashboard data   ║');
  console.log('║  GET  /mc/weather      — Weather data          ║');
  console.log('║  GET  /mc/activity     — Activity log          ║');
  console.log('║  POST /mc/activity     — Log new activity      ║');
  console.log('╠════════════════════════════════════════════════╣');
  console.log('║ Press Ctrl+C to stop                           ║');
  console.log('╚════════════════════════════════════════════════╝\n');
});

// Graceful shutdown
process.on('SIGINT', () => {
  console.log('\n\n👋 Mission Control server shutting down...');
  server.close(() => {
    console.log('✓ Server stopped');
    process.exit(0);
  });
});
