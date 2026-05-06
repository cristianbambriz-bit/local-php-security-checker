# 🚀 Interfaz Web para IA Local (Ollama)

He creado una interfaz web moderna y completa para interactuar con tu IA local (Ollama).

## 📦 Archivos creados

1. **ai-interface.html** - Interfaz web (aplicación chat)
2. **serve-ai-interface.py** - Servidor Python para servir la interfaz
3. **install-local-ai.sh** - Script de instalación de Ollama
4. **SETUP_LOCAL_AI.md** - Documentación completa

## 🎯 Inicio rápido

### Paso 1: Instalar Ollama (si no lo has hecho)

```bash
bash install-local-ai.sh
```

O manualmente:
```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

### Paso 2: Descargar un modelo

```bash
ollama pull mistral
```

Otras opciones:
```bash
ollama pull orca-mini    # Más ligero (3B)
ollama pull llama2        # Más potente (7B)
ollama pull neural-chat   # Optimizado para chat
```

### Paso 3: Iniciar Ollama (terminal 1)

```bash
ollama serve
```

Deberías ver:
```
time=2024-XX-XX listening on 127.0.0.1:11434
```

### Paso 4: Iniciar la interfaz (terminal 2)

```bash
cd /workspaces/local-php-security-checker
python3 serve-ai-interface.py
```

Verás:
```
============================================================
🤖 Servidor de Interfaz IA Local
============================================================
✓ Servidor iniciado en: http://localhost:8000
✓ Abre tu navegador y visita: http://localhost:8000
...
```

### Paso 5: Abre tu navegador

```
http://localhost:8000
```

## ✨ Características de la interfaz

✅ **Chat interactivo** - Conversación en tiempo real con tu IA

✅ **Selección de modelos** - Cambia entre modelos instalados

✅ **Indicador de estado** - Ve si está conectado a Ollama

✅ **Historial** - Mantiene el chat hasta que lo limpies

✅ **Responsive** - Funciona en móviles y tablets

✅ **Rápido** - Sin dependencias externas, solo HTML/CSS/JS

✅ **Local** - Todo funciona en tu máquina, sin conexión a internet

✅ **Animaciones** - Interfaz fluida y moderna

## 🎨 Interfaz

La interfaz tiene:

- **Header** morado con logo 🤖
- **Selector de modelo** para elegir qué IA usar
- **Indicador de conexión** (conectado/desconectado)
- **Área de chat** con mensajes usuario/IA
- **Campo de entrada** con botón enviar
- **Botón Limpiar** para borrar el chat
- **Animaciones** de escritura y mensajes

## 🔧 Comandos útiles

### Ver modelos instalados
```bash
ollama list
```

### Descargar más modelos
```bash
ollama pull dolphin-mixtral
ollama pull starling-lm
```

### Eliminar un modelo (liberar espacio)
```bash
ollama rm mistral
```

### Usar la API directamente (sin interfaz)
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "mistral",
  "prompt": "Hola, ¿cómo estás?",
  "stream": false
}'
```

## 📋 Requisitos

- **Ollama instalado** y ejecutándose (`ollama serve`)
- **Un modelo descargado** (ej: `ollama pull mistral`)
- **Navegador web** (Chrome, Firefox, Safari, Edge)
- **Python 3** (para el servidor)

## ⚠️ Solución de problemas

### "Error: No se pudo conectar a Ollama"

**Solución**: Asegúrate de ejecutar `ollama serve` en otra terminal

```bash
# Terminal 1
ollama serve

# Terminal 2 - En otra ventana
python3 serve-ai-interface.py
```

### "No hay modelos instalados"

**Solución**: Descarga un modelo

```bash
ollama pull mistral
```

### La interfaz es muy lenta

**Solución**: Usa un modelo más pequeño

```bash
ollama pull orca-mini  # Solo 3GB, muy rápido
```

### El navegador no carga el chat

**Solución**: Verifica en la consola del navegador (F12 > Console) si hay errores CORS. Asegúrate de:
1. Ollama corriendo en `http://localhost:11434`
2. Servidor web en `http://localhost:8000`
3. Ambas en localhost (no IP)

## 🌐 Acceso remoto (opcional)

Si quieres acceder desde otra máquina:

### 1. Configurar Ollama para escuchar en todas las interfaces
```bash
OLLAMA_HOST=0.0.0.0:11434 ollama serve
```

### 2. Configurar servidor web
```bash
# Resolver el servidor con 0.0.0.0 en lugar de localhost
python3 -m http.server 8000 --directory /workspaces/local-php-security-checker
```

### 3. Acceder desde otra máquina
```
http://TU_IP:8000
```

⚠️ **Nota**: Esto expone tu IA localmente. Considera usar un firewall o VPN para acceso remoto seguro.

## 📚 Más modelos disponibles

```bash
mistral         # 7B, excelente relación velocidad/calidad
neural-chat     # 7B, optimizado para conversación
orca-mini       # 3B, ultra ligero
dolphin-mixtral # Mezcla de expertos, muy poderoso
starling-lm     # Buena capacidad de seguimiento de instrucciones
zephyr          # 7B, muy capaz
```

Descubre más en: https://ollama.ai/library

## 🎓 Tutoriales recomendados

- Usa `Mistral` para comenzar (buen equilibrio)
- Para máquinas potentes: `Dolphin Mixtral` (mejor calidad)
- Para máquinas débiles: `Orca Mini` (muy rápido)

## 💡 Tips

✨ Escribe preguntas claras y específicas para mejores respuestas

✨ Ajusta tu prompt según el modelo (algunos entienden mejor ciertos formatos)

✨ Si la respuesta es lenta, probablemente Ollama necesita más RAM o GPU

✨ Usa `Ctrl+L` en el terminal para limpiar la pantalla

---

¡Disfruta de tu IA local! 🚀
