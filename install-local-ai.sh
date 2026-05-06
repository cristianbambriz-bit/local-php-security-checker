#!/bin/bash

# Script de instalación de IA Local (Ollama)
# Compatible con: Linux, macOS

set -e

echo "🤖 Instalador de IA Local - Ollama"
echo "===================================="
echo ""

# Detectar sistema operativo
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "✓ Detectado: Linux"
    echo "Instalando Ollama..."
    curl -fsSL https://ollama.ai/install.sh | sh
    
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "✓ Detectado: macOS"
    if ! command -v brew &> /dev/null; then
        echo "❌ Homebrew no está instalado. Instálalo primero:"
        echo "   /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        exit 1
    fi
    echo "Instalando Ollama con Homebrew..."
    brew install ollama
else
    echo "❌ Sistema no soportado. Por favor instala manualmente:"
    echo "   https://ollama.ai/download"
    exit 1
fi

echo ""
echo "✅ Instalación completada"
echo ""
echo "Próximos pasos:"
echo "1. Inicia el servicio: ollama serve"
echo "2. En otra terminal, descarga un modelo: ollama pull mistral"
echo "3. Chatea: ollama run mistral"
echo ""
echo "Para más información, consulta SETUP_LOCAL_AI.md"
