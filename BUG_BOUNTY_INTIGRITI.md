# 🎯 Guía de Bug Bounty - Optimizar tu Signal en Intigriti

## ¿QUÉ ES "SIGNAL"?

Signal en Intigriti es tu **reputación y credibilidad**:

```
📊 FACTORES QUE SUBEN SIGNAL:
✓ Reportes de calidad alta aceptados
✓ Vulnerabilidades P1/P2 encontradas
✓ Velocidad de respuesta a cliente
✓ Seguimiento profesional
✓ Reportes bien documentados
✓ CVE obtenidos
✓ Recompensas pagadas

📉 FACTORES QUE BAJAN SIGNAL:
✗ Reportes duplicados
✗ No responder a Q&A del cliente
✗ Reportes incompletos
✗ Vulnerabilidades falsas
✗ Falta de documentación
```

---

## 🚀 ESTRATEGIA PARA SUBIR SIGNAL RÁPIDO

### NIVEL 1: Preparación (Semana 1)

```
1. PERFIL INTIGRITI
   □ Foto profesional (tu cara o avatar consistente)
   □ Bio completa: País, experiencia, especialidades
   □ Links: GitHub, Twitter/X, portfolio
   □ Certificaciones si tienes (CEH, OSCP, etc)
   □ Experiencia: años haciendo bug bounty

2. PERFIL BUGCROWD (paralelo)
   □ Mismo perfil, misma foto
   □ Link a ti mismo
   □ Consistencia = confianza

3. HERRAMIENTAS LISTAS
   □ Burp Suite Community (gratuito)
   □ OWASP ZAP
   □ GitHub codQL
   □ VS Code + extensiones de seguridad
```

### NIVEL 2: Programas a Elegir (Semana 1-2)

```
INTIGRITI: Elige programas según tu fortaleza

🎯 RECOMENDADO PARA PRINCIPIANTES:
- España/Europa (menos competencia)
- Scope pequeño (5-10 dominios max)
- Severidad P1/P2 visible en reportes anteriores
- Programa PÚBLICO (práctica antes de private)

🎯 ÉVITA INICIALMENTE:
- Mega corporaciones (Google, Microsoft, Amazon)
- Scope enorme (100+ dominios)
- Competencia feroz
- Low bounty + high difficulty

💡 ESTRATEGIA: 
1. Comienza con 3-5 programas europeos pequeños
2. Consigue 2-3 reportes ACEPTADOS
3. Signal sube automáticamente
4. Accede a mejores programas
5. Repetir
```

### NIVEL 3: Búsqueda Eficiente (Semana 2-4)

```
METODOLOGÍA P1/P2 RÁPIDAS:

1. RECOPILATORIA (30% tiempo)
   - Mapear todos los endpoints
   - Documentar autenticación
   - Identificar tecnología (WhatRuns, BuiltWith)
   - Revisar públicamente: robots.txt, .git expuesto, etc

2. TESTING SISTEMÁTICO (60% tiempo)
   
   CHECKLIST P1 (Máxima urgencia primero):
   ✓ SQL Injection
     - Parámetros: id, q, search, filter, sort
     - Métodos: GET, POST, PUT
     - Inyectar: ' OR '1'='1, 1' UNION SELECT, etc
     
   ✓ Authentication Bypass
     - ¿Validar JWT sin firma?
     - ¿Regenerar sesión?
     - ¿Rate limiting en login?
     - ¿Números de ID secuencial?
     
   ✓ RCE (Remote Code Execution)
     - Upload de archivos → .php, .jsp
     - Deserialization (Java, Python)
     - Command injection
     
   ✓ Broken Access Control
     - Cambiar ID: /user/123 → /user/456
     - Cambiar admin: ?admin=true
     - Acceder recursos otros usuarios
     
   ✓ Sensitive Data Exposure
     - Credenciales en response
     - PII (nombres, emails, SSN)
     - Keys de API

3. VALIDACIÓN (10% tiempo)
   - Reproducible? (probar 2 veces)
   - Documentado? (pasos claros)
   - Impacto? (¿realmente es P1?)
```

