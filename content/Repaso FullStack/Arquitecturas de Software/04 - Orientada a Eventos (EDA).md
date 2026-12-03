---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-02
estado: pendiente
aliases: [EDA, Orientada a eventos, Arquitectura orientada a eventos, Event-Driven Architecture, Publish/Subscribe]
---

# Arquitectura orientada a eventos (EDA)

> [!abstract] En una frase
> Los componentes no se llaman entre sí: **publican hechos que ya ocurrieron** («PedidoCreado») en un intermediario, y quien esté interesado **reacciona** por su cuenta. El emisor no sabe quién escucha, ni cuántos, ni cuándo.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Anterior:** [[03 - Microservicios|Microservicios]] · **Siguiente:** [[05 - Hexagonal (Puertos y Adaptadores)|Hexagonal]]

## Concepto clave

Estilo en el que los componentes se comunican **produciendo y consumiendo eventos** (notificaciones de hechos pasados) a través de un intermediario, normalmente un broker de mensajes. Su fuerza es el **desacoplamiento en espacio, tiempo y sincronización** entre productores y consumidores (Eugster et al., 2003).

## Analogía del mundo real

Las **pantallas de turno de una taquería grande**. El cajero no camina a la plancha a decir «haz tres de pastor»: imprime la comanda y la cuelga en el riel (**publica un evento**). El taquero, el de las bebidas y el que arma los paquetes para llevar la ven y cada uno hace su parte (**consumidores**). Cuando la orden está lista, la pantalla muestra tu número y tú, que no estabas esperando junto a la plancha, te enteras (**notificación al frontend**).

Si el de las bebidas sale cinco minutos, las comandas se acumulan en el riel y no se pierden (**el broker hace de búfer**). Y si mañana contratan a alguien para las salsas, solo tiene que mirar el riel; el cajero no cambia nada (**nuevo consumidor sin tocar al productor**). El costo: nadie ve el pedido completo de un vistazo, y si el riel se cae, la cocina entera se detiene.

