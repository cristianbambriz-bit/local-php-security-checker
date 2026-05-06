#!/bin/bash

# Iniciar Auditor IA - Interfaz especializada para auditorías P1 responsables

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════════════════╗"
echo "║    🔒  Auditor IA - Auditorías Responsables         ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

echo -e "${YELLOW}⚖️  AVISO LEGAL:${NC}"
echo "Esta herramienta es ÚNICAMENTE para auditorías autorizadas."
echo "Acceso no autorizado = DELITO FEDERAL (CFAA)"
echo ""

read -p "¿Confirmas que tienes autorización explícita? (s/n): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Ss]$ ]]; then
    echo -e "${RED}Operación cancelada.${NC}"
    exit 1
fi

echo -e "\n${YELLOW}Iniciando servicios...${NC}\n"

# Verificar Ollama
if ! command -v ollama &> /dev/null; then
    echo -e "${RED}❌ Ollama no instalado${NC}"
    exit 1
fi

# Iniciar Ollama si no está corriendo
if ! pgrep -x "ollama" > /dev/null; then
    echo -e "${YELLOW}Iniciando Ollama...${NC}"
    ollama serve &
    OLLAMA_PID=$!
    sleep 3
else
    echo -e "${GREEN}✓ Ollama ya está ejecutándose${NC}"
fi

sleep 1

# Iniciar interfaz de auditoría
cd "$SCRIPT_DIR"

echo -e "${YELLOW}Iniciando interfaz de auditoría...${NC}"

if command -v python3 &> /dev/null; then
    python3 -m http.server 8001 --directory "$SCRIPT_DIR" &
    SERVER_PID=$!
else
    python -m SimpleHTTPServer 8001 &
    SERVER_PID=$!
fi

sleep 2

echo -e "\n${BLUE}"
echo "╔═══════════════════════════════════════════════════════╗"
echo "║              ✅ AUDITOR LISTO                         ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

echo -e "${GREEN}🔗 Abre en tu navegador:${NC}"
echo -e "   ${YELLOW}http://localhost:8001/audit-interface.html${NC}\n"

echo -e "${GREEN}📚 Documentación:${NC}"
echo -e "   ${YELLOW}cat AUDIT_RESPONSIBLE.md${NC}"
echo -e "   ${YELLOW}cat AUDIT_PROMPTS.md${NC}\n"

echo -e "${YELLOW}⚠️  RECORDATORIO:${NC}"
echo "- Confirma autorización en la interfaz (3 checkboxes)"
echo "- Busca P1 solo en sistemas AUTORIZADOS"
echo "- Reporta vulnerabilidades responsablemente"
echo "- Usa disclosure coordinado (90 días)\n"

echo -e "Para detener: Presiona Ctrl+C\n"

# Mantener procesos activos
wait
