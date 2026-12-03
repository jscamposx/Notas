---
tags: [tesis, prototipo, seguridad, hardware, pendientes, ideas]
fecha: 2026-11-26
relacionado: "[[Puntos abarcar]]"
---

# Ideas pendientes: seguridad y módulos del prototipo

> [!abstract] Resumen
> Lista de ideas para trabajar más adelante en el prototipo. Se agrupan en tres bloques: **módulos de la aplicación** (autenticación, luces, ventiladores, ajustes, actualizaciones), **seguridad** (código fuente, llaves de API, red) y una **reflexión** sobre cómo poner límites a las solicitudes sin hacer incómoda la casa para quien vive en ella. La idea central es que una casa tiene **pocos usuarios y un uso muy predecible**, así que se puede ser mucho más estricto que en un sitio web público, siempre que los límites se calculen a partir del uso real y no a ojo.

> [!quote]- Notas originales
> - Usar workers para autentificación (asíncrono)
> - Para el control de luces
> - Ventiladores RPM
> - PWM
> - Seguridad del código fuente, ofuscación, ingeniería inversa, control de apikeys, red, etc.
> - Ajustes
> - Trabajar el módulo de actualizaciones
>
> **Recordar:** vulnerabilidades del sitio web del agua: fue mediante la ofuscación de una inyección SQL, con cierto timing. Maneras de proteger: evitar filtrar caracteres, patrones comunes o de cierto timing en las solicitudes. Como es una casa va a ser mucho más estricto, sin rango de tantas solicitudes. La pregunta: ¿cuál es la manera cómoda para el usuario? ¿Cómo se encuentra ese rango exacto?
>
> En su momento fue principalmente con la IA. ¿Dejar una llave física para acciones críticas?

---

## 1. Autenticación asíncrona con workers

**Idea:** sacar la autenticación del hilo principal y procesarla en *workers* en segundo plano.

**Por qué tiene sentido:**

- Verificar una contraseña bien guardada es **lento a propósito**. Algoritmos como Argon2id o bcrypt tardan decenas o cientos de milisegundos por intento para que un atacante no pueda probar millones de contraseñas. Si eso corre en el hilo principal del servidor (*hub*), cada inicio de sesión congela el resto: las luces, los sensores y las notificaciones esperan.
- Con una **cola de trabajos** y un grupo de workers, el hub sigue respondiendo mientras se verifica la contraseña. Además, la cola sirve como freno natural: si llegan 500 intentos de golpe, se procesan a un ritmo fijo y no tumban el sistema.
- Ayuda contra los **ataques de tiempo** (ver §7): si toda respuesta de autenticación tarda lo mismo, sea el usuario válido o no, el atacante no puede deducir nada midiendo cuánto tarda.

> [!warning] Ojo con dónde vive la autenticación
> Un Web Worker en el navegador **no protege nada**: el código del cliente lo controla el usuario. La verificación real tiene que hacerse en el hub o en el servidor (por ejemplo con `worker_threads` en Node). En el navegador los workers solo sirven para no congelar la interfaz.

**Por definir:** qué algoritmo de hash usar, cuántos workers según el hardware del hub (una Raspberry Pi tiene pocos núcleos) y cuánto dura una sesión.

---

## 2. Control de luces con PWM

**PWM** (modulación por ancho de pulso) consiste en encender y apagar la luz muy rápido. El porcentaje del tiempo que está encendida (*duty cycle*) define el brillo percibido: 25 % encendida ≈ luz tenue, 100 % = brillo completo.

**Puntos a considerar:**

- **Frecuencia:** si es baja, el ojo o las cámaras detectan parpadeo. Para LED conviene trabajar por encima de ~1 kHz.
- **Tipo de carga:**
  - Tiras LED de corriente directa (12/24 V): PWM con un MOSFET. Es el caso más sencillo para el prototipo.
  - Focos de 127 V de corriente alterna: **no se usa PWM directo**; se usa un dimmer por corte de fase (TRIAC) o focos inteligentes que ya traen su propio control.
  - Encendido/apagado simple: un relé basta.