| En la taquería | En el software |
|---|---|
| Comanda colgada en el riel | Evento publicado en el broker |
| Cajero | Productor |
| Taquero, bebidas, empaque | Consumidores suscritos |
| Comandas acumuladas mientras alguien sale | Mensajes retenidos en la cola o en el log |
| Nuevo puesto de salsas | Nuevo consumidor, sin cambiar al productor |
| Tu número en la pantalla | Actualización al navegador por SSE o WebSocket |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 440" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Flujo de eventos: el servicio de pedidos guarda en su base y su outbox, un relay publica en el broker y cuatro consumidores reaccionan">
<defs><marker id="eda-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="16" y="16" width="160" height="50" rx="10" style="fill:rgba(var(--color-blue-rgb),.12);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="96" y="37" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">React SPA</text>
<text x="96" y="55" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">muestra el estado en vivo</text>
<line x1="130" y1="67" x2="130" y2="127" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#eda-flecha)"/>
<text x="138" y="102" style="fill:var(--text-muted);font-size:10.5px">POST</text>
<line x1="60" y1="129" x2="60" y2="69" style="stroke:var(--text-muted);stroke-width:1.5;stroke-dasharray:5 3" marker-end="url(#eda-flecha)"/>
<text x="68" y="102" style="fill:var(--text-muted);font-size:10.5px">SSE / WS</text>
<rect x="16" y="130" width="160" height="60" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="96" y="155" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">Servicio Pedidos</text>
<text x="96" y="174" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">productor</text>
<line x1="96" y1="190" x2="96" y2="220" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#eda-flecha)"/>
<path d="M38 232 v46 a58 10 0 0 0 116 0 v-46" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<ellipse cx="96" cy="232" rx="58" ry="10" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="96" y="258" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">BD + outbox</text>
<text x="96" y="273" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">misma transacción</text>
<line x1="156" y1="255" x2="227" y2="255" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#eda-flecha)"/>
<text x="191" y="247" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">relay</text>
<text x="191" y="270" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">publica</text>
<rect x="230" y="150" width="272" height="150" rx="12" style="fill:rgba(var(--color-pink-rgb),.08);stroke:var(--color-pink);stroke-width:1.5"/>
<text x="366" y="173" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">Broker / log de eventos</text>
<text x="366" y="190" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Kafka · RabbitMQ · EventBridge</text>
<rect x="244" y="202" width="60" height="40" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-pink-rgb),.6)"/>
<rect x="307" y="202" width="60" height="40" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-pink-rgb),.6)"/>
<rect x="370" y="202" width="60" height="40" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-pink-rgb),.6)"/>
<rect x="433" y="202" width="60" height="40" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-pink-rgb),.6)"/>
<text x="274" y="218" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Pedido</text>
<text x="274" y="231" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Creado</text>
<text x="337" y="218" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Stock</text>
<text x="337" y="231" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Reservado</text>
<text x="400" y="218" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Pago</text>
<text x="400" y="231" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Aprobado</text>
<text x="463" y="218" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Pedido</text>
<text x="463" y="231" text-anchor="middle" style="fill:var(--text-normal);font-size:9.5px">Confirmado</text>
<text x="366" y="262" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">offsets 0 → 3 · retención y replay</text>
<text x="366" y="280" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">orden garantizado por partición</text>
<line x1="502" y1="172" x2="553" y2="52" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#eda-flecha)"/>
<line x1="502" y1="204" x2="553" y2="132" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#eda-flecha)"/>
<line x1="502" y1="236" x2="553" y2="210" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#eda-flecha)"/>
<line x1="502" y1="268" x2="553" y2="288" style="stroke:var(--color-pink);stroke-width:1.3;stroke-dasharray:5 3" marker-end="url(#eda-flecha)"/>
<rect x="556" y="24" width="150" height="52" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="631" y="45" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Inventario</text>
<text x="631" y="62" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">reserva → StockReservado</text>
<rect x="556" y="104" width="150" height="52" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="631" y="125" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Pagos</text>
<text x="631" y="142" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">cobra → PagoAprobado</text>
<rect x="556" y="184" width="150" height="52" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="631" y="205" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Notificaciones</text>
<text x="631" y="222" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">envía el correo</text>
<rect x="556" y="264" width="150" height="52" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="631" y="285" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Analítica</text>
<text x="631" y="302" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">métricas en vivo</text>
<rect x="16" y="330" width="220" height="74" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="126" y="352" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:700">Espacio</text>
<text x="126" y="372" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">El productor no sabe quién</text>
<text x="126" y="388" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">ni cuántos consumen</text>
<rect x="250" y="330" width="220" height="74" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="360" y="352" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:700">Tiempo</text>
<text x="360" y="372" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">No necesitan estar activos</text>
<text x="360" y="388" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">al mismo tiempo</text>
<rect x="484" y="330" width="220" height="74" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="594" y="352" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:700">Sincronización</text>
<text x="594" y="372" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Publicar no bloquea; el aviso</text>
<text x="594" y="388" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">llega de forma asíncrona</text>
<text x="360" y="428" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Las tres dimensiones del desacoplamiento, según Eugster et al. (2003)</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. Checkout orientado a eventos: Pedidos guarda el pedido y el evento en la misma transacción (outbox), un relay lo publica en el broker y cada consumidor reacciona por su cuenta. El navegador recibe el estado final por SSE.</div>
</div>

> [!quote] Eugster et al., *The many faces of publish/subscribe* (2003)
> "full decoupling of the communicating entities in time, space, and synchronization"
>
> *Desacoplamiento total de las entidades que se comunican en tiempo, espacio y sincronización.* Los autores lo presentan como el denominador común de todas las variantes de publicación/suscripción, y lo usan para compararlas con paradigmas más tradicionales como las llamadas remotas o la memoria compartida.

### Evento, comando y consulta no son lo mismo

| | Evento | Comando | Consulta |
|---|---|---|---|
| Forma del nombre | Pasado: `PedidoCreado` | Imperativo: `CrearPedido` | Pregunta: `ObtenerPedido` |
| Destinatarios | Cualquiera suscrito (cero o muchos) | Uno concreto | Uno concreto |
| ¿Se puede rechazar? | No: ya ocurrió | Sí | No aplica |
| Respuesta esperada | Ninguna | Éxito o error | Datos |

Un «evento» llamado `EnviarCorreo` es en realidad un comando disfrazado: el productor está decidiendo qué debe pasar después, y eso reintroduce el acoplamiento que EDA quería eliminar.

### Cuatro cosas distintas bajo la misma etiqueta

Fowler (2017) advierte que «orientado a eventos» se usa para patrones muy diferentes, y conviene saber de cuál hablas:

<div style="display:flex;flex-wrap:wrap;gap:10px;margin:14px 0">
<div style="flex:1 1 230px;border:1px solid var(--background-modifier-border);border-top:4px solid var(--color-blue);border-radius:10px;padding:10px 12px;background:var(--background-secondary)">
<div style="font-weight:700;margin-bottom:4px">1 · Notificación de evento</div>
<div style="font-size:12.5px;color:var(--text-muted)">El evento solo avisa que algo pasó: <code>PedidoCreado { id: 1042 }</code>. Quien necesite detalles los consulta al emisor.</div>
<div style="font-size:12px;margin-top:6px">➕ Acoplamiento mínimo · ➖ Llamadas de vuelta al emisor</div>
</div>
<div style="flex:1 1 230px;border:1px solid var(--background-modifier-border);border-top:4px solid var(--color-purple);border-radius:10px;padding:10px 12px;background:var(--background-secondary)">
<div style="font-weight:700;margin-bottom:4px">2 · Estado transportado en el evento</div>
<div style="font-size:12.5px;color:var(--text-muted)">El evento lleva todos los datos que necesitan los consumidores (cliente, dirección, artículos) y cada uno guarda su propia copia.</div>
<div style="font-size:12px;margin-top:6px">➕ Autonomía: no consultan al emisor · ➖ Datos duplicados</div>
</div>
<div style="flex:1 1 230px;border:1px solid var(--background-modifier-border);border-top:4px solid var(--color-orange);border-radius:10px;padding:10px 12px;background:var(--background-secondary)">
<div style="font-weight:700;margin-bottom:4px">3 · Event sourcing</div>
<div style="font-size:12.5px;color:var(--text-muted)">No se guarda el estado actual, sino la secuencia de eventos. El estado se reconstruye reproduciéndolos.</div>
<div style="font-size:12px;margin-top:6px">➕ Auditoría completa y «viaje en el tiempo» · ➖ Curva de aprendizaje alta</div>
</div>
<div style="flex:1 1 230px;border:1px solid var(--background-modifier-border);border-top:4px solid var(--color-green);border-radius:10px;padding:10px 12px;background:var(--background-secondary)">
<div style="font-weight:700;margin-bottom:4px">4 · CQRS</div>
<div style="font-size:12.5px;color:var(--text-muted)">Separa el modelo que escribe (comandos) del que lee (consultas). No exige eventos, pero suele combinarse con event sourcing.</div>
<div style="font-size:12px;margin-top:6px">➕ Lecturas optimizadas por pantalla · ➖ Dos modelos que sincronizar</div>
</div>
</div>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin:-4px 0 14px">Figura 2. Los cuatro patrones que Fowler (2017) agrupa bajo la etiqueta «orientado a eventos».</div>

### Colas, pub/sub y logs

| Modelo | Cómo entrega | Ejemplo típico | Úsalo cuando |
|---|---|---|---|
| **Cola punto a punto** | Cada mensaje lo procesa **un** consumidor (consumidores en competencia) | RabbitMQ, Amazon SQS | Repartir trabajo: generar facturas, redimensionar imágenes |
| **Publicación/suscripción** | Cada suscriptor recibe **su copia** del evento | RabbitMQ con *exchange fanout*, Amazon SNS, EventBridge | Varios sistemas reaccionan al mismo hecho |
| **Log de eventos** | Los eventos se **conservan** en orden y cada consumidor lleva su posición (*offset*) | Apache Kafka, Redpanda | Releer el historial, alimentar analítica, reconstruir vistas |

### Garantías de entrega e idempotencia

- **Como máximo una vez:** rápido, pero un mensaje puede perderse.
- **Al menos una vez:** lo habitual. Nada se pierde, pero **puede llegar duplicado** (por ejemplo, si el consumidor procesa y se cae antes de confirmar).
- **Exactamente una vez:** algunos brokers lo ofrecen dentro de su propio ecosistema (como las transacciones de Kafka), pero en cuanto tocas una base de datos externa o una pasarela de pago, lo realista es «al menos una vez» con **consumidores idempotentes**: procesar dos veces el mismo evento debe dar el mismo resultado que procesarlo una.

### Coreografía u orquestación

| | Coreografía | Orquestación |
|---|---|---|
| Quién coordina | Nadie: cada servicio reacciona a los eventos de los demás | Un orquestador central (un servicio o un motor de workflows) |
| Acoplamiento | Bajo | El orquestador conoce a todos los participantes |
| Visibilidad del flujo | Difícil: la lógica está repartida | Alta: el flujo completo está en un lugar |
| Ejemplo | La saga de esta nota | La saga de [[03 - Microservicios\|Microservicios]], AWS Step Functions, Temporal |

### Sagas: consistencia sin transacciones distribuidas

