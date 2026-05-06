# 🎯 Prompts para Bug Bounty - Encuentra P1/P2 Rápido

Usa estas prompts en tu interfaz de auditoría para preparar reportes PRO para Intigriti/BugCrowd.

---

## 📱 PROMPTS PARA RECON (Recopilación)

### Prompt: Mapeo completo de aplicación

```
Soy ethical hacker en Intigriti auditando [URL_AQUI]

¿Cuál es el checklist completo de RECON pasivo para aplicación web?

Para CADA componente:
1. Qué buscar
2. CÓMO encontrarlo (sin ejecución de código)
3. Herramientas: cURL, browser console, etc
4. Qué indica sobre seguridad

Incluye:
- Tecnología detectada (stack)
- Endpoints identificados
- Autenticación tipo
- Métodos de entrada
- POTENCIAL attack vector
```

### Prompt: Reconnaissance API

```
Auditoría de API: [URL_API]

¿Cómo mappear completamente una API REST en recon pasivo?

1. Discover endpoints
2. Documentar parámetros
3. Autenticación identificada
4. Rate limiting found?
5. Versión API / documentación

Pasos técnicos para cada uno.
```

---

## 🔍 PROMPTS PARA TESTING (Búsqueda)

### Prompt: SQLi Discovery

```
Testing [DOMAIN] buscando SQL Injection (INTIGRITI)

Cuál es el METODOLOGÍA EXACTA:

1. IDENTIFICAR PUNTOS INYECTABLES
   - Búsqueda de parámetros: id, q, search, filter, sort, etc
   - Métodos: GET, POST, PUT, DELETE
   - Headers: User-Agent, Referer, X-Forwarded-For

2. TESTING PAYLOAD (SIN CAUSAR DAÑO)
   - Payloads básicas seguras
   - Detección de comportamiento
   - Comprobar diferencias en respuesta

3. CONFIRMAR VULN
   - Inyecciones inofensivas
   - Probar reproducibilidad
   - Rate limited?

4. DOCUMENTAR
   - Exacto parámetro vulnerable
   - Payload working
   - Respuesta diferente
   - Impacto estimado

5. PoC PARA REPORT
   - Request HTTP exact
   - Response received
   - Esta LIMITADO para no explotar
```

### Prompt: Authentication Bypass

```
Testing autenticación en [DOMAIN] - Intigriti

¿Cuál es el checklist COMPLETO para auth bypass?

1. IDENTIFICAR MECANISMO
   - ¿JWT? ¿Session cookies? ¿API Key?
   - ¿Validación lado cliente?
   - ¿Validación lado servidor?

2. TESTING JWT (Si aplica)
   - ¿Verifica firma?
   - ¿Permite algoritmo "none"?
   - ¿Redquiere algo?
   - ¿Tiempo expiración?

3. TESTING SESIÓN
   - ¿Token predecible?
   - ¿Se rota en login?
   - ¿HTTPOnly flag?
   - ¿Secure flag?
   - ¿SameSite cookie?

4. TESTING API KEY
   - ¿Key visible en JS?
   - ¿Reutilizable?
   - ¿Hardcoded?
   - ¿Versionada?

5. TESTING LÓGICO
   - ¿Cambiar parámetro user a otro?
   - ¿Cambiar ID sequential?
   - ¿Bypass con roles?

6. Para CADA bypass encontrado:
   - Request EXACTO (mostrando auth bypass)
   - Resultado (acceso sin credenciales)
   - Impacto (qué datos/acciones conseguidas)
```

### Prompt: BOLA (Broken Object Level Authorization)

```
Testing BOLA/IDOR en [DOMAIN] - Intigriti

BOLA = Cambiar ID para acceder recursos otros usuarios

Checklist:

1. IDENTIFICAR OBJETOS
   - User IDs: /api/users/123
   - Post IDs: /api/posts/456
   - Órdenes: /orders/789
   - Documentos: /docs/1011

2. COMPROBAR AUTORIZACIÓN
   - Intenta: /api/users/123 (tu usuario) → ¿funciona?
   - Intenta: /api/users/124 (otro usuario) → ¿funciona? ← BOLA
   - Intenta: /api/users/1 (admin?) → ¿funciona?

3. TIPOS DE BOLA
   - Lectura (ver datos others)
   - Escritura (modificar datos others)
   - Borrado (delete others)
   - Escalación (volverse admin)

4. DOCUMENTACIÓN FOR REPORT
   - Endpoint exacto
   - Tu ID vs otro ID
   - Diferencia en acceso
   - Datos sensibles revelados
   - Impacto: qué info leaked

5. PoC SEGURO
   - Cambio de ID visible en request
   - Response muestra acceso
   - Account target: TEST ACCOUNT (si existe)
```