---

## 📝 CÓMO ESCRIBIR REPORTES QUE ACEPTEN

### Estructura Ganadora

```
═══════════════════════════════════════════════════

TÍTULO
SQL Injection en endpoint POST /api/search - Acceso a BD completa

SEVERIDAD
P1 - Crítica (CVSS 9.8)

DESCRIPCIÓN
El endpoint /api/search no valida el parámetro 'query', permitiendo 
inyección SQL no autenticada. Esto permite acceso a toda la base de datos 
incluidos datos de usuarios.

═══════════════════════════════════════════════════

IMPACTO
- Acceso no autorizado a base de datos entera
- Exfiltración de datos personales de usuarios
- Potencial modificación/borrado de datos
- Pérdida de confidencialidad, integridad, disponibilidad
- Cumplimiento GDPR/CCPA comprometido

═══════════════════════════════════════════════════

VULNERABILIDAD TÉCNICA

Endpoint: POST /api/search
Parámetro afectado: query
Técnica: UNION-based SQL Injection
Autenticación requerida: NO
Impacto: Lectura/Escritura de datos

LOCACIÓN EN CÓDIGO (si tienes acceso):
/src/search/SearchController.php línea 45:
    $query = "SELECT * FROM articles WHERE title LIKE '%" . $_POST['query'] . "%'";
    
⚠️ NO usa prepared statements

═══════════════════════════════════════════════════

REPRODUCCIÓN (PASOS CLAROS)

1. Navega a: https://ejemplo.com/search
2. En campo de búsqueda, ingresa:
   ' UNION SELECT 1,username,password,4,5,6 FROM users--
3. En resultados verás:
   - Todos los usernames
   - Todas las contraseñas (en plaintext o hashed)

PoC seguro (no machete pero sí reproducible):
   POST /api/search HTTP/1.1
   Content-Type: application/json
   
   {
     "query": "' UNION SELECT 1,2,3--"
   }

Respuesta revela estructura de tabla.

═══════════════════════════════════════════════════

EVIDENCIA

[SCREENSHOT 1: Respuesta normal]
[SCREENSHOT 2: Con inyección - datos revelados]
[VIDEO CORTO: 30 seg demostrando vuln]

═══════════════════════════════════════════════════

CORRECCIÓN RECOMENDADA

VULNERABLE (Actual):
    $query = "SELECT * FROM articles WHERE title LIKE '%" . $_POST['query'] . "%'";

SEGURO (Propuesto):
    $stmt = $pdo->prepare("SELECT * FROM articles WHERE title LIKE ?");
    $stmt->execute(['%' . $_POST['query'] . '%']);
    $results = $stmt->fetchAll();

O usar ORM:
    $results = Article::where('title', 'LIKE', '%' . $search . '%')->get();

═══════════════════════════════════════════════════

RECOMENDACIONES ADICIONALES

1. Implementar WAF (ModSecurity)
2. Input validation + sanitization
3. Rate limiting en API
4. Logging de queries sospechosas
5. Security training para devs

═══════════════════════════════════════════════════

TIMELINE
- Reportado: 2026-05-06
- Necesario fix: Esta semana
- Disclosure público: 90 días si no hay respuesta

═══════════════════════════════════════════════════
```

---

## 🎯 TIPS PRO PARA INTIGRITI

### BEFORE ENVIAR REPORTE

```
☑️ CHECKLIST ANTES DE SUBMIT

□ ¿Es realmente P1/P2? (No reporting vulnerabilidades bajas)
   Si es P3/P4, solo reporta si ES BUENA
   
□ ¿Reproducible 100%? (Prueba 2-3 veces)

□ ¿Documentada bien? (Alguien no técnico entiende)

□ ¿Impacto claro? (Cuantifica: $$$, usuarios, datos)

□ ¿No es duplicado? (Busca en reportes anteriores)

□ ¿Código vulnerable mostrado? (Si tienes acceso)

□ ¿Screenshots/video? (Valen oro)

□ ¿Corrección propuesta? (Demuestra expertise)

□ ¿Tono profesional?
   ❌ NO: "dude esto está roto lol"
   ✓ SÍ: "Identificamos SQL Injection en endpoint X debido a [razón técnica]"
```

