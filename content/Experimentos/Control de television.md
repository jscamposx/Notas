---
tags: [experimento, casa-inteligente, samsung, red, python]
estado: funcional
fecha: 2026-11-28
---

# Control de televisión (Samsung por red)

> Control local de una TV Samsung desde un PC/ Raspberry Pi, **sin HDMI-CEC**, usando la red. Encendido por Wake-on-LAN y teclas del mando por el protocolo legacy (puerto 55000).

## Contexto y por qué

- El PC no tiene adaptador HDMI-CEC (no existen `/dev/cec*` ni `/dev/ttyACM*`), así que `cec-client` no puede comunicarse con la TV.
- La TV es **Samsung** (MAC `8c:c8:cd:a9:de:b7`, fabricante confirmado por OUI) y tiene el **puerto 55000 abierto** (protocolo legacy). El puerto 8002 (WebSocket moderno) está cerrado.
- Solución: controlar la TV por red local con un mini-servidor web en Python (solo biblioteca estándar, sin dependencias).

## Datos de la TV

| Dato | Valor |
|---|---|
| IP | `192.168.1.7` |
| MAC | `8c:c8:cd:a9:de:b7` |
| Nombre en handshake | `iapp.samsung` |
| Protocolo | legacy (puerto `55000`) |
| Encendido | Wake-on-LAN (magic packet) |

## Estructura

- [[server.py]] — servidor HTTP (`http.server`), expone la API y sirve la web. También conserva el control CEC y xrandr originales.
- [[samsung_network.py]] — controlador de la TV Samsung por red: Wake-on-LAN + protocolo legacy.
- [[index.html]] — interfaz web (volumen, silencio, fuente, encendido, resolución).

## Cómo funciona

### 1. Encendido (Wake-on-LAN)
Una TV apagada no escucha ningún protocolo IP. Para encenderla se envía un *magic packet* UDP:
`6 × 0xFF` + `16 × (dirección MAC)`, a broadcast `255.255.255.255`, puertos `9` y `7`.

> ⚠️ Requiere que la TV esté en standby de red. En Samsung se llama **"Encendido con dispositivo móvil"** (Configuración → Red) y normalmente solo funciona **por cable Ethernet**.

### 2. Teclas del mando (protocolo legacy, puerto 55000)
Conexión TCP persistente. Handshake:
```
64 00  <desc>  <id>  <nombre>
```
donde cada campo va como `longitud + 0x00 + base64`. El primer uso la TV muestra **"¿Permitir este dispositivo?"**; hay que aceptar una vez (queda recordado por el nombre de aplicación `TVControl`).

Cada tecla es un paquete `00 00 00 <longitud> 00 <base64(tecla)>`. Teclas usadas:
`KEY_VOLUP`, `KEY_VOLDOWN`, `KEY_MUTE`, `KEY_SOURCE`, `KEY_POWEROFF`, `KEY_POWER`.

## Cómo ejecutar

```bash
python3 server.py                    # solo este PC: http://127.0.0.1:8000
python3 server.py --host 0.0.0.0     # accesible desde el móvil (misma red)
```

Configuración por variables de entorno (con estos valores por defecto):
```bash
TV_IP="192.168.1.7"  TV_MAC="8c:c8:cd:a9:de:b7"
```

## Endpoints de la API

- `GET /api/status` — estado de CEC, resolución y red.
- `POST /api/network/volume_up|volume_down|mute|source|power_on|power_off|power_toggle`
- `POST /api/network/pair` — vincula (espera el "Permitir" en la TV).
- `POST /api/network/detect` — re-detecta la TV.
- `POST /api/resolution` — cambia resolución/refresco (xrandr).

## Estado actual

✅ Funcional y probado contra la TV real: emparejado con `iapp.samsung`, volumen y silencio confirmados (`ok`).

## Pendiente (ajustes a fondo)

- [ ] Verificar encendido por Wake-on-LAN (TV apagada + cable Ethernet).
- [ ] [por definir en la siguiente sesión]

## Referencias

- Protocolo legacy: [samsungctl](https://github.com/Ape/samsungctl) (`remote_legacy.py`).
- Protocolo WebSocket moderno (8002), por si se cambia de TV: [samsung-tv-ws-api](https://github.com/xchwarze/samsung-tv-ws-api).
