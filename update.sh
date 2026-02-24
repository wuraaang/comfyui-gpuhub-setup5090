#!/bin/bash

echo "🔄 Mise à jour de ComfyUI et ComfyUI-Manager"
echo "=============================================="

if [ ! -d "ComfyUI" ]; then
    echo "❌ Le dossier ComfyUI n'existe pas. Lancez d'abord install.sh"
    exit 1
fi

cd ComfyUI

echo ""
echo "📦 Sauvegarde des modifications locales..."
git stash

echo ""
echo "📦 Mise à jour de ComfyUI..."
git pull origin master || git pull origin main

echo ""
echo "📦 Mise à jour des dépendances..."
pip install -r ../requirements.txt --upgrade

echo ""
echo "📦 Mise à jour de ComfyUI-Manager..."
if [ -d "custom_nodes/ComfyUI-Manager" ]; then
    cd custom_nodes/ComfyUI-Manager
    git stash
    git pull origin main
    pip install -r requirements.txt --upgrade
    cd ../..
else
    echo "⚠️  ComfyUI-Manager non trouvé. Installation..."
    cd custom_nodes
    git clone https://github.com/ltdrdata/ComfyUI-Manager.git
    cd ComfyUI-Manager
    pip install -r requirements.txt
    cd ../..
fi

echo ""
echo "✅ Mise à jour terminée !"
echo ""
echo "🎮 Redémarrage nécessaire :"
echo "   bash start.sh"
echo ""
