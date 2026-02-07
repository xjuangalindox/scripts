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
# 🚀 Jenkins (con build)
# =========================
echo -e "${GREEN}🚀 Levantando jenkins...${NC}"
echo

docker compose -f ../jenkins/docker-compose.yml \
    up -d --build jenkins || echo "${RED}⚠️  Algo falló, pero seguimos...${NC}"

echo -e "${GREEN} ✅ Deploy finalizado${NC}"
# read -p "👉 Presiona ENTER para cerrar..."