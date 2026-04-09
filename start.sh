#!/bin/bash
# Script de démarrage KaizenAI
echo ""
echo "  ╔══════════════════════════════════════════╗"
echo "  ║        KaizenAI — Démarrage              ║"
echo "  ╚══════════════════════════════════════════╝"
echo ""

# Vérifier si .env existe
if [ ! -f .env ]; then
  echo "  ⚠  Fichier .env non trouvé."
  echo "  → Création depuis .env.example..."
  cp .env.example .env
  echo ""
  echo "  ACTION REQUISE :"
  echo "  Ouvrez le fichier .env et remplacez VOTRE_CLE_ICI"
  echo "  par votre clé API Anthropic (sk-ant-...)"
  echo ""
  echo "  Obtenez votre clé sur : https://console.anthropic.com"
  echo ""
  read -p "  Appuyez sur Entrée après avoir configuré .env..."
fi

# Installer les dépendances si nécessaire
if [ ! -d "node_modules" ]; then
  echo "  Installation des dépendances..."
  npm install
fi

echo ""
echo "  Démarrage du serveur..."
node server.js