### DESPUÉS DE ENVIAR

```
⏱️ TIMING CRÍTICO

Día 1-3: 
  - Cliente lee reporte
  - Puede pedir detalles
  - RESPONDE RÁPIDO (< 2 horas es oro)

Día 3-7:
  - Cliente reproduce
  - Puede pedir PoC mejor
  - Mantén profesionalismo

Día 7-14:
  - Cliente comienza fix
  - Evita presionar
  - Ofrece ayuda técnica si pide

Día 14-30:
  - Fix publicado
  - Pago procesado
  - Tu signal SUBE 📈
```

---

## 💰 CÓMO MAXIMIZAR RECOMPENSAS

### APPROACH 1: Cantidad + Velocidad

```
META: 3 reportes P3/P2 por semana
TIEMPO: 5-10 horas/día
INGRESOS: €300-1000/semana

ESTRATEGIA:
- Programas europeos pequeños (menos competencia)
- Vulnerabilidades comunes (bien documentadas)
- Reportes rápidos pero completos
- Enfoque volumen
```

### APPROACH 2: Calidad + Profundidad  

```
META: 1-2 reportes P1 por mes
TIEMPO: 20+ horas/proyecto
INGRESOS: €2000-5000/mes

ESTRATEGIA:
- Elige programa premium
- Research profundo
- Cadenas de vulnerabilidades (A+B = crítico)
- Reportes IMPECABLES
- Potencialmente CVE
```

### APPROACH 3: MIXTO (RECOMENDADO)

```
COMBO:
- 70% tiempo: Búsqueda sistemática P2/P3 rápidas
- 30% tiempo: 1-2 programas premium investigación profunda

META: €500-1500/mes como principiante
      €2000-5000/mes después de 6 meses
      €5000+/mes con reputación sólida
```

---

## 🔍 PROGRAMAS RECOMENDADOS PARA PRINCIPIANTES

### EN INTIGRITI (EUROPA - MENOS COMPETENCIA)

```
🇪🇸 ESPAÑA:
- Grupo Planeta (**** Bounty, scope pequeño)
- Telefónica (bugs web app)
- BBVA (fintech, buenas recompensas)

🇩🇪 ALEMANIA:
- SAP Security (muy bien pagado)
- Deutsche Telekom
- Zalando (ecommerce)

🇳🇱 HOLANDA:
- ING (servicios financieros)
- Booking.com (complejidad media)
- KPN (telecom)

🇧🇪 BÉLGICA:
- Proximus (telecom)

🎯 BUSCA PROGRAMAS CON:
✓ 500-2000 reportes históricos (prove existencia)
✓ Recompensas visibles (€500-2000 por P1)
✓ Tiempo respuesta < 7 días
✓ público o al menos low/medium competencia
```

---

## 📊 ESPECIALIDADES POR INGRESOS

### ¿EN QUÉ ESPECIALIZAR PARA GANAR MÁS?

```
💲 LOW DIFFICULTY, LOW PAY
- XSS (Cross-site Scripting)
- CSRF (Cross-site request forgery)
- Información disclosure
Ingresos: €50-300/reporte

💲💲 MEDIUM DIFFICULTY, MEDIUM PAY
- Authentication bugs
- Broken access control
- API issues
- Configuración insegura
Ingresos: €300-1000/reporte

💲💲💲 HIGH DIFFICULTY, HIGH PAY (MÁS COMPETENCIA)
- SQL Injection
- Remote Code Execution
- Insecure deserialization
- Business logic flaws complejos
Ingresos: €1000-5000+/reporte

🏆 ESPECIALISTA = MÁS DINERO
Si te especializas en una tecnología:
- Ruby on Rails bugs
- Node.js vulnerabilities
- Java Spring Framework
- .NET/C# security issues

Clientes te buscan por expertise = mejor paga + menos competencia
```

