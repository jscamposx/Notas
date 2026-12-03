---
tags: [tesis, investigacion, seguridad, ofuscacion, ingenieria-inversa, malware, ia]
fecha: 2026-11-26
relacionado: "[[Ideas pendientes - Seguridad y módulos]]"
---

# Ofuscación de código

> [!abstract] Resumen
> La **ofuscación** transforma un programa para que sea difícil de leer y analizar **sin cambiar lo que hace**. Es una herramienta de **doble uso**: los desarrolladores la usan para proteger su código frente a la ingeniería inversa, y los atacantes para esconder malware y evadir antivirus y firewalls (MITRE, s. f.; Kaspersky, 2025). La teoría demuestra que una ofuscación "perfecta" es **imposible** en general (Barak et al., 2001), y tanto OWASP como la industria coinciden en que solo **encarece** el análisis, sin impedirlo. El tema cambió con la IA: Unit 42 logró que un modelo de detección cambiara su veredicto de "malicioso" a "benigno" en el **88 %** de las muestras reescritas con un LLM (Hu et al., 2024), pero los LLM también se usan ya para **desofuscar** (Google, 2025; Cisco, 2023). Para la Casa Inteligente, la conclusión es clara: **no confiar en ofuscar**. Los secretos van al hub, el firmware se protege con cifrado por hardware y las entradas se validan con consultas parametrizadas. La ofuscación queda, como mucho, como una capa extra.

## 1. Introducción y relación con la tesis

Esta nota amplía el punto 4.1 de [[Ideas pendientes - Seguridad y módulos]] y la lección del sitio web del agua (§7 de esa nota), donde el ataque usó una **inyección SQL ofuscada**. Busca responder:

1. Qué es la ofuscación y cuáles son sus límites teóricos.
2. Qué técnicas existen.
3. Cómo la usan los defensores y cómo los atacantes.
4. Cómo cambia todo esto con la IA.
5. Qué debe aplicar (y qué no) el prototipo.

## 2. Definición y conceptos cercanos

| Concepto         | Objetivo                                                                      | ¿Protege?                    |
| ---------------- | ----------------------------------------------------------------------------- | ---------------------------- |
| **Minificación** | Reducir tamaño y mejorar rendimiento (quitar espacios, acortar nombres)       | No, es un efecto secundario  |
| **Ofuscación**   | Hacer el código difícil de entender y analizar, conservando su comportamiento | Solo retrasa al atacante     |
| **Cifrado**      | Que los datos no se puedan leer sin la llave                                  | Sí, si la llave está a salvo |

OWASP distingue la minificación de la ofuscación y de la *protección en la aplicación* (código que se defiende a sí mismo). Advierte que ofuscar hace los ataques "mucho más difíciles", pero **no imposibles** (OWASP, 2020).

> [!important] El error más caro
> Confundir ofuscación con cifrado. Si el código ofuscado tiene que ejecutarse en la máquina del usuario, **la llave para "desocultarlo" viaja con él**. Un atacante paciente siempre puede reconstruirlo.

## 3. Fundamentos teóricos

### 3.1 La taxonomía de Collberg, Thomborson y Low (1997)

Es el trabajo fundacional del área. Clasifica las transformaciones (de presentación, de datos y de control) y propone tres medidas para evaluarlas (Collberg et al., 1997):

- **Potencia (potency):** cuánto confunde a una persona.
- **Resiliencia (resilience):** cuánto resiste a un desofuscador automático.
- **Costo (cost):** cuánto se pierde en rendimiento y tamaño.

Estas tres medidas sirven para evaluar cualquier propuesta de protección del prototipo: una técnica muy potente pero con poca resiliencia (por ejemplo, renombrar variables) la deshace una herramienta en segundos.

### 3.2 El resultado de imposibilidad (Barak et al., 2001)

Barak, Goldreich, Impagliazzo, Rudich, Sahai, Vadhan y Yang demostraron que la ofuscación de **"caja negra virtual"** es **imposible** en general. Dicho de otro modo, no existe un método que convierta *cualquier* programa en uno que no revele nada más allá de lo que revelaría usarlo como caja negra (Barak et al., 2001; versión en revista: *J. ACM*, 2012).

