#!/bin/bash
set -e
set -o pipefail

echo "Installing dependencies for Colab..."

# install uv
pip install -q uv

# -------- open_clip ----------
cd open_clip
uv pip install .
uv pip install "open_clip_torch[training]"
cd ..

# -------- LIBERO ----------
cd libero

if [ -d "LIBERO/.git" ]; then
    cd LIBERO
    git pull
else
    git clone https://github.com/Lifelong-Robot-Learning/LIBERO.git
    cd LIBERO
fi

uv pip install . --system --upgrade
cd ../..

# -------- requirements ----------
uv pip install -r libero_requirements.txt --system --upgrade

pip install numpy==1.26.4

echo "✅ Installation finished"