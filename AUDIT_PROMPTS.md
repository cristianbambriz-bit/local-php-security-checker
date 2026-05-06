# Prompts Especializados para Auditorías P1 Responsables

Este archivo contiene prompts listos para usar en la interfaz de auditoría.

---

## 📋 CATEGORÍA: TOP 10 OWASP VULNERABILITIES

### Prompt: Explicar OWASP Top 10 2024
```
Como auditor de seguridad autorizado, necesito entender las vulnerabilidades OWASP Top 10 2024.

Para CADA vulnerabilidad proporciona:
1. Descripción técnica
2. CWE asociado
3. CVSS Score típico
4. Cómo detectarla en tests autorizados
5. Código vulnerable vs seguro (lado a lado)
6. Corrección recomendada SEGURA

Prioriza por peligro actual (P1 primero).
```

### Prompt: SQL Injection Deep Dive
```
[AUDITORÍA AUTORIZADA]

Necesito entender SQL Injection (CWE-89) para audit de mi aplicación web.

Proporciona:
1. Tipos de SQL Injection (Union-based, Blind, Time-based, Out-of-band)
2. Payloads de PRUEBA (para lab autorizado)
3. Cómo detectarla:
   - Entrada del usuario
   - Funciones peligrosas (query concatenation)
   - Falta de prepared statements
4. Inyecciones comunes a buscar:
   ' OR '1'='1
   admin' --
   1' UNION SELECT NULL--
5. Corrección en [SQL/MySQL/PostgreSQL]

SOLO para tests autorizados.
```

### Prompt: Authentication Bypass
```
[AUDITORÍA AUTORIZADA]

Auditoría de mecanismo de autenticación buscando P1 (bypass crítico).

Problemas a verificar:
1. ¿Validar token JWT correctamente? (sin validar firma?)
2. ¿Verificar autorización por rol?
3. ¿Regenerar ID de sesión?
4. ¿Rate limiting en login?
5. ¿Contraseña en plaintext?
6. ¿Default credentials?
7. ¿Lógica de "remember-me" segura?

Para CADA vulnerabilidad P1:
- Cómo verificarla en Burp/ZAP
- Impacto
- Corrección
```

---

## 🔍 CATEGORÍA: TESTING TÉCNICO

### Prompt: Plan de Testing para API REST
```
Diseña plan de auditoría P1 para API REST autorizada.

Incluye:

1. FASE RECOPILATORIA
   - Mapear endpoints
   - Identificar autenticación
   - Descubrir datos sensibles
   - Revisar logs de error (info disclosure)

2. FASE DE TESTING
   - Inyección (SQL, NoSQL, LDAP)
   - Autenticación/Autorización
   - Broken object level authorization (BOLA)
   - Mass assignment
   - Información expuesta en errores
   - Rate limiting ausente
   
3. EXPLOTACIÓN RESPONSABLE (PoC)
   - Usar credenciales de test SOLO
   - NO modificar datos reales
   - NO acceder a datos otros usuarios
   - Reproducible pero no peligrosa

4. REPORTE
   - Para reporte confidencial
```

### Prompt: Análisis de Código Vulnerable
```
Analiza este código VULNERABLE y encuentra P1:

[PEGAR CÓDIGO AQUÍ]

Para CADA vulnerabilidad P1:
1. CWE asociado
2. ¿Por qué es peligrosa?
3. ¿Cómo explotarla? (solo concepto, apta para PRUEBA)
4. CORRECCIÓN SEGURA
5. Testing para verificar el fix

SOLO para análisis autorizado de código TUYO.
```

---

## 📱 CATEGORÍA: MOBILE APP SECURITY

### Prompt: Top vulnerabilidades P1 en Apps Móviles
```
¿Cuáles son P1 en aplicaciones móviles iOS/Android?

Para CADA una:
1. Descripción
2. Detectarla con Frida/Burp
3. Código vulnerable
4. Código seguro
5. OWASP Mobile Top 10 categoría

Prioriza severity = P1 solo (máxima criticidad).
```

---

## 🏭 CATEGORÍA: INFRASTRUCTURE SECURITY

### Prompt: Auditoría de Configuración AWS
```
[AUDITORÍA AUTORIZADA - CUENTA AWS PROPIA]

¿Qué configuraciones P1 son típicamente mal hechas en AWS?

1. Buckets S3 públicos por error
2. Security groups demasiado abiertos (0.0.0.0/0)
3. RDS sin encriptación
4. CloudTrail deshabilitado
5. MFA no enforcement
6. IAM permissions excesivas
7. Secrets en variables ENV

Para CADA riesgo P1:
- Cómo verificarlo
- Comandos AWS CLI para detectar
- Corrección
- Automatizar chequeo (script)
```

---

## 🎯 CATEGORÍA: CASOS REALES ANONIMIZADOS

### Prompt: Caso de estudio: P1 del mundo real
```
Explicar caso de VULNERABILIDAD P1 DEL MUNDO REAL (sin nombres):

- Descripción del ataque
- Técnica usada (ej: SQL Injection)
- Impacto (cuantos datos comprometidos)
- Cómo la empresa NA lo detectó
- Lecciones aprendidas
- Cómo prevenirlo

Anonimizar completamente.
```