El mismo artículo propone una noción más débil, la **ofuscación por indistinguibilidad (iO)**, que hoy es un tema activo en criptografía, aunque no da una garantía intuitiva de que el programa "oculte" información (Goldwasser y Rothblum, 2007).

> [!note] Qué significa para la tesis
> No es una opinión de la industria: hay una **prueba matemática** de que la ofuscación no puede ser una garantía de seguridad general. Es un argumento sólido para el marco teórico.

### 3.3 Relación con el principio de Kerckhoffs

El principio clásico de la criptografía dice que un sistema debe seguir siendo seguro **aunque el atacante conozca todo menos la llave**. La ofuscación hace lo contrario: depende de que el atacante no entienda el sistema. Por eso se clasifica como **seguridad por oscuridad**, válida solo como capa adicional (ver §8).

## 4. Técnicas de ofuscación

| Técnica                           | Qué hace                                                             | Ejemplo                                              |
| --------------------------------- | -------------------------------------------------------------------- | ---------------------------------------------------- |
| Renombrado de identificadores     | Cambia nombres con significado por otros sin sentido                 | `calcularTarifa` → `_0x3f2a`                         |
| Ofuscación/cifrado de cadenas     | Esconde textos (URLs, llaves, mensajes) y los arma al ejecutar       | `atob()`, `String.fromCharCode`, arreglos de cadenas |
| Código muerto / basura            | Agrega instrucciones que nunca afectan el resultado                  | Bloques que nunca se ejecutan                        |
| Predicados opacos                 | Condiciones cuyo resultado conoce el autor pero no el analista       | `if ((x*x) % 4 < 2)` siempre verdadero               |
| Aplanamiento del flujo de control | Convierte la lógica en un bucle con un `switch` que despacha bloques | El orden real ya no se ve                            |
| Sustitución de instrucciones      | Reemplaza operaciones simples por equivalentes complejas             | `a + b` → `a - (-b)`                                 |
| Empaquetado / capas               | El código real va comprimido o cifrado y se descifra al ejecutar     | `eval` de un texto decodificado                      |
| Virtualización                    | Traduce el código a un bytecode propio con su propio intérprete      | VMProtect, KoiVM                                     |
| Anti-análisis                     | Detecta depuradores, DevTools o entornos de prueba                   | Trampas `debugger`, chequeos de tiempo               |

Fuentes de la tabla: Collberg et al. (1997), OWASP (2020), Hodgkinson (2026) y Yeong (2025).

**En JavaScript** (lo más relevante para el frontend del prototipo), Talos describe tres niveles (Hodgkinson, 2026):

1. **Ocultamiento estático:** dividir cadenas, escapes hexadecimales y Unicode, acceso dinámico a propiedades (`window["doc"+"ument"]`), ruido.
2. **Ocultamiento en ejecución:** código generado con `eval`, `Function` o `setTimeout`; capas de empaquetado; aplanamiento del flujo.
3. **Anti-análisis:** trampas de depurador, detección de DevTools, revisión de `navigator.webdriver`, bloqueo por dominio, desactivar la consola. Incluye casos extremos como *JSFuck*, que escribe JavaScript con solo seis caracteres.

Herramientas como `javascript-obfuscator` (obfuscator.io) automatizan todo esto. Su paquete de npm supera las **180 000 descargas semanales** (Hu et al., 2024).

## 5. Uso defensivo: proteger el propio código

### 5.1 Para qué sirve

- Dificultar la copia de lógica propia (reglas de precios, lógica de juegos, antifraude).
- Retrasar el análisis de mecanismos de protección (licencias, detección de manipulación).
- Aplicaciones móviles: el estándar **OWASP MASVS** tiene una categoría opcional de **resiliencia** (control MASVS-RESILIENCE-3, "anti-análisis estático") donde la ofuscación es **necesaria pero no suficiente**: debe combinarse con detección de manipulación, de depuración y de dispositivos alterados (OWASP MAS, s. f.).

### 5.2 Límites y costos

