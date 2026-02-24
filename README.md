# ComfyUI GPUhub Setup - RTX 5090

Configuration optimisée de ComfyUI pour GPUhub avec support RTX 5090.

![Python](https://img.shields.io/badge/Python-3.12-blue)
![CUDA](https://img.shields.io/badge/CUDA-12.8-green)
![GPU](https://img.shields.io/badge/GPU-RTX%205090-red)

## 🚀 Installation rapide

```bash
# Cloner ce repo
git clone https://github.com/wuraaang/comfyui-gpuhub-setup5090.git
cd comfyui-gpuhub-setup5090

# Lancer l'installation
bash install.sh
```

## 📋 Prérequis

- **OS** : Ubuntu 22.04 LTS
- **GPU** : NVIDIA RTX 5090 (32GB VRAM)
- **RAM** : 700GB+ (recommandé pour grands modèles)
- **Python** : 3.12+
- **CUDA** : 12.8+

## 🎮 Démarrage

```bash
bash start.sh
```

**Accès** : Via l'onglet "Custom" dans l'interface GPUhub (port 6006)

## 🤖 Comfy Pilot (OpenCode MCP)

Ce setup inclut **automatiquement** :
- **OpenCode CLI** - Terminal AI dans ComfyUI
- **Comfy Pilot** - 15 outils MCP pour manipuler vos workflows
- **Patches cloud** - WebSocket heartbeat, session persistence

**Utilisation** :
1. Ouvrez ComfyUI via l'onglet "Custom"
2. Cliquez sur le bouton **"Comfy Pilot"** dans la barre d'outils
3. Authentifiez-vous dans le terminal si demandé
4. Utilisez l'IA pour créer/modifier vos workflows !

**Exemples de commandes** :
- *"Ajoute un KSampler connecté à un checkpoint loader"*
- *"Génère une image avec le modèle SDXL"*
- *"Connecte le nœud Load Image au VAE"*

## 🔄 Mise à jour

```bash
bash update.sh
```

Met à jour ComfyUI et ComfyUI-Manager automatiquement.

## 📁 Structure

```
comfyui-gpuhub-setup5090/
├── install.sh          # Installation initiale (ComfyUI + Comfy Pilot)
├── start.sh            # Démarrage serveur (OpenCode backend)
├── update.sh           # Mise à jour
├── requirements.txt    # Dépendances Python
└── README.md          # Ce fichier
```

## ⚙️ Configuration GPUhub

Ce setup utilise le **port 6006** obligatoire pour GPUhub :
- Le serveur écoute sur `0.0.0.0:6006`
- L'accès public se fait via l'URL générée dans l'onglet "Custom"

## 🔧 Dépannage

### Erreur 404 Not Found
- Attendre que le chargement soit complet (voir logs)
- Vérifier que vous utilisez l'URL de l'onglet "Custom"

### Port déjà utilisé
```bash
pkill -f "main.py"
bash start.sh
```

### ComfyUI-Manager ne charge pas
- Attendre 2-3 minutes au premier démarrage
- Vérifier la connexion internet

## 📝 Notes

- **ComfyUI-Manager** inclus pour gestion des modèles/nœuds
- **Comfy Pilot + OpenCode** : Terminal AI intégré avec MCP
- **torchaudio** : Désactivé (non critique pour images)
- **Modèles** : Placer dans `ComfyUI/models/checkpoints/`

## 🔗 Liens utiles

- [ComfyUI Officiel](https://github.com/comfyanonymous/ComfyUI)
- [ComfyUI-Manager](https://github.com/ltdrdata/ComfyUI-Manager)
- [GPUhub Docs](https://docs.gpuhub.com)

## 📄 License

MIT
