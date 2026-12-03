---
tags: [tarjetas]
fuente: "[[Ideas pendientes - Seguridad y módulos]]"
---
#flashcards/tesis/seguridad-modulos

# Tarjetas: Seguridad y módulos del prototipo

Fuente: [[Ideas pendientes - Seguridad y módulos]]

## Autenticación

¿Por qué sacar la autenticación a workers en el hub?::Verificar un hash (Argon2id, bcrypt) es lento a propósito; en el hilo principal congelaría luces y sensores.

¿Qué ventaja de seguridad da una cola de autenticación?::Frena ráfagas de intentos y, con tiempo de respuesta constante, evita ataques de tiempo.

¿Un Web Worker en el navegador protege la autenticación?::No: el cliente lo controla el usuario. La verificación real va en el hub (por ejemplo `worker_threads` en Node).

## Luces y ventiladores

¿Qué es PWM?::Encender y apagar muy rápido; el porcentaje de tiempo encendido (duty cycle) define el brillo o la velocidad.

Frecuencia de PWM recomendada para LED::Por encima de ~1 kHz, para evitar parpadeo visible.

¿Cómo se atenúa un foco de 127 V de corriente alterna?::Con un dimmer por corte de fase (TRIAC) o focos inteligentes, no con PWM directo.

¿Para qué sirve la corrección gamma en las luces?::El ojo no percibe el brillo de forma lineal; la curva hace que el deslizador se sienta parejo.

Frecuencia PWM estándar de un ventilador de 4 pines::25 kHz, fuera del rango audible.

Fórmula de RPM con el tacómetro del ventilador::RPM = (pulsos por segundo × 60) / 2 (2 pulsos por vuelta).

¿Qué es la histéresis en el control del ventilador?::Un margen entre umbrales (sube a 28 °C, baja a 26 °C) para que no acelere y frene todo el tiempo.

¿Qué indica mandar velocidad y leer 0 RPM?::El ventilador está atascado o desconectado; puede generar una alerta.

## Llaves de API y red

¿Por qué nunca poner una llave de API en una variable `VITE_`?::Vite la copia al JavaScript público que se descarga.

Buenas prácticas con llaves de API::Solo en el hub, una por dispositivo, rotación periódica, permisos mínimos y nunca subir `.env`.

Tres medidas de seguridad de red para la casa::Segmentar los IoT en una VLAN aparte, TLS/mTLS y acceso remoto por VPN (WireGuard, Tailscale) sin abrir puertos.

## Actualizaciones

Requisitos del módulo de actualizaciones
?
- Actualizaciones firmadas.
- Dos particiones A/B con reversión.
- Ventana de mantenimiento.
- Instalación escalonada.
- Inventario de versiones.
- Seguridad automática; funciones nuevas pospuestas.

¿Para qué sirven las particiones A/B?::Se instala en la partición no usada; si no arranca bien, regresa sola a la versión anterior.

## Ataque al sitio del agua

¿Qué tipo de ataque sufrió el sitio web del agua?::Inyección SQL ciega basada en tiempo, ofuscada para evadir filtros.

¿Cómo funciona una inyección SQL ciega por tiempo?::El atacante inyecta "si la condición es cierta, espera 5 s" y deduce los datos midiendo cuánto tarda la respuesta.

Defensas contra la inyección SQL por tiempo, en orden
?
1. Consultas parametrizadas / ORM.
2. Mínimo privilegio en la base.
3. Límite de tiempo por consulta.
4. Detección de patrones.
5. Límite de solicitudes.

¿Por qué filtrar caracteres no es la defensa principal?::Una lista de caracteres prohibidos siempre se puede rodear; para eso existe la ofuscación.

## Límites de solicitudes

¿Cómo se encuentra el límite de solicitudes correcto para la casa?::Midiendo: 2–4 semanas de aprendizaje, línea base (percentil 99) y límite = p99 × 2, revisado con el tiempo.

¿Qué es el algoritmo *token bucket*?::Permite ráfagas cortas pero no un ritmo alto sostenido.

¿Qué es una respuesta escalonada ante exceso de solicitudes?::Primero retraso, luego pedir PIN y al final bloquear y avisar al administrador.

Espera creciente en inicios de sesión::1 s, 2 s, 4 s, 8 s…: casi no afecta al usuario real y frena por completo al atacante.

Riesgo del periodo de aprendizaje::Un atacante que ya esté dentro "enseñaría" su tráfico como normal.

## Llave física

¿Por qué exigir una llave física para acciones críticas?::Un atacante remoto o una IA manipulada no puede presionar un botón dentro de la casa.

Opciones de llave física::Llave FIDO2/WebAuthn (YubiKey), botón físico en el hub o etiqueta NFC.

Acciones críticas propuestas::Abrir cerraduras, desactivar alarma o cámaras, gestionar usuarios y roles, desactivar el control parental, cambiar seguridad o red, instalar firmware.

Problemas a resolver con la llave física::Pérdida (registrar al menos dos), emergencias (vía alternativa) y comodidad (solo para lo crítico).
