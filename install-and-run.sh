#!/bin/bash
set -e

echo "=== Instalando Homelab-Services do Je-Leo-AS ==="

mkdir -p ~/docker-services
cd ~/docker-services

curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/start-all.sh
chmod +x start-all.sh

echo "Baixando todos os serviços..."
curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/docker-compose.yml
curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/db-server.yml
curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/llm-server.yml
curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/automation.yml
curl -sLO https://raw.githubusercontent.com/Je-Leo-AS/Homelab-Services/main/dns-server.yml

echo "Subindo todos os containers..."
./start-all.sh

echo "=================================================="
echo "PRONTO! Tudo rodando em ~/docker-services"
echo "./start-all.sh down → para desligar tudo"
echo "=================================================="