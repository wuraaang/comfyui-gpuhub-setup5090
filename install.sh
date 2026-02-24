#!/bin/bash
set -e

echo "🚀 Installation de ComfyUI pour GPUhub - RTX 5090"
echo "================================================"

# Vérification des prérequis
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 non trouvé. Installation requise."
    exit 1
fi

if ! command -v git &> /dev/null; then
    echo "❌ Git non trouvé. Installation requise."
    exit 1
fi

echo ""
echo "📦 Étape 1/4 : Clonage de ComfyUI..."
if [ -d "ComfyUI" ]; then
    echo "⚠️  Le dossier ComfyUI existe déjà. Suppression..."
    rm -rf ComfyUI
fi
git clone https://github.com/comfyanonymous/ComfyUI.git
cd ComfyUI

echo ""
echo "📦 Étape 2/4 : Installation des dépendances..."
pip install -r ../requirements.txt

echo ""
echo "📦 Étape 3/4 : Installation de ComfyUI-Manager..."
cd custom_nodes
git clone https://github.com/ltdrdata/ComfyUI-Manager.git
cd ComfyUI-Manager
pip install -r requirements.txt
cd ../..

echo ""
echo "📦 Étape 4/5 : Vérification..."
python3 -c "import torch; print(f'✅ PyTorch {torch.__version__} installé')"
python3 -c "import torch; print(f'✅ CUDA disponible: {torch.cuda.is_available()}')"

echo ""
echo "📦 Étape 5/5 : Installation Comfy Pilot (MCP pour OpenCode)..."

# Installation OpenCode CLI
echo "   → OpenCode CLI..."
curl -fsSL https://opencode.ai/install | bash

# Installation Comfy Pilot
echo "   → Comfy Pilot..."
cd custom_nodes
if [ -d "comfy-pilot" ]; then
    echo "   ⚠️  Comfy Pilot existe déjà"
else
    git clone https://github.com/ConstantineB6/comfy-pilot.git
fi

# Application des patches (cloud fix + heartbeat + MCP)
echo "   → Application des patches cloud..."
cd ..
curl -fsSL https://raw.githubusercontent.com/wuraaang/comfy-pilot-fast/main/install.sh | bash -s "$(pwd)"

echo ""
echo "✅ Installation terminée avec succès !"
echo ""
echo "🎮 Pour démarrer ComfyUI :"
echo "   bash start.sh"
echo ""
echo 
