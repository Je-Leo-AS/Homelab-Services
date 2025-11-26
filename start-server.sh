#!/bin/bash
# =============================================================================
#  start-all.sh - Sobe TODOS os seus serviços Docker Compose de uma vez só
#  Uso: ./start-all.sh    (sobe tudo)
#       ./start-all.sh down (desce tudo)
#       ./start-all.sh logs (mostra logs de tudo)
# =============================================================================

set -e  # para o script se algum comando falhar

# Lista todos os arquivos .yml da pasta (exceto litellm-config.yaml que não é compose)
FILES=(
  docker-compose.yml
  db-server.yml
  llm-server.yml
  automation.yml
  dns-server.yml
)

# Monta a lista de -f automaticamente
COMPOSE_FILES=""
for file in "${FILES[@]}"; do
  if [ -f "$file" ]; then
    COMPOSE_FILES="$COMPOSE_FILES -f $file"
  else
    echo "Aviso: $file não encontrado, pulando..."
  fi
done

# Executa o comando escolhido
case "$1" in
  ""|up)
    echo "Iniciando TODOS os serviços..."
    docker compose $COMPOSE_FILES up -d --remove-orphans
    echo "Tudo rodando! 🚀"
    ;;
  down)
    echo "Desligando e removendo tudo..."
    docker compose $COMPOSE_FILES down --remove-orphans
    echo "Tudo parado."
    ;;
  restart)
    echo "Reiniciando tudo..."
    docker compose $COMPOSE_FILES restart
    ;;
  pull)
    echo "Atualizando todas as imagens..."
    docker compose $COMPOSE_FILES pull
    ;;
  logs)
    docker compose $COMPOSE_FILES logs -f --tail=100
    ;;
  *)
    echo "Uso: $0 [up|down|restart|pull|logs]"
    echo "   (sem parâmetro = up)"
    exit 1
    ;;
esac