- **No es una barrera:** con un depurador se puede recorrer el código mientras se ejecuta. OWASP lo resume así: la única forma de proteger por completo el JavaScript es **no ejecutarlo en un entorno no confiable** (OWASP, 2020).
- **Rendimiento y tamaño:** el código crece y se vuelve más lento, sobre todo con virtualización.
- **Mantenimiento:** depurar errores en producción se vuelve mucho más difícil.
- **Revisiones de seguridad:** un estudio de apps en Google Play advierte que la ofuscación excesiva **estorba las revisiones de seguridad** de las tiendas y que no debe usarse como solución de seguridad (arXiv 2502.04636).

## 6. Uso ofensivo: esconder malware y evadir defensas

**MITRE ATT&CK** la registra como técnica **T1027 – Obfuscated Files or Information**, dentro de la táctica de *evasión de defensas*. Incluye cifrar, codificar y empaquetar archivos, así como ofuscar comandos (variables de entorno, alias, caracteres especiales) para burlar firmas y controles de aplicaciones (MITRE, s. f.).

**Casos documentados recientes:**

- **Kaspersky / Securelist:**
  - *SoumniBot*, troyano bancario de Android que ofusca su propio manifiesto.
  - La botnet *Outlaw*, que esconde un script de Perl tras capas de Base64.
  - *BusySnake Stealer*, que descifra su bytecode solo mientras ejecuta cada función y lo vuelve a cifrar enseguida.
  - Campañas por WhatsApp con VBScript lleno de nombres aleatorios y código basura (Securelist, 2024-2026).
- **Unit 42 (Palo Alto):** malware .NET que esconde una carga cifrada con AES en el *overlay* del ejecutable y luego usa virtualización (KoiVM) para entregar Agent Tesla, XWorm o FormBook (Yeong, 2025).
- **Cisco Talos:** cadenas de JavaScript con **cuatro capas** de ofuscación en campañas de Nanocore/AsyncRAT, y *HTML smuggling* en correos de spam. Talos publicó recetas de CyberChef para revertirlas.

> [!tip] La ofuscación como señal
> Cisco concluye que la ofuscación en la línea de comandos es una **fuerte indicación de actividad maliciosa** (Polak y Outrata, 2023). Kaspersky, en cambio, matiza que es una **señal débil** útil para el análisis, pero no suficiente por sí sola para detectar. Para la casa: una solicitud ofuscada **no prueba** un ataque, pero sí debería **subir su nivel de sospecha**.

### 6.1 Ofuscación contra firewalls web (el caso del sitio del agua)

En ataques web, la ofuscación se usa para que las inyecciones SQL pasen los filtros de los WAF (firewalls de aplicaciones web):

- Comentarios en lugar de espacios (`/**/`), cambiar funciones por equivalentes (`substring()` → `mid()`), mezclar mayúsculas y minúsculas, codificaciones múltiples y contaminación de parámetros HTTP (OWASP, 2017).
- **Caso real:** Team82 de Claroty descubrió que agregar **sintaxis JSON** a una inyección SQL burlaba los WAF de **cinco grandes proveedores**: Palo Alto Networks, AWS, Cloudflare, F5 e Imperva. Todos corrigieron sus productos tras el aviso (Claroty, 2022).
- Algunos WAF solo inspeccionan los primeros kilobytes del cuerpo de la solicitud, así que una carga más grande puede pasar sin revisarse.

> [!important] Lección
> Si cinco de los WAF comerciales más usados cayeron con un solo truco, un filtro casero de caracteres no tiene oportunidad. La defensa real contra la inyección SQL es **no concatenar** datos en las consultas (consultas parametrizadas). El WAF solo es una capa extra.

## 7. Ofuscación e inteligencia artificial

### 7.1 La IA como herramienta del atacante

