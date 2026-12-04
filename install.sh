#!/usr/bin/env bash
# install.sh — instalação automática do WebVuln Scanner no Kali Linux / Debian / Ubuntu
# Uso: chmod +x install.sh && ./install.sh

set -e

echo "[*] Atualizando repositórios e instalando dependências do sistema..."
sudo apt-get update
sudo apt-get install -y python3 python3-pip python3-venv

echo "[*] Criando ambiente virtual (venv)..."
python3 -m venv venv
source venv/bin/activate

echo "[*] Instalando dependências Python..."
pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "[+] Instalação concluída."
echo "[+] Para usar a ferramenta a partir de agora, em cada novo terminal rode:"
echo "      source venv/bin/activate"
echo "      python3 main.py https://seusite.com.br"
echo ""