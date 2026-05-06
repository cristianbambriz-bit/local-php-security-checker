# Guía de Instalación de IA Local

Este documento te guía a través de la instalación de una IA local en tu máquina.

## Opción 1: Ollama (Recomendado)

Ollama es la forma más fácil de ejecutar modelos de lenguaje grandes (LLM) localmente.

### Instalación en Linux

```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

### Instalación en macOS

```bash
brew install ollama
```

### Instalación en Windows

Descarga el instalador desde: https://ollama.ai/download

### Primeros pasos con Ollama

Una vez instalado, puedes descargar y ejecutar modelos:

```bash
# Descargar un modelo (ej: Mistral 7B)
ollama pull mistral

# Ejecutar el modelo en modo interactivo
ollama run mistral

# O ejecutar como servicio con API REST
ollama serve
```

### Modelos disponibles

- **mistral** - 7B, muy rápido y eficiente
- **llama2** - 7B, 13B, or 70B (Meta)
- **neural-chat** - 7B, optimizado para conversación
- **orca-mini** - 3B, ultraligero
- **dolphin-mixtral** - Mezcla de expertos

Más en: https://ollama.ai/library

---

## Opción 2: LM Studio (Interfaz gráfica)

GUI más amigable para ejecutar modelos locales.

- Descarga: https://lmstudio.ai/
- Soporta: Windows, macOS, Linux
- Características: Descarga de modelos, chat, API REST

---

## Opción 3: LocalAI

Alternativa más completa compatible con OpenAI API.

```bash
curl https://localai.io/install.sh | sh
localai start
```

---

## Opción 4: GPT4All

Herramienta simple y ligera para modelos pequeños.

- Descarga: https://www.nomic.ai/gpt4all
- Modelos: Acceso a documentos locales, sin necesidad de internet

---

## Comparación Rápida

| Herramienta | Facilidad | Velocidad | Modelos | Licencia |
|-------------|-----------|-----------|---------|----------|
| **Ollama** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | Muchos | MIT |
| **LM Studio** | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | Muchos | Libre |
| **LocalAI** | ⭐⭐⭐ | ⭐⭐⭐ | API Compatible | MIT |
| **GPT4All** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | Limitados | MIT |

---

## Requisitos del Sistema

### Mínimo
- CPU: 2 cores (Pentium/Dual Core)
- RAM: 4 GB
- Disco: 10-20 GB

### Recomendado
- CPU: CPU moderna (Intel i7/Ryzen 5+)
- RAM: 16 GB
- GPU: NVIDIA (CUDA) o AMD (ROCm) - Opcional pero recomendado
- Disco: SSD, 50+ GB

### Con GPU (Aceleración)
- **NVIDIA**: Instala CUDA Toolkit + cuDNN
- **AMD**: Instala ROCm
- **Metal (Apple M1/M2)**: Soporte nativo en Ollama

---

## Ejemplo de Uso con Ollama

### 1. Instalar Ollama
```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

### 2. Descargar un modelo
```bash
ollama pull mistral
# O para algo más ligero:
ollama pull orca-mini
```

### 3. Chatear con el modelo
```bash
ollama run mistral
# Luego escribe tus preguntas
```

### 4. API REST
```bash
# En una terminal:
ollama serve

# En otra terminal:
curl http://localhost:11434/api/generate -d '{
  "model": "mistral",
  "prompt": "Why is the sky blue?"
}'
```

---

## Integración con aplicaciones

### Python
```python
import requests

response = requests.post('http://localhost:11434/api/generate', json={
    'model': 'mistral',
    'prompt': 'Explain quantum computing'
})
print(response.json())
```

### Node.js
```javascript
const ollama = require('ollama').default;

(async () => {
  const response = await ollama.generate({
    model: 'mistral',
    prompt: 'Explain quantum computing',
  });
  console.log(response.response);
})();
```

---

## Solución de problemas

### "CUDA out of memory"
- Reduce el tamaño del modelo
- Usa un modelo más pequeño (3B en lugar de 7B)
- Aumenta RAM o cierra otras aplicaciones

### Modelo lento
- Desactiva otras aplicaciones
- Usa un modelo más pequeño
- Instala acelerador GPU

### No se descarga el modelo
- Verifica conexión a internet
- Intenta con: `ollama pull mistral --insecure`

---

Para más información, visita:
- 🔗 Ollama: https://ollama.ai/
- 🔗 LM Studio: https://lmstudio.ai/
- 🔗 LocalAI: https://localai.io/
- 🔗 GPT4All: https://www.nomic.ai/gpt4all/