- **Kaspersky** (Rudina, 2025): antes, las defensas podían anticipar los patrones de los ofuscadores clásicos; ahora los LLM generan una cantidad **casi ilimitada de variantes únicas**. Las transformaciones típicas son renombrar variables, insertar código muerto, reestructurar archivos y cifrar partes del código. El problema ya no es el volumen, sino la **variedad**.
- **Unit 42** (Hu et al., 2024), el estudio con datos más concretos:
  - Con un algoritmo que aplicaba reescrituras de un LLM paso a paso, el veredicto del clasificador pasó de malicioso a benigno en el **88 %** de unos cientos de muestras.
  - En VirusTotal, una muestra original detectada por **13 proveedores** pasó a **0 detecciones**, incluso cuatro días después.
  - El código reescrito por un LLM se ve **más natural** que el de obfuscator.io, y por eso cuesta más distinguirlo del código legítimo.
  - Google reportó una familia de malware que usaba Gemini para **reescribir todo su código cada hora**.

### 7.2 La IA como herramienta del defensor

- **Unit 42** reentrenó su clasificador con **10 000 muestras** reescritas por LLM y mejoró un 10 % la detección en muestras reales (Hu et al., 2024).
- **Cisco** entrenó un modelo de lenguaje (tipo ELECTRA) con decenas de millones de líneas de comando para detectar ofuscación, y así descubrió trucos nuevos en las familias *Raspberry Robin* y *Gamarue* (Polak y Outrata, 2023).
- **Google (CASCADE)** combina Gemini con una representación intermedia del compilador para desofuscar JavaScript. Ya está desplegado en producción (arXiv 2507.17691).
- **JsDeObsBench** (CCS 2025): los LLM desofuscan bastante bien la compactación de código, pero les cuesta más la ofuscación de cadenas. Además, en promedio el **37 %** del código que producen **no se ejecuta correctamente** (arXiv 2506.20170).
- **Código binario:** al combinar aplanamiento del flujo, flujo falso y sustitución de instrucciones, **ninguno** de los siete LLM comerciales evaluados logró desofuscar el código por sí solo (Tkachenko et al., 2025).

> [!note] Carrera armamentista
> La IA abarata **las dos cosas**: ofuscar y desofuscar. Elastic Security Labs lo describe como una carrera entre la ingeniería inversa con LLM y la ofuscación diseñada contra LLM. Esto refuerza la idea de [[Ideas pendientes - Seguridad y módulos]] §8: si el atacante es automático y adaptable, las acciones críticas deben exigir algo que no se pueda automatizar (presencia física).

## 8. Qué dice la comunidad

> [!warning] Limitación de la búsqueda
> No pude consultar **Reddit** (el sitio bloquea la herramienta de búsqueda) ni **Discord** (sus servidores no son públicos ni indexables). Usé **Hacker News**, Stack Exchange y DEV Community. Para revisar Reddit a mano, buscar en r/ReverseEngineering, r/netsec, r/javascript y r/AskNetsec con términos como *"obfuscation worth it"*, *"javascript-obfuscator"*, *"security through obscurity"* y *"deobfuscate LLM"*.

**Hacker News: "Obscurity Is a Valid Security Layer"** (2016, 301 puntos, 212 comentarios):

A favor de la oscuridad como **capa**:
- Aumenta el costo y el ruido para bots y escáneres automáticos. Un ejemplo citado: mover SSH a un puerto no estándar reduce muchísimo los intentos registrados en los logs.
- Esconder un servicio puede protegerlo de fallas que ocurren **antes** de autenticarse.
- Resistir el escaneo masivo es una propiedad real de seguridad, porque los ataques automatizados dependen de él.

En contra de **depender** de ella:
- La oscuridad solo es inofensiva **si nadie depende de ella**.
- Da una falsa sensación de seguridad y agrega complejidad que oculta el estado real del sistema.
- Un nombre de archivo "secreto" no es una llave: se filtra por logs o por buscadores.
- Mejor tener secretos **pequeños y fáciles de cambiar** (llaves) y protocolos públicos.

**Desarrolladores web (DEV Community, OWASP):** el consenso es que la ofuscación agrega fricción, pero no seguridad real. Si una aplicación necesita que su frontend sea secreto, el problema está en el **diseño**: esa lógica no debería estar en el cliente.

**Patrón en común:** comunidad, industria y teoría llegan a la misma conclusión: **la oscuridad sirve como capa, nunca como base**.

## 9. Implicaciones para la Casa Inteligente

