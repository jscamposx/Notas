---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-01
estado: pendiente
aliases: [Microservicios, Arquitectura de microservicios, Microservices]
---

# Arquitectura de microservicios

> [!abstract] En una frase
> La aplicación se divide en **servicios pequeños y autónomos**, cada uno alineado con una capacidad de negocio, con **su propia base de datos** y su propio ciclo de despliegue. Se comunican por la red (HTTP, gRPC o mensajes) y cada equipo puede cambiar su servicio sin coordinarse con los demás.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Anterior:** [[02 - En Capas (N-Tier)|En capas]] · **Siguiente:** [[04 - Orientada a Eventos (EDA)|Orientada a eventos]]

## Concepto clave

Estilo que construye una aplicación como un **conjunto de servicios pequeños, cada uno en su propio proceso**, comunicados por mecanismos ligeros y desplegables de forma independiente (Lewis y Fowler, 2014). Newman (2021) lo resume como servicios **liberables por separado y modelados alrededor de un dominio de negocio**.

## Analogía del mundo real

Una **plaza de comidas** en lugar de un restaurante. Hay un puesto de tacos, uno de sushi, uno de postres y una caja central. Cada puesto tiene **su propia cocina, su propio refrigerador y su propio personal**; si el de sushi cierra para remodelar, los demás siguen vendiendo. Si los tacos se ponen de moda, ese puesto contrata más cocineros sin que los demás gasten un peso.

El precio es la coordinación. Un combo «tacos + postre» requiere que dos puestos se pongan de acuerdo, y si uno se queda sin ingredientes a mitad del pedido hay que **deshacer** lo que hizo el otro. Además, alguien tiene que administrar la plaza: limpieza, luz, seguridad.

