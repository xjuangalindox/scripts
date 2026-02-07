#!/bin/bash

GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${GREEN}🐳 Verificando Docker..."

if docker info >/dev/null 2>&1; then
  echo -e "🛑 Docker está corriendo. Deteniendo Docker Desktop..."
  powershell.exe -NoProfile -Command "& 'C:\Program Files\Docker\Docker\DockerCli.exe' -Shutdown"

  echo -e "⏳ Esperando a que Docker se detenga..."
  until ! docker info >/dev/null 2>&1; do
    sleep 3
  done

  echo -e "✅ Docker detenido correctamente"
else
  echo -e "ℹ️ Docker ya estaba detenido"
fi

echo -e "${NC}"
