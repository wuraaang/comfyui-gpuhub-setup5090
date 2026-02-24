#!/bin/bash

echo "🎮 Démarrage de ComfyUI - Port 6006 (GPUhub)"
echo "============================================="

if [ ! -d "ComfyUI" ]; then
    echo "❌ Le dossier ComfyUI n'existe pas. Lancez d'abord :"
    echo "   bash install.sh"
    exit 1
fi

# Vérifier si ComfyUI est déjà en cours
if pgrep -f "main.py --listen 0.0.0.0 --port 6006" > /dev/null; then
    echo "⚠️  ComfyUI est déjà en cours d'exécution sur le port 6006"
    echo "   Arrêt du processus existant..."
    pkill -f "main.py --listen 0.0.0.0 --port 6006"
    sleep 2
fi

cd ComfyUI

echo ""
echo "🚀 Démarrage du serveur..."
echo "   Port : 6006"
echo "   Logs : comfyui.log"
echo ""

# Démarrage avec nohup et configuration Comfy Pilot
nohup env -u CLAUDECODE COMFY_PILOT_BACKEND=opencode python3 main.py --listen 0.0.0.0 --port 6006 > comfyui.log 2>&1 &
PID=$!

echo "✅ Serveur démarré avec PID : $PID"
echo ""
echo "⏳ Attente du chargement initial (10-30 secondes)..."
sleep 10

# Vérifier si le processus tourne
if ps -p $PID > /dev/null; then
    echo "✅ ComfyUI est en cours d'exécution !"
    echo ""
    echo "🌐 Accès :"
    echo "   1. Allez dans l'onglet 'Custom' de GPUhub"
    echo "   2. Cliquez sur l'URL générée"
    echo "   3. Attendez le chargement complet (2-3 min au premier démarrage)"
    echo ""
    echo "📋 Logs en temps réel :"
    echo "   tail -f ComfyUI/comfyui.log"
    echo ""
    echo "🛑 Pour arrêter :"
    echo "   pkill -f 'main.py'"
else
    echo "❌ Erreur lors du démarrage. Consultez les logs :"
    echo "   cat ComfyUI/comfyui.log"
    exit 1
fi
