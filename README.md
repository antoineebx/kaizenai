# KaizenAI — Plateforme Amélioration Continue

Plateforme IA complète pour aider les PME dans leur démarche d'amélioration continue.
Méthodes embarquées : Lean, PDCA, Six Sigma, Kaizen.

---

## Démarrage rapide

### Prérequis
- [Node.js](https://nodejs.org) version 16 ou supérieure (LTS recommandé)
- Une clé API Anthropic : [console.anthropic.com](https://console.anthropic.com)

---

### Installation en 3 étapes

**1. Configurer la clé API**

Copiez le fichier `.env.example` en `.env` :
```bash
cp .env.example .env
```
Puis ouvrez `.env` et remplacez la valeur :
```
ANTHROPIC_API_KEY=sk-ant-votre-vraie-cle-ici
```

**2. Installer les dépendances**
```bash
npm install
```

**3. Lancer le serveur**
```bash
node server.js
```
ou double-cliquez sur `demarrer.sh` (Mac/Linux) ou `demarrer.bat` (Windows)

---

### Accès
Ouvrez votre navigateur sur **http://localhost:3000**

---

## Modules disponibles

| Module | Description |
|--------|-------------|
| Assistant IA | Chatbot expert Lean / PDCA / Six Sigma / Kaizen |
| Diagnostic | Audit guidé 5 étapes avec analyse IA |
| Plan d'action | Kanban 4 colonnes + génération IA de tâches |
| Tableau de bord | KPIs, graphiques, activité récente |
| Équipes | Gestion des membres et responsabilités |
| Rapports PDF | Génération IA + export imprimable |

---

## Structure du projet

```
kaizenai-server/
├── server.js          ← Serveur Node.js (proxy API)
├── package.json       ← Dépendances
├── .env               ← Votre clé API (à créer)
├── .env.example       ← Modèle de configuration
├── demarrer.sh        ← Script Mac/Linux
├── demarrer.bat       ← Script Windows
└── public/
    └── index.html     ← Application frontend complète
```

---

## Prochaines évolutions prévues
- Base de données pour sauvegarder les tâches et diagnostics
- Authentification multi-utilisateurs
- Export Excel des plans d'action
- Notifications et rappels
