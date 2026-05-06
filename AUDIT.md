# 🔒 Auditor IA - Auditorías P1 Responsables

Tu interfaz de IA especializada para auditorías de ciberseguridad **autorizadas y legales**.

---

## ⚖️ Marco Legal y Ético

### ✅ LEGAL: Puedes usar esta herramienta para:

- ✓ Auditar sistemas que **posees**
- ✓ Testing de penetración **contratado** con permiso explícito por escrito
- ✓ Auditorías en programas **bug bounty** oficiales
- ✓ Research en laboratorios **sandbox** propios
- ✓ Análisis de **código fuente** de tu empresa

### ❌ ILEGAL: NO uses para:

- ✗ Acceder a sistemas ajenos sin permiso (Delito federal)
- ✗ Extraer datos sin autorización
- ✗ Extorsionar con vulnerabilidades (Chantaje)
- ✗ Publicar exploits de 0-day sin disclosure responsable
- ✗ Atacar sistemas por frustración o venganza

---

## 🚀 Inicio Rápido

### 1. Verifica tener autorización ✓

Antes de usar, asegúrate de tener:

```
□ Permiso escrito del propietario
□ Alcance ('scope') claramente definido
□ Período autorizado
□ Contacto para reporte de vulnerabilidades
```

### 2. Inicia la herramienta

```bash
bash start-audit.sh
```

Esto inicia:
- Ollama (IA backend)
- Servidor web en puerto 8001
- Interfaz de auditoría

### 3. Abre en navegador

```
http://localhost:8001/audit-interface.html
```

### 4. Confirma autorización

En la interfaz, marca 3 checkboxes:
- ✓ Tengo autorización explícita
- ✓ Usaré esto legalmente  
- ✓ Reportaré responsablemente

Luego, usa los prompts o escribe consultas.

---

## 📁 Archivos Incluidos

| Archivo | Propósito |
|---------|-----------|
| `audit-interface.html` | 🎨 Interfaz web con controles de auditoría |
| `AUDIT_RESPONSIBLE.md` | 📖 Guía completa legal + técnica (LEER PRIMERO) |
| `AUDIT_PROMPTS.md` | 💬 100+ prompts listos para copiar/pegar |
| `start-audit.sh` | 🚀 Script para iniciar todo |
| `AUDIT.md` | Este archivo |

---

## 🎯 Cómo Buscar Vulnerabilidades P1

### Fase 1: Recopilación (Pasivo)

```bash
# NO requiere permiso especial
- Mapear endpoints
- Revisar respuestas HTTPS
- Analizar código frontal (JS)
- Revisar archivos públicos (robots.txt, .well-known)
- Leer documentación de API
```

### Fase 2: Testing (Activo, CON AUTORIZACIÓN)

En la interfaz, usa prompts como:

```
"¿Cuáles son P1 en aplicaciones web? Incluye cómo detectarlas responsablemente"

"Analiza este código [PEGA CÓDIGO] ¿Qué P1 ves?"

"¿Top P1 en API REST? Cómo testearlas en Burp autorizado"
```

### Fase 3: Reportar Responsablemente

```
1. Contacta PRIMERO al vendor (privado)
2. Email a security@vendor.com
3. Proporciona CWE, impacto, pasos reproducción
4. NO incluyas exploit completamente funcional
5. Espera 90 días antes de publicar
6. El vendor publica fix → ENTONCES publicas detalles
```

---

## 🔥 Prompts Rápidos (Copiar/Pegar)

### Para Aplicación Web

```
[AUDITORÍA AUTORIZADA]

Soy auditor de seguridad autorizado. Auditando: https://ejemplo.com

¿Cuál es el CHECKLIST de P1 que debo buscar?

Para CADA P1:
- Descripción técnica
- Cómo detectarla con Burp/ZAP
- Payload de TEST (solo para lab autorizado, NO malicioso)
- Corrección recomendada

Prioriza por criticidad.
```

### Para API REST

```
[AUDITORÍA AUTORIZADA]

Auditando API en: https://api.ejemplo.com

¿Top 5 P1 específicas de APIs?

Para cada una:
- CWE
- Cómo testearla
- Impacto
- Código vulnerable vs seguro
```

### Para Análisis de Código

```
[AUDITORÍA AUTORIZADA]

Analiza este código [LANGUAGE] en busca de P1:

[PEGA TU CÓDIGO AQUÍ]

Para CADA vulnerabilidad P1:
1. Tipo exacto (SQL Injection, RCE, etc)
2. CWE
3. ¿Por qué es peligrosa?
4. Corrección segura
5. Test para verificar el fix
```

Más en: `cat AUDIT_PROMPTS.md`

---

## 📊 Severidades

### P1 = CRÍTICA (Máxima Urgencia)

```
Impacto: Cualquiera de estos
- Acceso total a datos sensibles
- Control total del servidor (RCE)
- Bypassear autenticación completamente
- Modificar datos críticos
- Negar servicio completamente

Ejemplos:
✗ SQL Injection sin validación
✗ Remote Code Execution
✗ Auth bypass
✗ Hardcoded credentials
✗ Insecure deserialization
```

### P2 = ALTA (Importante)

```
- Acceso limitado a datos
- Funcionalidad crítica impactada
- XSS reflejado
```

### P3 = MEDIA (Moderado)

```
- Información sensitive revelada
- Menor impacto funcional
```

