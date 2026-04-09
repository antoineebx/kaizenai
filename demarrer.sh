#!/bin/bash
echo ""
echo "  ╔══════════════════════════════════════════════╗"
echo "  ║          KaizenAI — Démarrage                ║"
echo "  ╚══════════════════════════════════════════════╝"
echo ""

# Vérifier Node.js
if ! command -v node &> /dev/null; then
    echo "  ❌ Node.js non trouvé."
    echo "  👉 Installez-le sur : https://nodejs.org (version LTS)"
    exit 1
fi
echo "  ✅ Node.js $(node -v) détecté"

# Créer .env si absent
if [ ! -f ".env" ]; then
    echo ""
    echo "  📄 Fichier .env non trouvé."
    echo "  👉 Création à partir de .env.example..."
    cp .env.example .env
    echo ""
    echo "  ⚠️  IMPORTANT : Ouvrez le fichier .env et remplacez :"
    echo "      ANTHROPIC_API_KEY=sk-ant-votre-cle-ici"
    echo "      par votre vraie clé API Anthropic."
    echo ""
    read -p "  Appuyez sur Entrée une fois la clé ajoutée..."
fi

# Installer les dépendances si besoin
if [ ! -d "node_modules" ]; then
    echo ""
    echo "  📦 Installation des dépendances..."
    npm install --silent
fi

# Lancer le serveur
echo ""
echo "  🚀 Lancement du serveur..."
echo "  🌐 Ouvrez votre navigateur sur : http://localhost:3000"
echo ""
node server.js