- **Corrección gamma:** el ojo no percibe el brillo de forma lineal. Pasar del 10 % al 20 % se nota mucho más que del 80 % al 90 %. Hay que aplicar una curva para que el deslizador de la app se sienta parejo.
- **Relación con energía:** registrar el nivel de brillo y el tiempo encendido permite estimar el consumo (ver [[Gasto promedio en consumo de luz en Durango]]).

---

## 3. Ventiladores: RPM y PWM

Los ventiladores de 4 pines (los de computadora, por ejemplo) se controlan con PWM y además **reportan su velocidad**.

- **Control:** la especificación habitual usa PWM a **25 kHz** (fuera del rango audible, así no zumba).
- **Lectura de RPM:** el cable de tacómetro da normalmente **2 pulsos por vuelta**. Contando pulsos por segundo: `RPM = (pulsos por segundo × 60) / 2`.
- **Curva de temperatura:** relacionar la temperatura del sensor con la velocidad (ej. < 24 °C apagado, 24-28 °C al 40 %, > 30 °C al 100 %).
- **Histéresis:** no cambiar de velocidad en cuanto la temperatura cruza un umbral, sino con un margen (ej. sube a 28 °C, baja hasta 26 °C). Si no, el ventilador estaría acelerando y frenando todo el tiempo.
- **Arranque:** muchos ventiladores no arrancan por debajo de cierto duty (~20-30 %). Conviene arrancar a un valor alto un instante y luego bajar.
- **Diagnóstico:** si se manda velocidad pero las RPM leídas son 0, el ventilador está atascado o desconectado. Eso puede generar una alerta.

> [!tip] Lazo cerrado
> Leer las RPM permite pasar de "mandar un porcentaje" a "pedir una velocidad" y ajustar con un control PID. Es opcional, pero es un buen punto técnico para la tesis.

---

## 4. Seguridad del código fuente, llaves de API y red

### 4.1 Ofuscación e ingeniería inversa

> [!info] Investigación completa en [[Ofuscación de código]]

- La ofuscación **solo encarece** el análisis; no protege. Todo lo que llega al navegador (el bundle de Vite, React, etc.) se puede leer. Hay que diseñar asumiendo que el atacante **conoce el código**.
- Lo valioso es que el código del cliente **no tenga nada que proteger**: ni secretos ni lógica de permisos. El cliente solo pide; el hub decide si se permite.
- En el **firmware** de los dispositivos (si se usan ESP32 u otros microcontroladores) sí hay protecciones reales: *secure boot*, cifrado de la memoria flash y desactivar los puertos de depuración (JTAG/UART) en producción.

### 4.2 Llaves de API

> [!danger] Importante para el proyecto actual
> En Vite, cualquier variable de entorno con prefijo `VITE_` **se copia dentro del JavaScript que se descarga**. Una llave de API puesta ahí es pública.

- Las llaves viven **solo en el hub/servidor**, y el frontend llama al hub, que a su vez llama al servicio externo.
- Una llave distinta **por dispositivo**, para poder revocar solo la del dispositivo comprometido.
- Rotación periódica y permisos mínimos (una llave para leer el clima no debería poder hacer nada más).
- Nunca subir `.env` al repositorio.

### 4.3 Red

- **Segmentar la red:** los dispositivos IoT en una red o VLAN aparte, sin acceso a las computadoras y celulares de la familia. Se relaciona con [[Control parental a nivel de red en el hogar]], que ya propone el router como punto central.
- **Cifrado:** TLS entre la app y el hub, y de preferencia autenticación mutua (mTLS) entre el hub y los dispositivos.
- **Acceso remoto sin abrir puertos:** usar una VPN (WireGuard, Tailscale) en lugar de exponer el hub directamente a internet.

---

## 5. Ajustes

Módulo pendiente de definir. Propuesta de secciones:

- **Usuarios y roles:** administrador, adulto, menor, invitado (con permisos y horarios distintos).
- **Dispositivos:** alta, baja, renombrar, asignar a habitaciones.
- **Seguridad:** sesiones activas, llaves físicas registradas (§8), historial de accesos.
- **Notificaciones:** qué eventos avisan y por qué medio.
- **Apariencia:** tema claro/oscuro y otros temas (ver [[Tesis "Casa Inteligente"/Prototipo Software/Diseño]]).
- **Respaldo y restauración** de la configuración.

