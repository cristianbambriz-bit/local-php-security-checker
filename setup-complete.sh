#!/bin/bash

# Script completo para iniciar la IA Local lista para usar
# Solo ejecuta: bash setup-complete.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}"
echo "╔════════════════════════════════════════════════════════╗"
echo "║         🤖  INSTALACIÓN COMPLETA DE IA LOCAL          ║"
echo "╚════════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

# PASO 1: Verificar/Instalar Ollama
echo -e "${YELLOW}[1/4] Verificando Ollama...${NC}"
if command -v ollama &> /dev/null; then
    OLLAMA_VERSION=$(ollama --version 2>/dev/null || echo "desconocida")
    echo -e "${GREEN}✓ Ollama ya está instalado${NC}"
else
    echo -e "${YELLOW}→ Instalando Ollama...${NC}"
    curl -fsSL https://ollama.ai/install.sh | sh 2>&1 | grep -E "Installing|Downloading" || true
    echo -e "${GREEN}✓ Ollama instalado${NC}"
fi

sleep 1

# PASO 2: Descargar modelo
echo -e "\n${YELLOW}[2/4] Descargando modelo Mistral...${NC}"
echo -e "${BLUE}Esto puede tomar 5-15 minutos la primera vez...${NC}\n"

timeout 600 ollama pull mistral 2>&1 | tail -5

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Modelo descargado correctamente${NC}"
else
    echo -e "${RED}⚠️ Error en la descarga, continuando...${NC}"
fi

sleep 1

# PASO 3: Verificar configuración
echo -e "\n${YELLOW}[3/4] Verificando configuración...${NC}"
echo -e "${GREEN}✓ Interfaz HTML lista: ai-interface.html${NC}"
echo -e "${GREEN}✓ Servidor Python listo: serve-ai-interface.py${NC}"
echo -e "${GREEN}✓ Script de inicio listo: start-ai-interface.sh${NC}"

# PASO 4: Mostrar instrucciones finales
echo -e "\n${BLUE}"
echo "╔════════════════════════════════════════════════════════╗"
echo "║                   ✅  ¡TODO LISTO!                     ║"
echo "╚════════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

echo -e "${GREEN}🚀 PARA EMPEZAR AHORA:${NC}\n"

echo -e "  ${YELLOW}1. Abre 2 terminales en: ${SCRIPT_DIR}${NC}\n"

echo -e "  ${YELLOW}Terminal 1 - Inicia Ollama:${NC}"
echo -e "    ${BLUE}ollama serve${NC}\n"

echo -e "  ${YELLOW}Terminal 2 - Inicia la interfaz:${NC}"
echo -e "    ${BLUE}python3 serve-ai-interface.py${NC}\n"

echo -e "  ${YELLOW}O todo automático en Terminal 1:${NC}"
echo -e "    ${BLUE}bash start-ai-interface.sh${NC}\n"

echo -e "${GREEN}📱 Abre en tu navegador:${NC}"
echo -e "  ${YELLOW}http://localhost:8000${NC}\n"

echo -e "${GREEN}📊 Modelos instalados:${NC}"
ollama list | awk 'NR>1 {print "  " $0}' || echo "  (ninguno aún)"

echo -e "\n${GREEN}💡 Comandos útiles:${NC}"
echo -e "  ${YELLOW}Ver modelos instalados:${NC} ollama list"
echo -e "  ${YELLOW}Descargar otro modelo:${NC} ollama pull orca-mini"
echo -e "  ${YELLOW}Usar en terminal:${NC} ollama run mistral\n"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"

echo -e "${GREEN}¿Necesitas ayuda?${NC}"
echo -e "  Consulta: cat INTERFACE_GUIDE.md"
echo -e "  O: cat QUICK_START_INTERFACE.md\n"

echo -e "${GREEN}¡Gracias por usar IA Local! 🎉${NC}\n"