Garcia-Molina y Salem (1987) propusieron las **sagas** para transacciones de larga duración: en lugar de una transacción enorme que bloquea recursos, se ejecuta una **secuencia de transacciones cortas**, y si una falla se ejecutan **transacciones compensatorias** que deshacen el efecto de las anteriores. La idea nació para una sola base de datos; hoy es la forma estándar de mantener la consistencia entre servicios que no comparten base de datos.

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** confirmar un pedido sin que el usuario espere a que Inventario, Pagos y Notificaciones terminen. El frontend recibe un `202 Accepted` inmediato y luego ve el estado final en vivo.

**Stack:** React; servicios en Node.js con Prisma y PostgreSQL; RabbitMQ o Kafka como broker; SSE (*Server-Sent Events*) para empujar el estado al navegador.

### Flujo del checkout (saga coreografiada)

```mermaid
sequenceDiagram
    autonumber
    participant FE as React
    participant PED as Pedidos
    participant BR as Broker
    participant INV as Inventario
    participant PAG as Pagos
    participant NOT as Notificaciones
    FE->>PED: POST /api/pedidos
    PED->>PED: Guarda pedido PENDIENTE y evento en outbox
    PED-->>FE: 202 Accepted con pedidoId
    PED-)BR: PedidoCreado
    BR-)INV: PedidoCreado
    INV->>INV: Reserva stock
    INV-)BR: StockReservado
    BR-)PAG: StockReservado
    PAG->>PAG: Cobra
    alt Cobro aprobado
        PAG-)BR: PagoAprobado
        BR-)PED: PagoAprobado
        PED->>PED: Pedido CONFIRMADO
        BR-)NOT: PagoAprobado
        NOT->>NOT: Envía el correo
    else Cobro rechazado
        PAG-)BR: PagoRechazado
        BR-)INV: PagoRechazado
        INV->>INV: Libera el stock (compensación)
        BR-)PED: PagoRechazado
        PED->>PED: Pedido CANCELADO
    end
    PED--)FE: Estado final por SSE
```

### El contrato: un evento bien formado

Conviene usar un formato estándar como **CloudEvents** (especificación de la CNCF) y versionar el tipo desde el primer día:

```json
{
  "specversion": "1.0",
  "type": "mitienda.pedidos.PedidoCreado.v1",
  "source": "/servicios/pedidos",
  "id": "9f1c2e7a-4b1d-4c3e-9a51-2d8f0c6b7e10",
  "time": "2026-12-01T18:30:00Z",
  "datacontenttype": "application/json",
  "data": {
    "pedidoId": "P-1042",
    "usuarioId": "U-7",
    "items": [{ "sku": "LAP-01", "cantidad": 1 }],
    "total": 18999
  }
}
```

### Productor con outbox

En Pedidos, `src/pedidos/crear-pedido.ts`. El pedido y el evento se guardan **en la misma transacción**: o se guardan los dos o ninguno.

```ts
export async function crearPedido(usuarioId: string, items: ItemPedido[]) {
  return prisma.$transaction(async (tx) => {
    const pedido = await tx.pedido.create({
      data: { usuarioId, estado: 'PENDIENTE', items: { create: items } },
    });
    await tx.outbox.create({
      data: { tipo: 'PedidoCreado', agregadoId: pedido.id, payload: { pedidoId: pedido.id, usuarioId, items } },
    });
    return pedido;
  });
}
```

Un proceso aparte (el *relay*) lee la tabla `outbox` y publica lo pendiente. Puede hacerlo por sondeo o con captura de cambios (CDC) usando herramientas como Debezium:

```ts
const TAMANO_LOTE = 100;

export async function publicarPendientes() {
  const eventos = await prisma.outbox.findMany({ where: { publicadoEn: null }, take: TAMANO_LOTE });
  for (const evento of eventos) {
    await broker.publicar('pedidos', evento.tipo, evento.payload, { messageId: evento.id });
    await prisma.outbox.update({ where: { id: evento.id }, data: { publicadoEn: new Date() } });
  }
}
```

### Consumidor idempotente

En Inventario, `src/consumidores/pedido-creado.ts`. Si el mismo evento llega dos veces, la segunda vez no hace nada:

```ts
broker.suscribir('pedidos', 'PedidoCreado', async (evento) => {
  const yaProcesado = await prisma.eventoProcesado.findUnique({ where: { id: evento.messageId } });
  if (yaProcesado) return;

  await prisma.$transaction(async (tx) => {
    await reservarStock(tx, evento.payload.items);
    await tx.eventoProcesado.create({ data: { id: evento.messageId } });
    await tx.outbox.create({
      data: { tipo: 'StockReservado', agregadoId: evento.payload.pedidoId, payload: { pedidoId: evento.payload.pedidoId } },
    });
  });
});
```