| En la plaza de comidas | En el software |
|---|---|
| Cada puesto con cocina y refrigerador propios | Cada servicio con su código y su base de datos |
| La caja central y los letreros | API Gateway: punto de entrada único |
| Remodelar un puesto sin cerrar la plaza | Desplegar un servicio sin tocar los demás |
| Contratar más cocineros solo en tacos | Escalar solo el servicio con más carga |
| Deshacer el combo si falta un ingrediente | Transacciones compensatorias (sagas) |
| La administración de la plaza | Plataforma: contenedores, CI/CD, monitoreo |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 500" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Microservicios de MiTienda: navegador, API Gateway, cinco servicios con bases de datos propias y un broker de eventos">
<defs><marker id="ms-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="285" y="10" width="150" height="46" rx="10" style="fill:rgba(var(--color-blue-rgb),.12);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="360" y="30" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">Navegador</text>
<text x="360" y="47" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">React SPA</text>
<line x1="360" y1="57" x2="360" y2="83" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#ms-flecha)"/>
<rect x="200" y="86" width="320" height="50" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="360" y="107" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">API Gateway / BFF</text>
<text x="360" y="125" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">JWT · enrutado · rate limit · agregación</text>
<line x1="250" y1="136" x2="88" y2="181" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#ms-flecha)"/>
<line x1="305" y1="136" x2="223" y2="181" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#ms-flecha)"/>
<line x1="360" y1="136" x2="360" y2="181" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#ms-flecha)"/>
<rect x="20" y="184" width="120" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="80" y="208" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Catálogo</text>
<text x="80" y="226" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Node.js</text>
<rect x="160" y="184" width="120" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="220" y="208" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Carrito</text>
<text x="220" y="226" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Go</text>
<rect x="300" y="184" width="120" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="360" y="208" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Pedidos</text>
<text x="360" y="226" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">NestJS</text>
<rect x="440" y="184" width="120" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="500" y="208" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Pagos</text>
<text x="500" y="226" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Spring Boot</text>
<rect x="580" y="184" width="120" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="640" y="208" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Inventario</text>
<text x="640" y="226" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Python</text>
<line x1="421" y1="213" x2="437" y2="213" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#ms-flecha)"/>
<path d="M410 184 C 450 150, 600 150, 636 181" style="fill:none;stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#ms-flecha)"/>
<text x="523" y="152" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">REST / gRPC</text>
<line x1="80" y1="242" x2="80" y2="272" style="stroke:var(--text-muted);stroke-width:1.2"/>
<line x1="220" y1="242" x2="220" y2="272" style="stroke:var(--text-muted);stroke-width:1.2"/>
<line x1="360" y1="242" x2="360" y2="272" style="stroke:var(--text-muted);stroke-width:1.2"/>
<line x1="500" y1="242" x2="500" y2="272" style="stroke:var(--text-muted);stroke-width:1.2"/>
<line x1="640" y1="242" x2="640" y2="272" style="stroke:var(--text-muted);stroke-width:1.2"/>
<path d="M38 282 v46 a42 9 0 0 0 84 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.4"/>
<ellipse cx="80" cy="282" rx="42" ry="9" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.4"/>
<text x="80" y="306" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">MongoDB</text>
<text x="80" y="321" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">propia</text>
<path d="M178 282 v46 a42 9 0 0 0 84 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.4"/>
<ellipse cx="220" cy="282" rx="42" ry="9" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.4"/>
<text x="220" y="306" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">Redis</text>
<text x="220" y="321" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">propia</text>
<path d="M318 282 v46 a42 9 0 0 0 84 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.4"/>
<ellipse cx="360" cy="282" rx="42" ry="9" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.4"/>
<text x="360" y="306" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">PostgreSQL</text>
<text x="360" y="321" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">propia</text>
<path d="M458 282 v46 a42 9 0 0 0 84 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.4"/>
<ellipse cx="500" cy="282" rx="42" ry="9" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.4"/>
<text x="500" y="306" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">PostgreSQL</text>
<text x="500" y="321" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">propia</text>
<path d="M598 282 v46 a42 9 0 0 0 84 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.4"/>
<ellipse cx="640" cy="282" rx="42" ry="9" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.4"/>
<text x="640" y="306" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">PostgreSQL</text>
<text x="640" y="321" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">propia</text>
<line x1="412" y1="245" x2="412" y2="368" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-start="url(#ms-flecha)" marker-end="url(#ms-flecha)"/>
<line x1="552" y1="245" x2="552" y2="368" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-start="url(#ms-flecha)" marker-end="url(#ms-flecha)"/>
<line x1="692" y1="245" x2="692" y2="368" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-start="url(#ms-flecha)" marker-end="url(#ms-flecha)"/>
<rect x="20" y="372" width="680" height="46" rx="10" style="fill:rgba(var(--color-pink-rgb),.12);stroke:var(--color-pink);stroke-width:1.5"/>
<text x="360" y="392" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Broker de eventos (Kafka · RabbitMQ)</text>
<text x="360" y="409" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">PedidoCreado · StockReservado · PagoAprobado</text>
<line x1="495" y1="419" x2="495" y2="443" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#ms-flecha)"/>
<line x1="637" y1="419" x2="637" y2="443" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#ms-flecha)"/>
<rect x="430" y="446" width="130" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="495" y="466" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Notificaciones</text>
<text x="495" y="482" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">consume eventos</text>
<rect x="575" y="446" width="125" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="637" y="466" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Analítica</text>
<text x="637" y="482" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">consume eventos</text>
<text x="20" y="458" style="fill:var(--text-normal);font-size:11px;font-weight:600">Cada servicio tiene su propio:</text>
<text x="20" y="474" style="fill:var(--text-muted);font-size:10.5px">repositorio, pipeline CI/CD,</text>
<text x="20" y="489" style="fill:var(--text-muted);font-size:10.5px">contenedor y equipo responsable</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. MiTienda con microservicios: cada servicio tiene su base de datos y su tecnología; el frontend solo habla con el gateway; dentro conviven llamadas síncronas (línea continua) y eventos asíncronos (línea rosa punteada).</div>
</div>

### Las nueve características de Lewis y Fowler

Lewis y Fowler (2014) no dan una definición cerrada, sino nueve características que suelen aparecer juntas:

