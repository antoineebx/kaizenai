@echo off
echo.
echo   KaizenAI - Demarrage (Windows)
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo   Node.js non trouve. Installez-le sur https://nodejs.org
    pause
    exit /b 1
)

if not exist ".env" (
    copy .env.example .env
    echo   IMPORTANT : Ouvrez le fichier .env et ajoutez votre cle API Anthropic
    echo   Appuyez sur une touche une fois la cle ajoutee...
    pause
)

if not exist "node_modules" (
    echo   Installation des dependances...
    npm install
)

echo   Lancement sur http://localhost:3000
node server.js
pause