### Prompt: RCE Discovery

```
Buscando Remote Code Execution en [DOMAIN]

RCE = Ejecutar comandos en servidor = P1 CRÍTICA

Vectores de RCE:

1. FILE UPLOAD
   - Subir .php/.jsp/.asp
   - Ejecutar script
   - Acceso web: /uploads/shell.php

2. DESERIALIZATION (Java/Python)
   - Payload malicioso serializado
   - Framework lo deserializa
   - Ejecuta código

3. COMMAND INJECTION
   - Parámetro en comando system()
   - Ej: ping $(whoami)

4. CODE INJECTION
   - Eval de entrada usuario
   - Template injection

TESTING SEGURO:
- NO ejecutar comandos destructivos
- NO crear backdoors
- Solo PROBAR que PUEDA ejecutar
- Usar comando "id" o "whoami" (inofensivo)
- Documentar respuesta
- NO persistencia
```

---

## 📝 PROMPTS PARA REPORTES

### Prompt: Report Writing Pro

```
Necesito redactar un REPORT PROFESIONAL para Intigriti

Mi hallazgo:
- Tipo: [SQL Injection en parámetro search]
- Ubicación: [POST /api/search]
- Impacto: [Acceso a BD, robo de usuarios]
- PoC: [Payload ' UNION SELECT...]

Redacta el reporte EN INGLÉS profesional:

ESTRUCTURA:
1. Resumen ejecutivo (2-3 líneas)
2. Severidad (P1/P2 con CVSS)
3. Descripción técnica
4. Pasos reproducción (numbered list)
5. Evidencia (screenshots)
6. Impacto (business + technical)
7. Corrección recomendada
8. Timeline sugerida

TONO: Profesional, técnico, SIN exageración.
LONGITUD: Completo pero conciso.
```

### Prompt: Plantilla de Report Genérica

```
Ayúdame a crear plantilla de reporte que siempre funciona en Intigriti:

Estructura:
□ Title (claro, indica vulnerabilidad tipo)
□ Severity (P1/P2 justificado)
□ Summary (2-3 líneas impacto)
□ Technical Description  
□ Steps to Reproduce (numbered, claras)
□ Proof of Concept (safe but proves vuln)
□ Impact (data/systems at risk)
□ Remediation (cómo fixear)

Para CADA sección:
- Exact wording que funciona
- Length recomendada
- What to include/avoid
- Examples
```

---

## 🎯 PROMPTS TEMÁTICAS

### Prompt: P1 en Modern Stack

```
¿Cuáles son P1 REALES en aplicaciones modern?

Stack: JavaScript/React/Node.js/MongoDB
¿Qué buscar?

1. SPECIFICO PARA ESTE STACK
   - Vulnerabilidades típicas
   - Configuración insegura común
   - Patrones malos en Node
   - Errores Mongo
   - React security issues

2. DETECTARLOS EN 1 HORA
   - Parámetros buscar
   - Payloads específicas
   - Response patterns
   - Tools: ZAP, Burp, VS Code

3. EXACTO WORDING para reporte
   - Cómo describir para cliente entienda
   - Corrección específica para node/react
```

### Prompt: P2 Rápidas (Ganar dinero rápido)

```
¿P2 COMUNES que encontrar en 1-2 horas/programa?

Objetivo: €300-500 rápido sin gastar 8 horas

P2 Candidates:
1. Weak password policy
2. Missing CSRF tokens
3. XSS (reflected)
4. API rate limiting ausente
5. Information disclosure
6. Etc

Para CADA una:
- Cómo detectarla en 15 min
- Validar es real (no falso positivo)
- Report template
- Bounty típico: €X
```

### Prompt: Checklist por Tecnología