### Empujar el resultado al navegador

En Pedidos, un endpoint SSE que mantiene la conexión abierta y escribe cada cambio de estado:

```ts
app.get('/api/pedidos/:id/eventos', (req, res) => {
  res.set({ 'Content-Type': 'text/event-stream', 'Cache-Control': 'no-cache', Connection: 'keep-alive' });
  res.flushHeaders();
  const enviar = (estado: EstadoPedido) => res.write(`data: ${JSON.stringify({ estado })}\n\n`);
  const cancelar = suscribirseAEstado(req.params.id, enviar);
  req.on('close', cancelar);
});
```

En React, `src/features/checkout/useEstadoPedido.ts`. El mapa `TEXT` evita ternarios anidados:

```ts
const TEXT = {
  PENDIENTE: 'Procesando tu pedido…',
  CONFIRMADO: '¡Pedido confirmado! Te enviamos un correo.',
  CANCELADO: 'El pago fue rechazado. No se te cobró nada.',
};

export function useEstadoPedido(pedidoId: string) {
  const [estado, setEstado] = useState<EstadoPedido>('PENDIENTE');

  useEffect(() => {
    const fuente = new EventSource(`/api/pedidos/${pedidoId}/eventos`);
    fuente.onmessage = (mensaje) => setEstado(JSON.parse(mensaje.data).estado);
    return () => fuente.close();
  }, [pedidoId]);

  return { estado, mensaje: TEXT[estado] };
}
```

> [!tip] Diseña la interfaz para la consistencia eventual
> El botón «Pagar» no puede prometer «¡Listo!» si la respuesta fue `202 Accepted`. Muestra un estado intermedio («Procesando…»), actualízalo en vivo y permite que el usuario cierre la pestaña: el pedido seguirá su curso y el correo llegará igual.

## Ventajas vs. Desventajas

| ✅ Ventajas | ⚠️ Desventajas |
|---|---|
| Desacoplamiento en espacio, tiempo y sincronización | Consistencia eventual: el estado final tarda en reflejarse |
| Agregar consumidores sin tocar al productor (por ejemplo, Analítica) | Flujo difícil de seguir: hacen falta trazas distribuidas e IDs de correlación |
| El broker absorbe picos de carga como un búfer | Duplicados y desorden: consumidores idempotentes y orden por partición |
| Resiliencia: si Notificaciones cae, sus eventos esperan | Evolución de los esquemas de eventos a lo largo de los años |
| Cada consumidor escala por separado | Depuración y pruebas end-to-end más difíciles |
| Historial y auditoría naturales con event sourcing | Infraestructura extra: broker, outbox, colas de mensajes fallidos, monitoreo del retraso |

## Cuándo usarla

**Escenario ideal:** procesos de negocio donde **varios sistemas reaccionan al mismo hecho** y el usuario no necesita esperar a que todos terminen: confirmar pedidos, facturar, enviar notificaciones, actualizar analítica, sincronizar con un ERP.

- **Integración entre [[03 - Microservicios|microservicios]]**: sustituye cadenas de llamadas síncronas por reacciones independientes.
- **Picos de tráfico** (Black Friday, lanzamientos): el broker hace cola y los consumidores procesan a su ritmo.
- **Tiempo real e IoT**: es el modelo natural de una casa inteligente. Con MQTT, un sensor publica `MovimientoDetectado` y reaccionan por separado las luces, la alarma y el panel.
- **Auditoría y trazabilidad** (banca, logística, salud): con event sourcing, el historial es la fuente de verdad.

**Cuándo no:** CRUD simples, operaciones que exigen una respuesta inmediata y consistente («¿cuánto saldo tengo?») o equipos sin experiencia operando sistemas distribuidos.

## Errores comunes

> [!danger] La doble escritura
> Guardar en la base de datos y **después** publicar en el broker son dos operaciones separadas: si el proceso se cae entre ambas, el pedido existe pero nadie se entera (o al revés). La solución es el **patrón outbox** del ejemplo.

> [!danger] Consumidores que no son idempotentes
> Con entrega «al menos una vez», un consumidor de Pagos que no detecta duplicados **cobra dos veces**. Guarda el ID de cada evento procesado en la misma transacción que su efecto.

