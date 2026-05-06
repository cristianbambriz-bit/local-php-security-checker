# 🚀 Interfaz IA Local - Inicio Rápido

Tu interfaz web para Ollama está lista. Aquí está cómo usarla:

## ⚡ Opción 1: Inicio automático (Recomendado)

```bash
bash start-ai-interface.sh
```

Esto automáticamente:
- ✓ Inicia Ollama
- ✓ Inicia el servidor web
- ✓ Abre en http://localhost:8000

## ⚡ Opción 2: Inicio manual

### Terminal 1 - Inicia Ollama:
```bash
ollama serve
```

### Terminal 2 - Inicia la interfaz:
```bash
python3 serve-ai-interface.py
```

Luego abre: **http://localhost:8000**

## 📥 Primero: Descarga un modelo

```bash
ollama pull mistral        # Recomendado - rápido y potente
ollama pull orca-mini      # Alternativa - ultra ligero (3GB)
ollama pull llama2         # Alternativa - muy poderoso
```

## 📚 Documentación

- **INTERFACE_GUIDE.md** - Guía completa con screenshots y tips
- **SETUP_LOCAL_AI.md** - Instalación y diferentes opciones
- **install-local-ai.sh** - Script de instalación de Ollama

## 🎯 Próxima acción

```bash
# Paso 1: Descargar un modelo
ollama pull mistral

# Paso 2: Iniciar todo
bash start-ai-interface.sh

# Paso 3: Abre en tu navegador
# http://localhost:8000
```

¡Listo! 🎉