| # | Característica | Qué significa en la práctica |
|---|---|---|
| 1 | Componentización mediante servicios | Los componentes se reemplazan y despliegan por separado, a diferencia de las librerías |
| 2 | Organización por capacidades de negocio | Servicios y equipos por dominio (Pedidos, Pagos), no por capa técnica |
| 3 | Productos, no proyectos | El equipo es dueño del servicio también en producción: «tú lo construyes, tú lo operas» |
| 4 | Endpoints inteligentes, tuberías tontas | La lógica vive en los servicios; la red solo transporta mensajes, sin un ESB que orqueste |
| 5 | Gobierno descentralizado | Cada equipo elige el lenguaje y las herramientas que mejor le sirvan |
| 6 | Gestión de datos descentralizada | Cada servicio administra su propia base de datos (persistencia políglota) |
| 7 | Automatización de la infraestructura | Integración y despliegue continuos, pruebas automatizadas |
| 8 | Diseño para el fallo | Se asume que cualquier servicio puede caerse: timeouts, reintentos, monitoreo |
| 9 | Diseño evolutivo | Los servicios se pueden reemplazar o descartar sin afectar al resto |

> [!quote] Lewis y Fowler, *Microservices* (2014)
> "a suite of small services, each running in its own process"
>
> *Un conjunto de servicios pequeños, cada uno ejecutándose en su propio proceso.* La palabra clave no es «pequeño», sino **independiente**: si dos servicios siempre se despliegan juntos, en realidad son uno.

### Datos: una base de datos por servicio

Es la regla más difícil de aceptar viniendo de un [[01 - Monolitica|monolito]]: **ningún servicio lee las tablas de otro**. Si Pedidos necesita el nombre de un producto, se lo pide a Catálogo por su API o guarda una copia que actualiza con eventos.

Consecuencias directas:

- **No hay `JOIN` entre servicios.** Las consultas que cruzan dominios se resuelven componiendo llamadas en el gateway o con vistas de lectura alimentadas por eventos (CQRS, ver [[04 - Orientada a Eventos (EDA)|EDA]]).
- **No hay transacciones ACID entre servicios.** Un pedido que reserva stock y cobra se coordina con una **saga**: una secuencia de transacciones locales con acciones compensatorias si algo falla.
- **La consistencia es eventual.** Durante unos milisegundos (o segundos), Pedidos y Pagos pueden no estar de acuerdo.

### La ley de Conway

> [!info] Las arquitecturas copian a las organizaciones
> La **ley de Conway** (1968) dice que los sistemas tienden a reproducir la estructura de comunicación de la organización que los diseña. Con equipos de frontend, backend y DBA obtienes una arquitectura en capas; con equipos por dominio (Pedidos, Pagos, Catálogo) obtienes servicios por dominio. Por eso muchas empresas aplican la «maniobra inversa de Conway»: organizan primero a los equipos según la arquitectura que quieren obtener.

### El costo oculto de encadenar llamadas