```
CHECKLIST P1 específico para:

Tecnología: [Ruby on Rails / Django / Laravel / .NET]

¿Cuáles son vulnerabilidades TÍPICAS para este framework?

Para CADA común vulnerability:
1. Cómo aparece en este framework
2. Parámetros a probar
3. Payloads específicas
4. Herramienta mejor
5. Response pattern si vulnerable
6. Como reportar con credibilidad

Ejemplo para Rails:
- Mass assignment bugs
- Rails-specific auth issues
- Etc.
```

---

## 💡 PROMPTS ESTRATÉGICAS

### Prompt: Análisis rápido de programa

```
Voy a añadir este programa a mi lista Intigriti:
[Nombre programa]
[URL web]

¿Vale la pena? Análisis:

1. DIFICULTAD (Scoring 1-10)
   - Scope size
   - Complejidad técnica
   - Competencia típica
   - Time to P1

2. PROFITABILIDAD (Scoring 1-10)
   - Bounty típicos visibles
   - Recompensas pagadas
   - Frecuencia

3. RECOMMENDATION
   - ¿Sí / No / Maybe?
   - Mejor approach
   - Tiempo estimado para report

4. KILLER FEATURES to look for
```

### Prompt: Time Management

```
Tengo 10 horas/week para bug bounty.
¿Cómo optimizo?

Tengo 3 programas favoritos:
- [Program A]
- [Program B]  
- [Program C]

¿Cómo distribuir tiempo?
- Horas por programa
- Qué buscar en cada una
- Goal de reports/week
- Revenue target
```

---

## 🚀 PROMPTS AVANZADAS

### Prompt: Cadenas de Vulnerabilidades

```
¿Cómo encontrar CADENAS que suben pago?

Ejemplo: Vuln A + Vuln B = RCE total

1. IDENTIFICAR POSIBILIDADES
2. COMBO típicas que venden bien
3. TESTING METHODOLOGY
4. REPORT como "High value chain"
```

### Prompt: Zero Days responsables

```
¿Cómo reportar "nuevo tipo" de vuln en Intigriti?

No es SQL Injection típica, es variante nueva...
- RESPONSABLE disclosure
- CLEAR documentation  
- EDUCATIVO pero não explotable
```

---

## ✅ PLANTILLAS LISTAS PARA COPIAR

### Template 1: SQL Injection Report

```
[COPY PASTE EN INTIGRITI]

**Title:** SQL Injection in POST /api/search parameter

**Severity:** P1 - Critical (CVSS 9.8)

**Summary:**
Unsanitized user input in the 'query' parameter allows SQL injection.
Authenticated attacker can access entire database including user credentials.

**Description:**
The /api/search endpoint accepts POST requests with a 'query' parameter
that is directly concatenated into SQL without prepared statements.

**Steps to Reproduce:**
1. Navigate to [domain]/search
2. Open Burp Suite
3. Intercept POST request
4. Modify query param: ' UNION SELECT 1,2,3--
5. Observe database structure in response

**Proof of Concept:**
[SCREENSHOT SHOWING SQL ERROR REVEALING TABLE NAMES]

**Impact:**
- Complete database access
- User credentials exposure
- Data modification possible
- GDPR violation

**Remediation:**
Use prepared statements instead of string concatenation.

**Timeline:**
Fix expected within 7 days.
```

### Template 2: BOLA Report

```
**Title:** Broken Object Level Authorization - Access others accounts

**Severity:** P1 - Critical

**Description:**
By incrementing the user ID in /api/profile API endpoint,
any user can view another user's profile data.

**Reproduce:**
1. Login as test@example.com
2. Go to /api/profile?userid=123 (your ID)
3. Returns your data ✓
4. Try /api/profile?userid=124 (another user)
5. Returns THEIR data ✗ (should be forbidden)

**Data Exposed:**
- Full name
- Email
- Phone number
- Address
- Payment methods
```

---

## 📱 ACCESO DESDE TU IA LOCAL

```bash
# Copia cualquier prompt de arriba
# Pégalo en tu interfaz audit:
bash start-audit.sh
http://localhost:8001/audit-interface.html

# O úsalo como referencia para escribir el tuyo
# IA te ayuda a:
- Refinar técnicas
- Mejorar reportes
- Brainstorm cadenas
- Preparar PoC
```

---

**¡A comzar a subir signal! 🚀**

*Recuerda: responsabilidad completa sobre los reportes*

*Última actualización: May 2026*