---

## 6. Módulo de actualizaciones

Es uno de los ejes de la tesis ([[Puntos abarcar]]: "Actualizaciones, updates de seguridad o software conectados a los dispositivos"). Un dispositivo sin actualizar es la entrada más común a una red doméstica.

**Requisitos:**

- **Firmas:** cada actualización va firmada y el dispositivo verifica la firma antes de instalarla. Así nadie puede colar un firmware falso.
- **Dos particiones (A/B) con reversión:** se instala en la partición que no se está usando; si el dispositivo no arranca bien, regresa solo a la versión anterior.
- **Ventana de mantenimiento:** instalar de madrugada o cuando la casa está vacía, nunca a media ducha o con la puerta abierta.
- **Instalación escalonada:** primero en un dispositivo y luego en el resto.
- **Inventario de versiones:** qué versión tiene cada dispositivo y cuáles ya no reciben soporte del fabricante.
- **Decisión del usuario:** las de seguridad se instalan automáticamente; las de funciones nuevas se pueden posponer.
- Instalar firmware es una **acción crítica** (§8).

---

## 7. Lección del sitio web del agua: inyección SQL ofuscada por tiempo

### 7.1 Qué pasó

El ataque fue una **inyección SQL ciega basada en tiempo** (*time-based blind SQLi*), ofuscada para evadir filtros:

- **Ciega por tiempo:** el sitio no muestra datos de la base, pero el atacante inyecta algo como "si la primera letra de la contraseña es `a`, espera 5 segundos". Midiendo cuánto tarda cada respuesta va sacando la información letra por letra.
- **Ofuscación:** el código malicioso se disfraza (codificación de caracteres, comentarios en medio de palabras clave, mayúsculas y minúsculas alternadas) para que un filtro que busca `SELECT` o `'` no lo detecte.

### 7.2 Qué se aprende

> [!important] Filtrar caracteres no es la defensa principal
> Una lista de caracteres o patrones prohibidos **siempre se puede rodear**; la ofuscación existe justamente para eso. Sirve como capa extra, no como solución.

Defensas en orden de importancia:

1. **Consultas parametrizadas / ORM:** el dato del usuario nunca se mezcla con el texto de la consulta. Con esto la inyección SQL desaparece casi por completo, sin importar la ofuscación.
2. **Mínimo privilegio:** el usuario de la base de datos que usa la app solo puede hacer lo que necesita (sin borrar tablas ni leer las de otros módulos).
3. **Límite de tiempo por consulta** en la base de datos: si una consulta tarda más de lo normal, se cancela. Esto rompe directamente el ataque por tiempo.
4. **Detección de patrones:** muchas solicitudes casi iguales en las que cambia un solo carácter, o respuestas que tardan siempre lo mismo de más, son una firma clara de este ataque.
5. **Límite de solicitudes** (ver 7.3): este ataque necesita **miles** de solicitudes; con un límite estricto se vuelve imposible en la práctica.

### 7.3 La pregunta: ¿cómo ser estricto sin incomodar al usuario?

En una casa hay pocos usuarios y pocos dispositivos, así que el tráfico normal es **muy predecible**. Eso es una ventaja: cualquier desviación se nota.

**¿Cómo se encuentra el rango exacto?** No se adivina, **se mide**:

1. **Periodo de aprendizaje:** durante 2-4 semanas registrar todas las solicitudes por usuario, dispositivo, acción y hora, sin bloquear nada.
2. **Calcular la línea base:** por ejemplo, el percentil 99 de solicitudes por minuto de cada tipo.
3. **Fijar el límite** como esa línea base más un margen (ej. p99 × 2).
4. **Revisar y ajustar** con el tiempo: si alguien se bloquea sin ser un ataque, el límite estaba mal.

**Límites distintos según el riesgo de la acción:**

