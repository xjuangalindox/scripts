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
SPRING_PROFILES_ACTIVE=${SPRING_PROFILES_ACTIVE:-dev}
TAG_VERSION=${TAG_VERSION:-100}
ENV=${ENV:-dev}

echo -e "${GREEN}🚀 Deploy | SPRING_PROFILES_ACTIVE=$SPRING_PROFILES_ACTIVE | TAG_VERSION=$TAG_VERSION | ENV=$ENV${NC}"
echo

# =========================
# 🧱 Infra (sin build)
# =========================
echo -e "${YELLOW}🧱 Levantando infraestructura...${NC}"

docker compose -f ../granja-la-favorita/docker-compose.yml \
  --env-file ../credentials/.env.$ENV up -d \
  db-granja \
  grafana || echo -e "${RED}⚠️  Algo falló, pero seguimos...${NC}"
echo

# =========================
# 🔧 Config (con build)
# =========================
echo -e "${YELLOW}🔧 Levantando configuracion...${NC}"

TAG_VERSION=$TAG_VERSION \
  docker compose -f ../granja-la-favorita/docker-compose.yml \
  --env-file ../credentials/.env.$ENV up -d --build \
  config-server || echo -e "${RED}⚠️  Algo falló, pero seguimos...${NC}"
echo

# =========================
# 🚀 Apps (con build)
# =========================
echo -e "${YELLOW}🚀 Levantando microservicios (con build)...${NC}"

SPRING_PROFILES_ACTIVE=$SPRING_PROFILES_ACTIVE TAG_VERSION=$TAG_VERSION \
  docker compose -f ../granja-la-favorita/docker-compose.yml \
  --env-file ../credentials/.env.$ENV up -d --build \
  eureka-server \
  microservicio-principal \
  microservicio-razas \
  microservicio-articulos \
  gateway-service \
  nginx || echo -e "${RED}⚠️  Algo falló, pero seguimos...${NC}"
echo

echo -e "${GREEN}✅ Deploy finalizado${NC}"
# read -p "👉 Presiona ENTER para cerrar..."