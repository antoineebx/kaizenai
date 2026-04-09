require('dotenv').config();
const express = require('express');
const fetch = require('node-fetch');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json({ limit: '2mb' }));
app.use(express.static(path.join(__dirname, 'public')));

// ── Proxy API Anthropic ──────────────────────────────────────────────────────
app.post('/api/chat', async (req, res) => {
  const apiKey = process.env.ANTHROPIC_API_KEY;

  if (!apiKey || !apiKey.startsWith('sk-ant-')) {
    return res.status(500).json({ error: 'Clé API Anthropic manquante dans le fichier .env' });
  }

  try {
    const response = await fetch('https://api.anthropic.com/v1/messages', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
      },
      body: JSON.stringify(req.body),
    });

    const data = await response.json();

    if (!response.ok) {
      return res.status(response.status).json({ error: data.error?.message || 'Erreur API Anthropic' });
    }

    res.json(data);
  } catch (err) {
    res.status(500).json({ error: 'Erreur serveur : ' + err.message });
  }
});

// ── Status serveur ───────────────────────────────────────────────────────────
app.get('/api/status', (req, res) => {
  const hasKey = !!(process.env.ANTHROPIC_API_KEY?.startsWith('sk-ant-'));
  res.json({ status: 'ok', apiConfigured: hasKey, version: '1.0.0' });
});

// ── Toutes les autres routes → index.html (SPA) ─────────────────────────────
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, () => {
  console.log('');
  console.log('  ╔═══════════════════════════════════════╗');
  console.log('  ║   KaizenAI — Serveur démarré          ║');
  console.log(`  ║   http://localhost:${PORT}              ║`);
  console.log('  ╚═══════════════════════════════════════╝');
  console.log('');
  if (!process.env.ANTHROPIC_API_KEY) {
    console.log('  ⚠️  Clé API manquante ! Ajoutez-la dans .env');
    console.log('  📄 Copiez .env.example → .env et renseignez votre clé');
  } else {
    console.log('  ✅ Clé API configurée');
  }
  console.log('');
});