| Tipo de acción | Ejemplo | Qué tan estricto |
|---|---|---|
| Lectura | Ver temperatura, estado de luces | Generoso |
| Control normal | Prender una luz, cambiar el ventilador | Medio, permitiendo ráfagas |
| Inicio de sesión | Contraseña, PIN | Estricto, con espera creciente |
| Crítica | Abrir puerta, desactivar alarma | Muy estricto + confirmación física (§8) |

**Ideas para que sea cómodo:**

- **Permitir ráfagas** (algoritmo *token bucket*): alguien que toca la luz cinco veces seguidas no es un ataque. Se permite la ráfaga corta, pero no un ritmo alto sostenido.
- **Respuesta escalonada** en lugar de bloquear de golpe: primero se agrega un retraso, luego se pide PIN, y solo al final se bloquea **y se avisa al administrador**.
- **Confianza por contexto:** un dispositivo ya registrado, desde la red de la casa, en horario habitual, recibe más margen que uno nuevo desde internet a las 3 a. m.
- **Espera creciente en inicios de sesión** (1 s, 2 s, 4 s, 8 s...) en vez de bloquear la cuenta: al usuario real casi no le afecta y al atacante lo frena por completo.

> [!question] Para investigar
> - ¿Existen estudios con datos reales de tráfico de hogares inteligentes para comparar la línea base?
> - ¿Cómo manejar los cambios de rutina (vacaciones, visitas) sin que generen falsas alarmas?
> - ¿El periodo de aprendizaje se puede aprovechar? Un atacante que ya esté dentro "enseñaría" su tráfico como normal.

---

## 8. Llave física para acciones críticas

**Contexto:** el ataque al sitio del agua se apoyó principalmente en **IA**. Eso cambia el panorama: el atacante ya no es una persona probando a mano, sino una herramienta que genera variantes ofuscadas y se adapta sola, rápido y sin cansarse. Contra eso, cualquier defensa puramente digital es una carrera de velocidad.

**Idea:** para ciertas acciones exigir algo que **una IA a distancia no puede hacer**: presencia física.

**Argumentos a favor:**

- Un atacante remoto, por muy automatizado que esté, **no puede presionar un botón** dentro de la casa ni acercar una llave.
- También protege contra el **propio asistente de IA de la casa**, si se agrega uno: si alguien lo manipula (por ejemplo con instrucciones escondidas en un correo o una página), no podría abrir la puerta ni desactivar la alarma sin la confirmación física de una persona.
- Es un modelo conocido por el usuario: el botón del router (WPS) o el botón del puente de focos inteligentes para vincular dispositivos.

**Opciones:**

- **Llave de seguridad FIDO2/WebAuthn** (tipo YubiKey): estándar, resistente al phishing y compatible con navegadores.
- **Botón físico en el hub:** sencillo y barato de implementar en el prototipo.
- **Etiqueta NFC** que se acerca al celular o al hub.

**¿Qué acciones son críticas?** (propuesta)

- Abrir cerraduras o portones.
- Desactivar alarma o cámaras.
- Agregar usuarios o cambiar roles.
- Desactivar el control parental.
- Cambiar ajustes de seguridad o de red.
- Instalar firmware o restaurar de fábrica.

**Problemas a resolver:**

- **Pérdida de la llave:** registrar al menos dos y tener un procedimiento de recuperación que no sea más débil que la propia llave.
- **Emergencias:** ¿cómo se abre la puerta si la llave no está a la mano? Debe existir una vía alternativa (llave mecánica tradicional).
- **Comodidad:** si se pide para todo, el usuario la va a evitar. Debe reservarse para lo que de verdad es crítico.

---

## 9. Preguntas abiertas

- [ ] ¿Qué hardware se usará para el hub y cuántos workers aguanta?
- [ ] ¿Tiras LED de DC o focos de AC para la demostración de luces?
- [ ] ¿Qué microcontrolador para luces y ventiladores, y si permite secure boot?
- [ ] ¿Cuánto dura el periodo de aprendizaje de la línea base y cómo evitar que se contamine?
- [ ] ¿Llave FIDO2, botón físico o ambos?
- [ ] ¿Cómo se integra el modelo de roles con [[Autonomía digital progresiva, Guía para la crianza]]?
