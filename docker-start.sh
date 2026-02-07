#!/bin/bash

# =========================
# 🎨 Colores
# =========================
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}🐳 Verificando Docker..."

if ! docker info >/dev/null 2>&1; then
  echo -e "🚀 Docker no está corriendo. Iniciando Docker Desktop..."
  powershell.exe -Command "Start-Process 'C:\Program Files\Docker\Docker\Docker Desktop.exe'"
  
  echo -e "⏳ Esperando a que Docker esté listo..."
  until docker info >/dev/null 2>&1; do
    sleep 3
  done
fi

echo -e "✅ Docker está listo${NC}"