| Componente | ¿Ofuscar? | Qué hacer en su lugar |
|---|---|---|
| Frontend (React + Vite) | Opcional, solo minificar | No poner secretos ni lógica de permisos. Las variables `VITE_` **se copian al bundle público** (Vite, s. f.) |
| Hub / servidor | No hace falta, no se distribuye | Llaves de API, validación y autorización viven aquí |
| Firmware (ESP32 u otro) | Bajo valor | **Cifrado de flash en modo *release*** + *secure boot*: la llave se genera en el chip y el software no puede leerla (Espressif, s. f.) |
| Base de datos | No aplica | Consultas parametrizadas, usuario con permisos mínimos, límite de tiempo por consulta |
| Detección | Usarla como señal | Marcar solicitudes con patrones ofuscados (codificaciones dobles, comentarios SQL, caracteres raros) para **subir la sospecha** y aplicar límites más estrictos |

> [!warning] Sobre el cifrado de flash del ESP32
> El **modo de desarrollo** permite leer y modificar la flash, así que no protege. Solo el **modo *release*** bloquea la lectura por UART. Activarlo limita las actualizaciones futuras, así que hay que coordinarlo con el módulo de actualizaciones (§6 de [[Ideas pendientes - Seguridad y módulos]]).

## 10. Conclusiones

1. La ofuscación **no es seguridad**, es fricción. Hay una prueba teórica (Barak et al., 2001) y consenso de la industria (OWASP, Kaspersky, Cisco).
2. Su uso más extendido hoy es **ofensivo**: es una técnica formal de evasión en MITRE ATT&CK (T1027).
3. La IA vuelve **más barata y variada** la ofuscación, y ataca justamente a las defensas basadas en patrones. Filtrar caracteres o firmas fijas es cada vez menos útil.
4. La defensa efectiva es de **diseño**: secretos en el servidor, consultas parametrizadas, cifrado por hardware, mínimo privilegio y confirmación física para acciones críticas.
5. Detectar que algo **viene ofuscado** sí es útil como señal de riesgo para el sistema de límites de la casa.

## 11. Preguntas abiertas

- [ ] ¿Vale la pena ofuscar el frontend del prototipo o basta con minificar?
- [ ] ¿Qué patrones concretos de ofuscación debe marcar el hub como sospechosos sin generar falsos positivos?
- [ ] ¿Cómo combinar el cifrado de flash en modo *release* con las actualizaciones OTA firmadas?
- [ ] ¿Se puede usar un modelo pequeño local (como el enfoque de Cisco) para detectar solicitudes ofuscadas en el hub?
- [ ] Revisar a mano los hilos de Reddit sugeridos en §8.

## Referencias

**Académicas**
- Barak, B., Goldreich, O., Impagliazzo, R., Rudich, S., Sahai, A., Vadhan, S. y Yang, K. (2001). On the (Im)possibility of Obfuscating Programs. *CRYPTO 2001*, LNCS 2139. Versión extendida en *Journal of the ACM*, 59(2), 2012. https://www.boazbarak.org/Papers/obfuscate.pdf
- Collberg, C., Thomborson, C. y Low, D. (1997). *A Taxonomy of Obfuscating Transformations* (Technical Report 148). University of Auckland. https://researchspace.auckland.ac.nz/handle/2292/3491
- Goldwasser, S. y Rothblum, G. (2007). On Best-Possible Obfuscation. https://microsoft.com/en-us/research/wp-content/uploads/2007/01/GoldwasserR07.pdf
- *JsDeObsBench: Measuring and Benchmarking LLMs for JavaScript Deobfuscation* (2025). ACM CCS 2025. https://arxiv.org/abs/2506.20170
- *CASCADE: LLM-powered JavaScript deobfuscator* (2025). Google. ICSE-SEIP 2026. https://arxiv.org/abs/2507.17691
- *JSimplifier / From Obfuscated to Obvious* (2025). NDSS 2026. https://arxiv.org/abs/2512.14070
- Tkachenko et al. (2025). *Deconstructing Obfuscation: A four-dimensional framework for evaluating LLMs assembly code deobfuscation capabilities*. https://arxiv.org/abs/2505.19887
- *An Empirical Study of Code Obfuscation Practices in the Google Play Store* (2025). https://arxiv.org/pdf/2502.04636