Cada llamada síncrona suma latencia y **multiplica** la probabilidad de fallo. Si cada servicio está disponible el 99.9 % del tiempo y una petición atraviesa cinco en cadena, la disponibilidad total es 0.999⁵ ≈ 99.5 %:

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px;margin:14px 0;background:var(--background-secondary)">
<div style="display:flex;flex-wrap:wrap;align-items:center;justify-content:center;gap:6px;font-size:12.5px">
<div style="padding:8px 10px;border-radius:8px;border:1px solid var(--color-cyan);background:rgba(var(--color-cyan-rgb),.12);text-align:center"><b>Gateway</b><br><span style="color:var(--text-muted)">99.9 %</span></div>
<div style="color:var(--text-muted)">→</div>
<div style="padding:8px 10px;border-radius:8px;border:1px solid var(--color-purple);background:rgba(var(--color-purple-rgb),.12);text-align:center"><b>Pedidos</b><br><span style="color:var(--text-muted)">99.9 %</span></div>
<div style="color:var(--text-muted)">→</div>
<div style="padding:8px 10px;border-radius:8px;border:1px solid var(--color-purple);background:rgba(var(--color-purple-rgb),.12);text-align:center"><b>Inventario</b><br><span style="color:var(--text-muted)">99.9 %</span></div>
<div style="color:var(--text-muted)">→</div>
<div style="padding:8px 10px;border-radius:8px;border:1px solid var(--color-purple);background:rgba(var(--color-purple-rgb),.12);text-align:center"><b>Pagos</b><br><span style="color:var(--text-muted)">99.9 %</span></div>
<div style="color:var(--text-muted)">→</div>
<div style="padding:8px 10px;border-radius:8px;border:1px solid var(--color-purple);background:rgba(var(--color-purple-rgb),.12);text-align:center"><b>Notificaciones</b><br><span style="color:var(--text-muted)">99.9 %</span></div>
<div style="color:var(--text-muted)">=</div>
<div style="padding:8px 12px;border-radius:8px;border:2px solid var(--color-red);background:rgba(var(--color-red-rgb),.12);text-align:center"><b>≈ 99.5 %</b><br><span style="color:var(--text-muted)">~3.6 h caído al mes</span></div>
</div>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:10px">Figura 2. Un servicio al 99.9 % cae unos 43 minutos al mes; cinco en cadena síncrona caen unas 3.6 horas. Por eso los pasos que no necesitan respuesta inmediata se pasan a eventos.</div>
</div>

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** confirmar un pedido que debe reservar stock (Inventario) y cobrar (Pagos), cada uno con su propia base de datos.

**Stack:** React en el navegador; un API Gateway (o un BFF en Node); servicios en distintos lenguajes empaquetados en contenedores; PostgreSQL, Redis y MongoDB según el servicio; RabbitMQ o Kafka para eventos.

### Flujo del checkout (saga orquestada)

Aquí Pedidos actúa como **orquestador**: llama a cada servicio y, si algo falla, ejecuta la compensación.

```mermaid
sequenceDiagram
    autonumber
    participant FE as React
    participant GW as API Gateway
    participant PED as Pedidos
    participant INV as Inventario
    participant PAG as Pagos
    FE->>GW: POST /api/pedidos (JWT)
    GW->>PED: POST /pedidos
    PED->>PED: Guarda el pedido como PENDIENTE
    PED->>INV: POST /reservas
    INV-->>PED: 201 Stock reservado
    PED->>PAG: POST /cobros
    alt Pago aprobado
        PAG-->>PED: 201 Aprobado
        PED->>PED: Pedido CONFIRMADO
        PED-->>GW: 201 Created
    else Pago rechazado
        PAG-->>PED: 402 Rechazado
        PED->>INV: DELETE /reservas/123 (compensación)
        PED->>PED: Pedido CANCELADO
        PED-->>GW: 409 Pago rechazado
    end
    GW-->>FE: Respuesta final
```

### Infraestructura local con Docker Compose

Cada servicio con su base de datos, aunque compartan máquina en desarrollo:

```yaml
services:
  gateway:
    image: mitienda/gateway
    ports: ["8080:8080"]
  pedidos:
    image: mitienda/pedidos
    environment:
      DATABASE_URL: postgres://pedidos-db:5432/pedidos
      INVENTARIO_URL: http://inventario:8000
      PAGOS_URL: http://pagos:8080
  pedidos-db:
    image: postgres:16
  inventario:
    image: mitienda/inventario
    environment:
      DATABASE_URL: postgres://inventario-db:5432/inventario
  inventario-db:
    image: postgres:16
  carrito:
    image: mitienda/carrito
    environment:
      REDIS_URL: redis://carrito-cache:6379
  carrito-cache:
    image: redis:7
  broker:
    image: rabbitmq:3-management
```

### Llamar a otro servicio sin confiar en la red

En Pedidos, `src/clientes/inventario.client.ts`. Diseñar para el fallo significa: **timeout** siempre, **clave de idempotencia** para que un reintento no reserve dos veces y errores de dominio claros:

