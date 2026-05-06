#!/bin/bash

# Script para iniciar la interfaz IA Local de forma automática
# Este script inicia tanto Ollama como la interfaz web

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INTERFACE_PORT=8000
OLLAMA_PORT=11434

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   🤖  IA Local - Interface Launcher        ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}\n"

# Verificar si Ollama está instalado
if ! command -v ollama &> /dev/null; then
    echo -e "${RED}❌ Ollama no está instalado${NC}"
    echo -e "${YELLOW}Instálalo con:${NC}"
    echo -e "  bash $SCRIPT_DIR/install-local-ai.sh"
    exit 1
fi

echo -e "${GREEN}✓ Ollama detectado${NC}"

# Verificar si hay modelos
MODELS=$(ollama list 2>/dev/null | tail -n +2 | wc -l)

if [ "$MODELS" -eq 0 ]; then
    echo -e "${YELLOW}⚠️  No hay modelos instalados${NC}"
    echo -e "${YELLOW}Descarga uno con:${NC}"
    echo -e "  ollama pull mistral"
    echo -e "  ollama pull orca-mini"
    exit 1
fi

echo -e "${GREEN}✓ Modelos encontrados:${NC}"
ollama list | tail -n +2 | awk '{print "  - " $1}' || echo "  (no se pudo listar)"

echo ""

# Función para limpiar procesos al salir
cleanup() {
    echo -e "\n${YELLOW}Deteniendo servicios...${NC}"
    jobs -p | xargs -r kill 2>/dev/null || true
    echo -e "${GREEN}✓ Servicios detenidos${NC}"
    exit 0
}

trap cleanup EXIT INT TERM

# Verificar puertos disponibles
check_port() {
    local port=$1
    if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; then
        return 0  # Puerto ocupado
    else
        return 1  # Puerto disponible
    fi
}

if check_port "$OLLAMA_PORT"; then
    echo -e "${GREEN}✓ Ollama ya está ejecutándose en puerto $OLLAMA_PORT${NC}"
else
    echo -e "${YELLOW}Iniciando Ollama...${NC}"
    ollama serve &
    OLLAMA_PID=$!
    
    # Esperar a que Ollama esté listo
    sleep 3
    
    if check_port "$OLLAMA_PORT"; then
        echo -e "${GREEN}✓ Ollama iniciado (PID: $OLLAMA_PID)${NC}"
    else
        echo -e "${RED}❌ Error al iniciar Ollama${NC}"
        exit 1
    fi
fi

sleep 1

# Iniciar servidor web
echo -e "${YELLOW}Iniciando interfaz web en puerto $INTERFACE_PORT...${NC}"

cd "$SCRIPT_DIR"

if command -v python3 &> /dev/null; then
    python3 serve-ai-interface.py &
elif command -v python &> /dev/null; then
    python serve-ai-interface.py &
else
    echo -e "${RED}❌ Python no está instalado${NC}"
    exit 1
fi

sleep 2

echo -e "${GREEN}✓ Interfaz web iniciada${NC}\n"

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           🎉  LISTO PARA USAR 🎉           ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}\n"

echo -e "${GREEN}Abre tu navegador en:${NC}"
echo -e "  ${YELLOW}→ http://localhost:$INTERFACE_PORT${NC}\n"

echo -e "${GREEN}Servicios ejecutándose:${NC}"
echo -e "  ${YELLOW}→ Ollama: http://localhost:$OLLAMA_PORT${NC}"
echo -e "  ${YELLOW}→ Interfaz: http://localhost:$INTERFACE_PORT${NC}\n"

echo -e "${YELLOW}Para detener: Presiona Ctrl+C${NC}\n"

# Mantener activos los procesos
wait
