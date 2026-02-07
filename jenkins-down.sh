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
PROJECT=${PROJECT:-jenkins}

# =========================
# 🧹 Teardown
# =========================
echo -e "${GREEN}🧹 Teardown${NC}"
echo

docker compose -f ../jenkins/docker-compose.yml -p $PROJECT \
  down jenkins || echo "${RED}  Algo falló, pero seguimos...${NC}"
echo

echo -e "${GREEN}✅ Teardown finalizado${NC}"
# read -p "👉 Presiona ENTER para cerrar..."