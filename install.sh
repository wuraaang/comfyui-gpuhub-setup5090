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
echo "📦 Étape 4/4 : Vérification..."
python3 -c "import torch; print(f'✅ PyTorch {torch.__version__} installé')"
python3 -c "import torch; print(f'✅ CUDA disponible: {torch.cuda.is_available()}')"

echo ""
echo "✅ Installation terminée avec succès !"
echo ""
echo "🎮 Pour démarrer ComfyUI :"
echo "   bash start.sh"
echo ""
echo "📖 Documentation :"
echo "   - README.md pour plus d'infos"
echo "   - Port utilisé : 6006 (GPUhub)"
echo ""
