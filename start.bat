@echo off
echo.
echo   ╔══════════════════════════════════════════╗
echo   ║        KaizenAI — Démarrage              ║
echo   ╚══════════════════════════════════════════╝
echo.

if not exist .env (
  echo   Fichier .env non trouvé. Création depuis .env.example...
  copy .env.example .env
  echo.
  echo   ACTION REQUISE :
  echo   Ouvrez le fichier .env avec un éditeur de texte
  echo   et remplacez VOTRE_CLE_ICI par votre clé Anthropic
  echo.
  echo   Obtenez votre clé sur : https://console.anthropic.com
  echo.
  pause
)

if not exist node_modules (
  echo   Installation des dépendances...
  npm install
)

echo   Démarrage du serveur...
node server.js
pause