---

## ⭐ CÓMO SUBIR SIGNAL RÁPIDO (MI ESTRATEGIA)

### SEMANAS 1-2: BUILD MOMENTUM

```
1. Elige 3 programas TÜC en Intigriti
2. Busca 5-10 reportes en total
3. Envía 3-5 reportes P2/P3 bien hechos
4. RESPONDE RÁPIDO a cualquier pregunta
5. Meta: 2-3 reportes ACEPTADOS

RESULTADO: Signal básico ✓ → Acceso a más programas
```

### SEMANAS 3-4: CONSOLIDATE

```
1. Ya tienes 2-3 reportes aceptados = credibilidad
2. Elige 1-2 programas premium
3. Research más profundo
4. Busca 1 P1 de calidad
5. Envía reports menos frecuentes pero MEJORES

RESULTADO: Reputación profesional ✓ → Mejor paga
```

### MESES 2-3: SPECIALIZE

```
1. Ya tienes experiencia
2. Ahora SPECIALIZA en una tecnología
3. O en una industria (fintech, healthcare)
4. Tus reports son ahora de experto
5. Clientes pecan mejor por expertise

RESULTADO: 🌟 Top Hacker = Ingresos consistentes altos
```

---

## 🛠️ SETUP TÉCNICO ÓPTIMO

### HERRAMIENTAS RECOMENDADAS (GRATIS/PAGADAS)

```
ESENCIAL (Gratis):
✓ Burp Suite Community
✓ OWASP ZAP
✓ VS Code + extensions
✓ Git + GitHub

RECOMENDADO (Freemium):
✓ Burp Suite Professional ($399/año - VALE)
✓ GitHub Copilot ($20/mes - acelera análisis)
✓ Snyk (dependencias)

WORKFLOW:
1. Firefox + Burp Suite (interceptar traffic)
2. VS Code (código analysis)
3. GitHub (guardar payloads, scripts)
4. Notion/Obsidian (documentar findings)
```

---

## 📈 TRACKING TU PROGRESO

### MÉTRICAS QUE IMPORTAN

```
SEMANA 1-2:
[ ] Reportes enviados: ___
[ ] Reportes aceptados: ___
[ ] Dinero ganado: €___
[ ] Signal score: ___/100

SEMANA 3-4:
[ ] Reports enviados: ___
[ ] Ratio acepta: __% (meta: >80%)
[ ] Dinero ganado: €___
[ ] Signal score: ___/100

OBJETIVO 3 MESES:
🎯 10-15 reportes aceptados
🎯 (Al menos 2-3 P1 o muy buenos P2)
🎯 €1000-2000 ganados
🎯 Signal score: 70+/100
🎯 Invitación a programas privados
```

---

## ⚖️ RECORDATORIO: ÉTICO Y LEGAL

```
TÚ ESTÁS:
✓ En Intigriti/BugCrowd = AUTORIZADO
✓ Buscando bugs que quieren encontrar
✓ Reportando responsablemente
✓ Ganando dinero LEGALMENTE

= LEGAL Y ÉTICO ✓
= Respetado profesionalmente ✓
= Carrera legítima ✓
```

---

## 🎓 RECURSOS PARA MEJORAR

```
LEARNING RESOURCES:

Intigriti Academy (Gratuito)
- Cursos de hacking ético
- Guías de reportar
- Webinars de top hackers

PortSwigger Web Security Academy (Gratuito)
- SQL Injection course
- Authentication bypasses
- API security

HackTheBox (Freemium)
- Máquinas vulnerable
- Práctica realista

OWASP Top 10
- Las 10 vulnerabilidades web más comunes
- Cómo testearlas
- Cómo reportarlas
```

---

**¡Bienvenido al lado ético del hacking! 🛡️**

Usa tu IA local para mejorar tus reports, practicar writing, y preparar prompts para encontrar bugs.

*Última actualización: May 2026*