**Industria y organizaciones**
- Claroty Team82 (2022). *{JS-ON: Security-OFF}: Abusing JSON-Based SQL to Bypass WAF*. https://blog.claroty.com/team82/research/js-on-security-off-abusing-json-based-sql-to-bypass-waf
- Espressif (s. f.). *Flash Encryption – ESP-IDF Programming Guide (ESP32)*. https://docs.espressif.com/projects/esp-idf/en/v5.2.5/esp32/security/flash-encryption.html
- Hodgkinson, J. (27 de agosto de 2026). *JavaScript obfuscation: From party trick to phishing kit*. Cisco Talos. https://blog.talosintelligence.com/javascript-obfuscation-from-party-trick-to-phishing-kit/
- Hu, L., Sarker, S., Melicher, B., Starov, A., Wang, W., Mohamed, N. y Li, T. (20 de diciembre de 2024). *Now You See Me, Now You Don't: Using LLMs to Obfuscate Malicious JavaScript*. Palo Alto Networks Unit 42. https://unit42.paloaltonetworks.com/using-llms-obfuscate-malicious-javascript/
- MITRE (s. f.). *T1027 – Obfuscated Files or Information*. MITRE ATT&CK. https://attack.mitre.org/techniques/T1027
- OWASP (2017). *SQL Injection Bypassing WAF* (wiki archivada). https://owasp.org/index.php/SQL_Injection_Bypassing_WAF
- OWASP (2020). *Javascript obfuscation* (wiki archivada). https://wiki.owasp.org/index.php/Javascript_obfuscation
- OWASP MAS (s. f.). *Mobile Application Security Verification Standard – MASVS-RESILIENCE*. https://mas.owasp.org/
- Polak, M. y Outrata, V. (21 de noviembre de 2023). *Detecting Obfuscated Command-lines with a Large Language Model*. Cisco Security Blog. https://blogs.cisco.com/security/detecting-obfuscated-command-lines-with-a-large-language-model
- Rudina, E. (27 de febrero de 2025). *How AI masks viruses*. Kaspersky (KasperskyOS). https://os.kaspersky.com/blog/llm-virus-obfuscation/
- Securelist / Kaspersky (2024-2026). *Analysis of the SoumniBot Android banker*; *Outlaw botnet detected in an incident contained by Kaspersky*; *Armored Likho's new weapon: BusySnake Stealer*. https://securelist.com/soumnibot-android-banker-obfuscates-app-manifest/112334/ · https://securelist.com/outlaw-botnet/116444/
- Cisco Talos (2022). *Nanocore, Netwire and AsyncRAT spreading campaign uses public cloud infrastructure*. https://blog.talosintelligence.com/2022/01/nanocore-netwire-and-asyncrat-spreading.html
- Vite (s. f.). *Env Variables and Modes*. https://vite.dev/guide/env-and-mode
- Yeong, L. W. (3 de marzo de 2025). *Uncovering .NET Malware Obfuscated by Encryption and Virtualization*. Palo Alto Networks Unit 42. https://unit42.paloaltonetworks.com/malware-obfuscation-techniques/
- Elastic Security Labs. *LLM reversing vs. LLM obfuscation*. https://www.elastic.co/security-labs/llm-reversing-vs-llm-obfuscation

**Comunidad**
- Hacker News (7 de junio de 2016). *Obscurity Is a Valid Security Layer*. https://news.ycombinator.com/item?id=11854576

> [!warning] Por verificar antes de citar en el documento final
> - La cifra de Google sobre la familia que reescribe su código con Gemini cada hora viene de un resumen de búsqueda. Buscar el informe original de Google Threat Intelligence.
> - Los datos de Elastic, JSimplifier y Tkachenko et al. vienen de resúmenes de búsqueda, no de la lectura completa.
> - Las referencias de Securelist se leyeron solo como resumen de búsqueda.
> - Confirmar la numeración actual de los controles MASVS en la página oficial de OWASP.