---

## 📊 CATEGORÍA: SCREENING Y PRIORIZACIÓN

### Prompt: CVSS Calculator Helper
```
Necesito entender CVSS 3.1 para mis hallazgos P1.

Explica cada métrica:
- Base Score vs Temporal vs Environmental
- Attack Vector (AV)
- Attack Complexity (AC)
- Privileges Required (PR)
- User Interaction (UI)
- Scope (S)
- Confidentiality/Integrity/Availability Impact

Ejemplo práctico:
- SQL Injection sin autenticación requerida = CVSS 9.8
- ¿Por qué?
```

### Prompt: Priorizar vulnerabilidades por riesgo
```
Tengo estos P1 hallados en auditoría:
1. SQL Injection en API de users
2. RCE en upload de archivos  
3. Authentication bypass en admin panel
4. Hardcoded credentials en GitHub

¿Cuál atacar PRIMERO?
- Por impacto
- Por facilidad de fix
- Por viabilidad de ataque
- Por datos comprometidos
```

---

## 💬 CATEGORÍA: COMUNICACIÓN CON CLIENTE

### Prompt: Plantilla de ejecutivo para gerencia
```
Redacta resumen ejecutivo (no técnico) de auditoría P1 para:
- CEO/Gerencia no técnica
- Board de directores
- Stakeholders

Incluir:
- Resumen en lenguaje simple
- Impacto de negocio
- Recomendaciones urgentes
- Timeline para fix
- Costo estimado del remedio
- Riesgo si NO se corrige

Mantener profesional, urgencia clara, SIN pánico.
```

### Prompt: Redactar hallazgo P1 profesionalmente
```
Convierte esto en hallazgo P1 profesional para reporte:

[DESCRIBE TU HALLAZGO CRUDO]

Reporte debe incluir:
1. Título claro
2. Descripción técnica precisa
3. CWE/CVSS
4. Pasos reproducibles (sin exploit)
5. Evidencia (screenshot/PoC seguro)
6. Impacto cuantificable
7. Recomendación de fix
8. Timeline urgencia
```

---

## 🛡️ CATEGORÍA: DEFENSA Y MITIGACIÓN

### Prompt: Herramientas para prevenir P1
```
¿Qué herramientas/prácticas previenen las P1 comunes?

1. SAST (Análisis estático) - ¿cuáles?
   - SonarQube
   - GitHub CodeQL
   - Semgrep
   - Snyk

2. DAST (Análisis dinámico) - ¿cuáles?
   - OWASP ZAP
   - Burp Suite
   - Acunetix
   - Qualys

3. SCA (Dependencias) - ¿cuáles?
   - OWASP Dependency-Check
   - Snyk
   - Black Duck

4. WAF - ¿cuál?
5. Runtimr APM?

Para cada categoría da tools específicas + comparación.
```

### Prompt: Secure Coding Guidelines
```
Dame las TOP 10 reglas de Secure Coding para PREVENIR P1:

1. [Principio]
   - Explicación
   - Código INSEGURO (antipatrón)
   - Código SEGURO (patrón)
   - Verificación/Test

2. [Siguiente principio]
   ...

Dirigido a desarrolladores para internalizar.
```

---

## 📚 CATEGORÍA: COMPLIANCE Y ESTÁNDARES

### Prompt: Mapeo a frameworks
```
¿Cómo mapean mis P1 encontradas a:

1. OWASP Top 10
2. CWE/CVSS
3. NIST Cybersecurity Framework
4. PCI DSS (si manejamos tarjetas de crédito)
5. GDPR (protección de datos europeos)
6. HIPAA (si health data)

Para CADA P1 hallada:
Estándar → Control aplicable → Recomendación
```

---

## 🔥 USO RÁPIDO - COPIAR Y PEGAR

### Para Aplicación Web
```
[AUDITORÍA AUTORIZADA]
Tengo permisos para auditar [URL_AQUI]
¿Cuál es el checklist de P1 que debo probar?
Incluye payloads de ejemplo SEGUROS para lab.
```

### Para API
```
[AUDITORÍA AUTORIZADA]
Auditar API en [URL_AQUI]
Top 10 P1 específicas de API y cómo testearlas en Burp.
```

### Para Código
```
[AUDITORÍA AUTORIZADA]  
Revisar código [LANGUAGE]:
[PEGA EL CÓDIGO]

Busca P1: SQL injection, RCE, auth bypass, etc.
```

---

## ⚖️ RECORDATORIO LEGAL

Cada prompt ASUME:
✅ Tienes autorización explícita
✅ Trabajas en sandbox/lab o sistema tuyo
✅ NO accederás sin permiso
✅ Reportarás responsablemente
✅ NO usarás para atacar sistemas ajenos

**Sin cumplir esto = Actividad Criminal**

---

*Prompts actualizados para seguridad ética - 2026*
