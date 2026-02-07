#!/bin/bash
set -e

# =========================
# 🎨 Colores
# =========================
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# =========================
# ⚙️ Variables
# =========================
ENV=${ENV:-dev}
TAG_VERSION=${TAG_VERSION:-latest}
PROJECT=${PROJECT:-granja_favorita}

# =========================
# 🧹 Teardown
# =========================
echo -e "${GREEN}🧹 Teardown | PROJECT=$PROJECT | ENV=$ENV | TAG=$TAG_VERSION${NC}"
echo

(docker compose -f ../granja-la-favorita/docker-compose.yml -p $PROJECT \
  --env-file ../credentials/.env.$ENV \
  down --remove-orphans) || true
echo

echo -e "${GREEN}✅ Teardown finalizado${NC}"
# read -p "👉 Presiona ENTER para cerrar..."