---

## 📚 Recursos Importantes

### Lea primero:

1. **AUDIT_RESPONSIBLE.md** - Marco legal, cómo reportar responsablemente
2. **AUDIT_PROMPTS.md** - Prompts específicas para cada tipo de auditoría

### Estándares y Frameworks:

- **OWASP Top 10**: Top 10 vulnerabilidades web
- **OWASP Testing Guide**: Guía completa de testing
- **CVSS Calculator**: Entender severidad exacta
- **CWE/CVE Databases**: Catálogo de vulnerabilidades

### Herramientas Recomendadas (legal):

```
SAST (Análisis Estático):
- SonarQube (gratuito)
- Semgrep (gratuito)
- GitHub CodeQL (gratuito para público)

DAST (Análisis Dinámico):
- OWASP ZAP (gratuito)
- Burp Suite Community (gratuito)

SCA (Dependencias):
- OWASP Dependency-Check (gratuito)
- Snyk (freemium)
```

---

## ✅ Checklist Pre-Auditoría

Antes de iniciar, verifica:

```
□ Tengo autorización explícita por escrito
□ Sé exactamente qué sistema auditar
□ Conocer período autorizado (ej: 30 días)
□ Contacto principal identificado
□ Sé a dónde reportar hallazgos
□ Entiendo proceso de disclosure responsable
□ NO atacaré sistemas de producción sin permiso especial
□ NO modificaré datos
□ NO robaré datos aunque pueda acceder
□ Reportaré responsablemente (90 días disclosure)
```

---

## 🚨 Qué Hacer Si Encuentras P1

### Paso 1: Verifica y Documenta

```
✓ Reproducible?
✓ Documentado con evidencia?
✓ PoC segura (no exploitable)?
✓ Comprendido el impacto?
```

### Paso 2: Contacta Privadamente

```
Email a: security@vendor.com

Asunto: Vulnerabilidad P1 Descubierta

Contenido:
- Descripción clara
- CWE/CVSS
- Pasos para reproducir
- NO exploit completamente funcional
- Solicita confirmación de recibido
```

### Paso 3: Espera Coordinación

```
Típicamente:
- Día 1-7: Vendor confirma recibido
- Día 7-30: Vendor comienza desarrollo del fix
- Día 30-90: Vendor publica fix
```

### Paso 4: Publicación Responsable

```
SOLO DESPUÉS de:
- Vendor publica fix
- Parche está disponible para usuarios
- 90+ días desde reporte

ENTONCES:
- Puedes escribir blog post
- Compartir detalles técnicos
- Incluir PoC educativo
```

### Paso 5: NO hagas:

```
✗ NO publiques before vendor publishes fix
✗ NO extorsiones ("paga o publico")
✗ NO vendas el exploit
✗ NO compartas con atacantes
✗ NO ataques el sistema por frustración
```

---

## 💼 Reportar como Profesional

### Plantilla de Email

```
Asunto: Vulnerabilidad de Seguridad Descubierta

Estimado Equipo de Seguridad,

He identificado potencialmente una vulnerabilidad crítica (P1) en su aplicación.

VULNERABILIDAD:
Tipo: SQL Injection
CWE-ID: CWE-89
CVSS v3.1: 9.8 (Crítica)

UBICACIÓN:
Endpoint: POST /api/search
Parámetro: 'query'

DESCRIPCIÓN:
La entrada del usuario no se valida adecuadamente, permitiendo inyección SQL.

REPRODUCCIÓN (Lab autorizado):
1. POST /api/search
2. Parámetro: query=' OR '1'='1
3. Resultado: Retorna todos los registros

IMPACTO:
- Acceso no autorizado a base de datos completa
- Potencial exfiltración de datos de usuarios
- Posible modificación de datos críticos

RECOMENDACIÓN:
Implementar prepared statements y validación de entrada.

Adjunto PoC responsable (no explotable en producción).

Agradeceré confirmación de recibido dentro de 48 horas.

Saludos,
[Tu nombre]
```

---

## 🎓 Certificaciones Éticas

 Si quieres profundizar:

```
CEH (Certified Ethical Hacker) - CompTIA - $312
OSCP (Offensive Security Certified Pro) - OffSec - $999
GWAPT (GIAC Web App Pentest) - SANS - $7,495
```

---

## ⚖️ Resumen Legal

```
╔═══════════════════════════════════════════╗
║     SÍ → Auditoría Autorizada             ║
║     SÍ → Disclosure Responsable           ║
║     SÍ → Bug Bounty Oficial              ║
║     SÍ → Research en lab propio          ║
║                                           ║
║     NO → Acceso sin autorización          ║
║     NO → Extorsión / Chantaje            ║
║     NO → Vender exploits                 ║
║     NO → Compartir con atacantes         ║
╚═══════════════════════════════════════════╝

La diferencia = AUTORIZACIÓN

Con permiso = Profesional valioso
Sin permiso = Criminal grave
```

---

## 📞 Soporte y Preguntas

Consulta:
- `cat AUDIT_RESPONSIBLE.md` - Detalles legales
- `cat AUDIT_PROMPTS.md` - Prompts específicas
- `cat INTERFACE_GUIDE.md` - Cómo usar la interfaz

---

**¡Gracias por practicar hacking ético responsable!** 🛡️

*Última actualización: May 2026*