```ts
const TIMEOUT_MS = 2000;
const INVENTARIO_URL = process.env.INVENTARIO_URL;

export async function reservarStock(pedidoId: string, items: ItemPedido[]) {
  const respuesta = await fetch(`${INVENTARIO_URL}/reservas`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'Idempotency-Key': pedidoId },
    body: JSON.stringify({ pedidoId, items }),
    signal: AbortSignal.timeout(TIMEOUT_MS),
  });
  if (!respuesta.ok) throw new StockNoDisponible(pedidoId);
  return respuesta.json();
}
```

### El frontend solo conoce al gateway

En React, `src/features/checkout/checkout.api.ts`. El navegador no sabe cuántos servicios hay detrás, ni en qué lenguaje están:

```ts
const API_URL = import.meta.env.VITE_API_URL;

export async function enviarPedido(items: ItemCarrito[], token: string) {
  const respuesta = await fetch(`${API_URL}/api/pedidos`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${token}` },
    body: JSON.stringify({ items }),
  });
  if (!respuesta.ok) throw new Error(`Error ${respuesta.status} al confirmar el pedido`);
  return respuesta.json();
}
```

> [!tip] BFF: un backend por cada frontend
> Si tienes web y app móvil, considera un **Backend for Frontend** por cliente: una capa delgada que agrega las respuestas de varios servicios en el formato exacto que necesita esa pantalla. Newman (2021) lo presenta como alternativa a un gateway único que intenta servir a todos.

## Ventajas vs. Desventajas

| ✅ Ventajas | ⚠️ Desventajas |
|---|---|
| Despliegue independiente: cambiar Pagos sin redesplegar todo | Complejidad de sistema distribuido: latencia, red poco fiable, fallos parciales |
| Escalado granular: solo el servicio con carga | Sin transacciones ACID entre servicios: sagas y consistencia eventual |
| Aislamiento de fallos, si se diseña con timeouts y *circuit breakers* | Observabilidad obligatoria: trazas distribuidas y logs centralizados |
| Equipos autónomos alineados con el negocio | Alto costo operativo: un pipeline, contenedor y monitoreo por servicio |
| Libertad tecnológica por servicio | Pruebas end-to-end y de contrato más difíciles |
| Un servicio se puede reescribir entero sin tocar los demás | Fronteras mal elegidas = monolito distribuido |

Soldani et al. (2018) llegan a un balance parecido tras revisar sistemáticamente la literatura gris de la industria: las ganancias son reales, pero los dolores técnicos y operativos (gestión de datos distribuidos, pruebas, monitoreo, seguridad) también.

## Cuándo usarla

**Escenario ideal:** una organización con **varios equipos** que necesitan desplegar a ritmos distintos, sobre un dominio cuyas fronteras ya se entienden bien, y con partes que escalan de forma muy diferente (un catálogo con millones de lecturas frente a un servicio de pagos con pocas escrituras críticas).

Requisitos previos razonables:

- **Fronteras claras**, idealmente identificadas con DDD (*bounded contexts*). Si no las conoces, empieza con un [[01 - Monolitica|monolito modular]].
- **Madurez DevOps**: aprovisionamiento rápido, despliegue automatizado y monitoreo básico **antes** de partir el sistema.
- **Equipos que puedan ser dueños** de un servicio de punta a punta, incluida su operación.

**Cuándo no:** un equipo pequeño, un MVP o un dominio todavía en descubrimiento. El costo fijo de operar diez servicios no se paga con tres desarrolladores.

## Errores comunes

Taibi y Lenarduzzi (2018) entrevistaron a 72 desarrolladores con experiencia en microservicios y catalogaron **11 malos olores** (*bad smells*) específicos. Algunos de los más reconocibles:

> [!warning] Persistencia compartida (*shared persistence*)
> Varios servicios leen y escriben en la misma base de datos. Cualquier cambio de esquema rompe a todos y se pierde la independencia de despliegue.

> [!warning] Cortes equivocados (*wrong cuts*)
> Dividir por capas técnicas (un «servicio de frontend», un «servicio de base de datos») en lugar de por capacidades de negocio.

> [!warning] Dependencias cíclicas y endpoints en duro
> Pedidos llama a Pagos, que llama a Pedidos. O URLs e IP escritas en el código en lugar de descubrimiento de servicios y configuración.

> [!warning] Sin API Gateway y *microservice greedy*
> El frontend llama directamente a diez servicios, o se crea un servicio nuevo para cada pequeña funcionalidad hasta tener «nanoservicios» imposibles de operar.

> [!danger] El monolito distribuido
> Si para lanzar una funcionalidad hay que desplegar cuatro servicios en un orden concreto, tienes los costos de los microservicios sin ninguna de sus ventajas.

## Relación con otras arquitecturas

- Suele nacer de un [[01 - Monolitica|monolito]] que creció; el monolito modular es el paso intermedio y el patrón Strangler Fig, la vía de migración.
- Por dentro, cada servicio se organiza en [[02 - En Capas (N-Tier)|capas]] o, si tiene lógica rica, con [[05 - Hexagonal (Puertos y Adaptadores)|arquitectura hexagonal]].
- La comunicación asíncrona entre servicios es terreno de [[04 - Orientada a Eventos (EDA)|EDA]]: reduce el acoplamiento temporal y evita las cadenas de llamadas de la figura 2.
- Un microservicio puede desplegarse como un conjunto de funciones [[06 - Serverless|serverless]].

## Preguntas de repaso

> [!question]- ¿Cómo definen Lewis y Fowler (2014) el estilo de microservicios?
> Como el desarrollo de una aplicación como un conjunto de servicios pequeños, cada uno en su propio proceso, comunicados con mecanismos ligeros (a menudo HTTP) y desplegables de forma independiente mediante automatización.

> [!question]- ¿Por qué cada servicio debe tener su propia base de datos?
> Para conservar la autonomía: si dos servicios comparten tablas, un cambio de esquema los acopla y ya no se pueden desplegar por separado. Es el mal olor *shared persistence*.

> [!question]- ¿Cómo se mantiene la consistencia de un pedido que toca Inventario y Pagos?
> Con una **saga**: transacciones locales en cada servicio y acciones compensatorias (por ejemplo, liberar la reserva de stock) si un paso falla. La consistencia es eventual.

> [!question]- ¿Qué es un monolito distribuido?
> Un sistema dividido en servicios que siguen acoplados: deben desplegarse juntos o en orden. Suma la complejidad de la red sin la independencia de los microservicios.

> [!question]- ¿Qué rol cumple el API Gateway o el BFF?
> Es el punto de entrada único para el frontend: autentica, enruta, limita peticiones y agrega respuestas. El navegador no conoce la topología interna.

> [!question]- Si cinco servicios al 99.9 % se llaman en cadena, ¿cuál es la disponibilidad total?
> Aproximadamente 0.999⁵ ≈ 99.5 %: unas 3.6 horas de caída al mes en lugar de 43 minutos.

## Referencias bibliográficas

- Lewis, J., y Fowler, M. (2014, 25 de marzo). *Microservices: A definition of this new architectural term*. martinfowler.com. https://martinfowler.com/articles/microservices.html
- Newman, S. (2021). *Building microservices: Designing fine-grained systems* (2.ª ed.). O'Reilly Media.
- Soldani, J., Tamburri, D. A., y Van Den Heuvel, W.-J. (2018). The pains and gains of microservices: A systematic grey literature review. *Journal of Systems and Software, 146*, 215–232. https://doi.org/10.1016/j.jss.2018.09.082
- Taibi, D., y Lenarduzzi, V. (2018). On the definition of microservice bad smells. *IEEE Software, 35*(3), 56–62. https://doi.org/10.1109/MS.2018.2141031

> [!info] Verificación
> DOI comprobados en Crossref; Newman (2021) verificado por ISBN 978-1-492-03402-5 y en la ficha de O'Reilly (agosto de 2021), el 1 de diciembre de 2026.