> [!warning] Eventos sin versión ni plan de evolución
> Overeem et al. (2021) estudiaron 19 sistemas con event sourcing a partir de entrevistas con 25 ingenieros. Identificaron cinco retos: evolución del sistema de eventos, curva de aprendizaje, falta de tecnología madura, reconstrucción de proyecciones y privacidad de los datos. Para el primero documentan cinco tácticas: **eventos versionados**, **esquema débil**, ***upcasting***, **transformación en el lugar** y **copiar y transformar**.

> [!warning] Mensajes venenosos sin cola de fallidos
> Un evento malformado que hace fallar al consumidor se reintenta para siempre y bloquea a los que vienen detrás. Configura reintentos con espera creciente y una **cola de mensajes fallidos** (*dead letter queue*) que alguien revise.

> [!warning] Usar eventos para todo
> Si el frontend necesita una respuesta para pintar la siguiente pantalla, una consulta síncrona es más simple y honesta que un evento con espera.

## Relación con otras arquitecturas

- Es el **estilo de comunicación** preferido entre [[03 - Microservicios|microservicios]], porque elimina el acoplamiento temporal de las llamadas en cadena.
- Dentro de un [[01 - Monolitica|monolito]] puede existir un bus de eventos en memoria, que facilita extraer módulos más adelante.
- En la [[05 - Hexagonal (Puertos y Adaptadores)|arquitectura hexagonal]], el broker es un adaptador más: un puerto de salida `PublicadorEventos` y un adaptador de entrada que consume la cola y llama al caso de uso.
- En [[06 - Serverless|serverless]] los eventos son la forma natural de disparar funciones: un archivo subido, un mensaje en una cola o un cambio en una tabla.
- Frente a las [[02 - En Capas (N-Tier)|capas]], que asumen petición y respuesta síncronas, EDA invierte el control: nadie pide, todos reaccionan.

## Preguntas de repaso

> [!question]- ¿Cuáles son las tres dimensiones de desacoplamiento de publicación/suscripción según Eugster et al. (2003)?
> **Espacio** (productor y consumidores no se conocen), **tiempo** (no necesitan estar activos a la vez) y **sincronización** (publicar no bloquea y los consumidores reciben avisos asíncronos).

> [!question]- ¿Qué diferencia hay entre un evento y un comando?
> El evento describe un hecho pasado, va a cero o muchos suscriptores y no se puede rechazar. El comando expresa una intención, va a un destinatario concreto y puede fallar.

> [!question]- ¿Qué problema resuelve el patrón outbox?
> La doble escritura: garantiza que el cambio en la base de datos y el evento se registren de forma atómica, porque el evento se guarda en una tabla de la misma transacción y otro proceso lo publica después.

> [!question]- ¿Qué es una saga y quién la propuso?
> Garcia-Molina y Salem (1987): una secuencia de transacciones locales en la que, si un paso falla, se ejecutan transacciones compensatorias que deshacen los anteriores.

> [!question]- ¿Por qué los consumidores deben ser idempotentes?
> Porque la mayoría de los brokers entregan «al menos una vez» y un mismo evento puede llegar duplicado. Procesarlo dos veces debe tener el mismo efecto que procesarlo una.

> [!question]- Nombra los cuatro patrones que Fowler (2017) agrupa bajo «orientado a eventos».
> Notificación de evento, transferencia de estado transportada en el evento, event sourcing y CQRS.

## Referencias bibliográficas

- Eugster, P. T., Felber, P. A., Guerraoui, R., y Kermarrec, A.-M. (2003). The many faces of publish/subscribe. *ACM Computing Surveys, 35*(2), 114–131. https://doi.org/10.1145/857076.857078
- Fowler, M. (2017, 7 de febrero). *What do you mean by "Event-Driven"?* martinfowler.com. https://martinfowler.com/articles/201701-event-driven.html
- Garcia-Molina, H., y Salem, K. (1987). Sagas. *ACM SIGMOD Record, 16*(3), 249–259. https://doi.org/10.1145/38714.38742
- Overeem, M., Spoor, M., Jansen, S., y Brinkkemper, S. (2021). An empirical characterization of event sourced systems and their schema evolution—Lessons from industry. *Journal of Systems and Software, 178*, Artículo 110970. https://doi.org/10.1016/j.jss.2021.110970

> [!info] Verificación
> DOI y resúmenes comprobados en Crossref y OpenAlex el 1 de diciembre de 2026. La cita textual de Eugster et al. proviene del resumen del artículo.
