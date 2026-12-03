---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-02
estado: pendiente
aliases: [Hexagonal, Arquitectura hexagonal, Puertos y adaptadores, Ports and Adapters]
---

# Arquitectura hexagonal (puertos y adaptadores)

> [!abstract] En una frase
> El **núcleo** de la aplicación (dominio y casos de uso) no conoce ninguna tecnología: se comunica con el exterior solo a través de **puertos**, interfaces que él mismo define, y unos **adaptadores** traducen cada puerto a HTTP, SQL, Stripe o lo que toque. Cambiar la base de datos o el framework se vuelve un detalle.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Anterior:** [[04 - Orientada a Eventos (EDA)|Orientada a eventos]] · **Siguiente:** [[06 - Serverless|Serverless]]

## Concepto clave

Patrón propuesto por Cockburn (2005) que aísla la lógica de la aplicación de sus dispositivos externos: el núcleo expone y requiere **puertos** (interfaces expresadas en el lenguaje del negocio) y cada tecnología se conecta mediante un **adaptador**. Las dependencias del código apuntan siempre **hacia el centro**.

## Analogía del mundo real

Una **laptop con puertos USB-C**. La laptop no sabe si conectarás un monitor, un disco o un teclado: solo define el puerto y su contrato. Para un monitor HDMI viejo usas un **adaptador** USB-C → HDMI; mañana compras uno DisplayPort y la laptop ni se entera. En el taller, el técnico conecta un **probador** al mismo puerto para diagnosticarla sin necesitar el monitor real.

| En la laptop | En el software |
|---|---|
| La placa base | El núcleo: dominio y casos de uso |
| El puerto USB-C | Un puerto: interfaz definida por el núcleo |
| Adaptador USB-C → HDMI | Adaptador: `RepositorioPedidosPostgres` |
| Teclado, monitor, disco | Tecnologías externas: HTTP, PostgreSQL, Stripe |
| El probador del técnico | Adaptadores en memoria para las pruebas |
| Cambiar de monitor sin abrir la laptop | Cambiar Postgres por MongoDB sin tocar el dominio |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 460" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Arquitectura hexagonal de MiTienda: núcleo con dominio y casos de uso, puertos en los bordes y adaptadores a izquierda y derecha">
<defs><marker id="hex-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<text x="72" y="20" text-anchor="middle" style="fill:var(--text-muted);font-size:11px;font-weight:700">Conductor (driving)</text>
<text x="648" y="20" text-anchor="middle" style="fill:var(--text-muted);font-size:11px;font-weight:700">Conducido (driven)</text>
<polygon points="510,225 435,355 285,355 210,225 285,95 435,95" style="fill:rgba(var(--color-purple-rgb),.10);stroke:var(--color-purple);stroke-width:2"/>
<polygon points="438,225 399,292 321,292 282,225 321,158 399,158" style="fill:rgba(var(--color-green-rgb),.16);stroke:var(--color-green);stroke-width:1.5"/>
<text x="360" y="122" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:700">Aplicación (casos de uso)</text>
<text x="360" y="139" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">orquesta el dominio</text>
<text x="360" y="214" text-anchor="middle" style="fill:var(--text-normal);font-size:14px;font-weight:700">Dominio</text>
<text x="360" y="232" text-anchor="middle" style="fill:var(--text-normal);font-size:11px">Pedido · LineaPedido</text>
<text x="360" y="248" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">reglas puras</text>
<text x="360" y="320" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">ConfirmarPedido · CancelarPedido</text>
<text x="360" y="336" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">ConsultarPedido</text>
<rect x="189" y="148" width="116" height="24" rx="6" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="247" y="164" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">ConfirmarPedido</text>
<rect x="189" y="278" width="116" height="24" rx="6" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="247" y="294" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">ConsultarPedido</text>
<rect x="415" y="148" width="116" height="24" rx="6" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="473" y="164" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">Catalogo</text>
<rect x="442" y="213" width="116" height="24" rx="6" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="500" y="229" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">PasarelaPago</text>
<rect x="415" y="278" width="116" height="24" rx="6" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="473" y="294" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">RepositorioPedidos</text>
<rect x="8" y="30" width="128" height="40" rx="10" style="fill:rgba(var(--color-blue-rgb),.18);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="72" y="55" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">React SPA</text>
<line x1="72" y1="70" x2="72" y2="97" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<rect x="8" y="100" width="128" height="44" rx="10" style="fill:rgba(var(--color-blue-rgb),.10);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="72" y="119" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Controlador REST</text>
<text x="72" y="135" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">Express</text>
<rect x="8" y="196" width="128" height="44" rx="10" style="fill:rgba(var(--color-blue-rgb),.10);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="72" y="215" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Suite de tests</text>
<text x="72" y="231" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">Vitest</text>
<rect x="8" y="284" width="128" height="44" rx="10" style="fill:rgba(var(--color-blue-rgb),.10);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="72" y="303" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">CLI / tarea batch</text>
<text x="72" y="319" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">cron, scripts</text>
<line x1="136" y1="122" x2="187" y2="155" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<line x1="136" y1="214" x2="187" y2="167" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<line x1="136" y1="306" x2="187" y2="293" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<rect x="584" y="112" width="128" height="44" rx="10" style="fill:rgba(var(--color-orange-rgb),.10);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="648" y="131" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Catálogo</text>
<text x="648" y="147" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">consulta SQL</text>
<rect x="584" y="203" width="128" height="44" rx="10" style="fill:rgba(var(--color-orange-rgb),.10);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="648" y="222" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Stripe</text>
<text x="648" y="238" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">API HTTP</text>
<rect x="584" y="272" width="128" height="44" rx="10" style="fill:rgba(var(--color-orange-rgb),.10);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="648" y="291" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">PostgreSQL</text>
<text x="648" y="307" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">adaptador Prisma</text>
<rect x="584" y="328" width="128" height="34" rx="10" style="fill:none;stroke:var(--color-orange);stroke-width:1.3;stroke-dasharray:5 3"/>
<text x="648" y="345" text-anchor="middle" style="fill:var(--text-normal);font-size:11px;font-weight:600">En memoria</text>
<text x="648" y="357" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">para los tests</text>
<line x1="531" y1="160" x2="582" y2="138" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<line x1="558" y1="225" x2="582" y2="225" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<line x1="531" y1="290" x2="582" y2="294" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#hex-flecha)"/>
<line x1="531" y1="296" x2="582" y2="340" style="stroke:var(--text-muted);stroke-width:1.3;stroke-dasharray:4 3" marker-end="url(#hex-flecha)"/>
<text x="360" y="398" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">→ llamadas en tiempo de ejecución · las dependencias del código apuntan siempre hacia el centro</text>
<text x="360" y="417" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">Puerto = interfaz que define el núcleo con su propio vocabulario · Adaptador = traductor hacia una tecnología</text>
<text x="360" y="436" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">Configurador (composition root): conecta cada adaptador con su puerto al arrancar la aplicación</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. MiTienda con arquitectura hexagonal: a la izquierda, quien usa la aplicación; a la derecha, lo que la aplicación usa. El hexágono no tiene nada que ver con «seis»: es solo una forma que deja espacio para dibujar puertos.</div>
</div>

### Vocabulario mínimo

| Término | Qué es | En MiTienda |
|---|---|---|
| **Núcleo** | Dominio + casos de uso. No importa frameworks, ORM ni SDK | `Pedido`, `ConfirmarPedidoServicio` |
| **Puerto de entrada** (*driving*, primario) | Lo que la aplicación **ofrece**: sus casos de uso | `ConfirmarPedido` |
| **Puerto de salida** (*driven*, secundario) | Lo que la aplicación **necesita** del exterior, dicho en su idioma | `Catalogo`, `PasarelaPago`, `RepositorioPedidos` |
| **Adaptador conductor** | Recibe un estímulo externo y llama a un puerto de entrada | Controlador REST, CLI, test |
| **Adaptador conducido** | Implementa un puerto de salida con una tecnología concreta | `RepositorioPedidosPostgres`, adaptador de Stripe |
| **Configurador** | Código de arranque que decide qué adaptador va en cada puerto | `main.ts` |

La asimetría izquierda/derecha es intencional: Cockburn (2005) dibujó el hexágono para romper con la imagen vertical de las [[02 - En Capas (N-Tier)|capas]], donde la base de datos queda «abajo» y parece el cimiento de todo. En el hexágono la base de datos es un dispositivo externo más, igual que el navegador.

> [!quote] Alistair Cockburn, *Hexagonal architecture* (2005)
> "developed and tested in isolation from its eventual run-time devices and databases"
>
> *Desarrollada y probada aislada de los dispositivos y bases de datos con los que finalmente se ejecutará.* Es parte de la intención del patrón: que la aplicación pueda ser conducida igual por usuarios, programas, pruebas automáticas o scripts.

### La clave: la dirección de las dependencias

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 272" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Comparación: en capas el negocio depende de Postgres; en hexagonal el adaptador de Postgres depende de una interfaz del núcleo">
<defs>
<marker id="hex2-gris" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker>
<marker id="hex2-rojo" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--color-red)"/></marker>
<marker id="hex2-verde" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--color-green)"/></marker>
</defs>
<text x="180" y="22" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:700">En capas</text>
<rect x="70" y="38" width="220" height="40" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="180" y="63" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Controlador HTTP</text>
<rect x="70" y="112" width="220" height="40" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="180" y="137" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Servicio de pedidos (negocio)</text>
<rect x="70" y="186" width="220" height="40" rx="10" style="fill:rgba(var(--color-green-rgb),.12);stroke:var(--color-green);stroke-width:1.5"/>
<text x="180" y="211" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">RepositorioPostgres (Prisma)</text>
<line x1="180" y1="78" x2="180" y2="109" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#hex2-gris)"/>
<text x="190" y="98" style="fill:var(--text-muted);font-size:10px">depende de</text>
<line x1="180" y1="152" x2="180" y2="183" style="stroke:var(--color-red);stroke-width:1.8" marker-end="url(#hex2-rojo)"/>
<text x="190" y="172" style="fill:var(--color-red);font-size:10px">el negocio importa Prisma</text>
<text x="180" y="256" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">El núcleo depende de la tecnología</text>
<line x1="358" y1="30" x2="358" y2="250" style="stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="540" y="22" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:700">Hexagonal</text>
<rect x="410" y="38" width="140" height="36" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="480" y="61" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Controlador REST</text>
<rect x="392" y="96" width="304" height="96" rx="12" style="fill:rgba(var(--color-purple-rgb),.06);stroke:var(--color-purple);stroke-width:1.3;stroke-dasharray:6 4"/>
<text x="404" y="112" style="fill:var(--text-muted);font-size:10px;font-weight:700">NÚCLEO</text>
<rect x="410" y="122" width="140" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.14);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="480" y="142" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">ConfirmarPedido</text>
<text x="480" y="157" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">caso de uso</text>
<rect x="574" y="122" width="116" height="44" rx="10" style="fill:var(--background-primary);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="632" y="140" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">«interfaz»</text>
<text x="632" y="155" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px">RepositorioPedidos</text>
<line x1="550" y1="144" x2="572" y2="144" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#hex2-gris)"/>
<line x1="480" y1="74" x2="480" y2="120" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#hex2-gris)"/>
<text x="488" y="92" style="fill:var(--text-muted);font-size:10px">llama</text>
<rect x="574" y="212" width="116" height="36" rx="10" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="632" y="234" text-anchor="middle" style="fill:var(--text-normal);font-size:11px">RepositorioPostgres</text>
<line x1="632" y1="212" x2="632" y2="168" style="stroke:var(--color-green);stroke-width:1.8" marker-end="url(#hex2-verde)"/>
<text x="640" y="206" style="fill:var(--color-green);font-size:10px">implementa</text>
<text x="540" y="266" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">La tecnología depende del núcleo (inversión de dependencias)</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 2. La diferencia no está en el dibujo sino en hacia dónde apuntan las dependencias: en hexagonal, el adaptador de Postgres depende de una interfaz que pertenece al núcleo.</div>
</div>

Martin (2017) generaliza esta idea en la **regla de dependencias** de *Clean Architecture*, y cita la arquitectura hexagonal como uno de sus antecedentes directos, junto con otras propuestas similares (la arquitectura cebolla es otra variante muy conocida). El fundamento es todavía más antiguo: Parnas (1972) propuso dividir los sistemas en módulos que **oculten las decisiones de diseño con más probabilidad de cambiar**. En una aplicación web, esas decisiones suelen ser la base de datos, el proveedor de pagos y el framework, justo lo que el hexágono deja fuera.

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** `ConfirmarPedido`. El mismo caso de uso se ejecuta desde la API REST que usa React, desde las pruebas automatizadas y desde un script de línea de comandos, sin cambiar una línea del núcleo.

**Stack:** TypeScript en todo el proyecto; Express como adaptador de entrada; Prisma + PostgreSQL y Stripe como adaptadores de salida; Vitest para las pruebas.

### Estructura del proyecto

```text
src/pedidos/
├── dominio/            Pedido, LineaPedido y errores de dominio, sin imports de frameworks
├── aplicacion/         ConfirmarPedidoServicio (casos de uso)
├── puertos.ts          interfaces de entrada y de salida
└── adaptadores/
    ├── entrada/        rest.controller.ts, cli.ts
    └── salida/         catalogo.postgres.ts, pedidos.postgres.ts, pedidos.memoria.ts, pago.stripe.ts
src/main.ts             configurador: conecta adaptadores con puertos
```

### Flujo del checkout

```mermaid
sequenceDiagram
    autonumber
    participant FE as React
    participant REST as Adaptador REST
    participant UC as ConfirmarPedido
    participant CAT as Adaptador Catálogo
    participant PAY as Adaptador Stripe
    participant DB as Adaptador PostgreSQL
    FE->>REST: POST /api/pedidos (JSON)
    REST->>UC: ejecutar(comando)
    Note over UC: Solo conoce las interfaces<br/>Catalogo, PasarelaPago y RepositorioPedidos
    UC->>CAT: cotizar(items)
    CAT-->>UC: líneas con precios
    UC->>UC: Pedido.crear() aplica las reglas
    UC->>PAY: cobrar(pedidoId, total)
    PAY-->>UC: cobro aprobado
    UC->>DB: guardar(pedido)
    UC-->>REST: PedidoConfirmado
    REST-->>FE: 201 Created
```

### 1. El dominio: reglas puras

`dominio/pedido.ts`. Ningún import de Express, Prisma ni Stripe:

```ts
export class Pedido {
  private constructor(
    readonly id: string,
    readonly lineas: LineaPedido[],
    private estado: EstadoPedido,
  ) {}

  static crear(id: string, lineas: LineaPedido[]) {
    if (lineas.length === 0) throw new PedidoVacio(id);
    return new Pedido(id, lineas, 'PENDIENTE');
  }

  total() {
    return this.lineas.reduce((suma, linea) => suma + linea.precio * linea.cantidad, 0);
  }

  confirmar() {
    this.estado = 'CONFIRMADO';
  }
}
```

### 2. Los puertos: el núcleo dice qué necesita

`puertos.ts`. Fíjate en el vocabulario: `cobrar`, no `paymentIntents.create`; `guardar`, no `INSERT`.

```ts
export interface ConfirmarPedido {
  ejecutar(comando: ConfirmarPedidoComando): Promise<PedidoConfirmado>;
}

export interface Catalogo {
  cotizar(items: ItemSolicitado[]): Promise<LineaPedido[]>;
}

export interface PasarelaPago {
  cobrar(pedidoId: string, monto: number): Promise<ResultadoCobro>;
}

export interface RepositorioPedidos {
  guardar(pedido: Pedido): Promise<void>;
  buscar(id: string): Promise<Pedido | null>;
}
```

### 3. El caso de uso: orquesta usando solo puertos

`aplicacion/confirmar-pedido.ts`:

```ts
export class ConfirmarPedidoServicio implements ConfirmarPedido {
  constructor(
    private readonly catalogo: Catalogo,
    private readonly pasarela: PasarelaPago,
    private readonly repositorio: RepositorioPedidos,
  ) {}

  async ejecutar({ pedidoId, items }: ConfirmarPedidoComando) {
    const lineas = await this.catalogo.cotizar(items);
    const pedido = Pedido.crear(pedidoId, lineas);
    const cobro = await this.pasarela.cobrar(pedido.id, pedido.total());
    if (!cobro.aprobado) throw new PagoRechazado(pedido.id);
    pedido.confirmar();
    await this.repositorio.guardar(pedido);
    return { pedidoId: pedido.id, total: pedido.total() };
  }
}
```

### 4. Los adaptadores: la tecnología vive en el borde

Adaptador conducido, `adaptadores/salida/pedidos.postgres.ts`:

```ts
export class RepositorioPedidosPostgres implements RepositorioPedidos {
  constructor(private readonly prisma: PrismaClient) {}

  async guardar(pedido: Pedido) {
    await this.prisma.pedido.create({ data: PedidoMapper.aFila(pedido) });
  }

  async buscar(id: string) {
    const fila = await this.prisma.pedido.findUnique({ where: { id }, include: { lineas: true } });
    return fila ? PedidoMapper.aDominio(fila) : null;
  }
}
```

El mismo puerto, otro adaptador, `adaptadores/salida/pedidos.memoria.ts`:

```ts
export class RepositorioPedidosEnMemoria implements RepositorioPedidos {
  private readonly pedidos = new Map<string, Pedido>();

  async guardar(pedido: Pedido) {
    this.pedidos.set(pedido.id, pedido);
  }

  async buscar(id: string) {
    return this.pedidos.get(id) ?? null;
  }

  todos() {
    return [...this.pedidos.values()];
  }
}
```

El adaptador de Stripe hace lo mismo con `PasarelaPago`: traduce `cobrar(pedidoId, monto)` a la API del proveedor (montos en centavos, clave de idempotencia, estados del pago) y devuelve un `ResultadoCobro` del dominio. Si mañana cambias a otro proveedor, solo se escribe otro adaptador.

Adaptador conductor, `adaptadores/entrada/rest.controller.ts`:

```ts
export function rutasPedidos(confirmarPedido: ConfirmarPedido) {
  const router = Router();
  router.post('/api/pedidos', async (req, res) => {
    const resultado = await confirmarPedido.ejecutar({ pedidoId: randomUUID(), items: req.body.items });
    res.status(201).json(resultado);
  });
  return router;
}
```

### 5. El configurador: donde todo se conecta

`main.ts`. Es el único archivo que conoce a la vez el núcleo y las tecnologías:

```ts
const PUERTO = 3000;
const prisma = new PrismaClient();

const confirmarPedido = new ConfirmarPedidoServicio(
  new CatalogoPostgres(prisma),
  new PasarelaStripe(new Stripe(process.env.STRIPE_SECRET_KEY)),
  new RepositorioPedidosPostgres(prisma),
);

const app = express();
app.use(express.json());
app.use(rutasPedidos(confirmarPedido));
app.listen(PUERTO);
```

### 6. La recompensa: pruebas en milisegundos

Las pruebas son otro adaptador conductor. No hay base de datos, ni red, ni Stripe:

```ts
test('no guarda el pedido si el cobro es rechazado', async () => {
  const repositorio = new RepositorioPedidosEnMemoria();
  const confirmarPedido = new ConfirmarPedidoServicio(
    new CatalogoFijo([{ productoId: 'LAP-01', precio: 18999 }]),
    new PasarelaQueRechaza(),
    repositorio,
  );

  await expect(confirmarPedido.ejecutar(comandoDePrueba)).rejects.toThrow(PagoRechazado);
  expect(repositorio.todos()).toHaveLength(0);
});
```

### También funciona en el frontend

El mismo principio sirve en React: el componente depende de un puerto, no de `fetch`.

```ts
export interface PedidosApi {
  confirmar(items: ItemCarrito[]): Promise<PedidoConfirmado>;
}

export const pedidosApiHttp: PedidosApi = {
  async confirmar(items) {
    const respuesta = await fetch('/api/pedidos', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ items }),
    });
    if (!respuesta.ok) throw new Error(`Error ${respuesta.status} al confirmar el pedido`);
    return respuesta.json();
  },
};
```

Con un *Context* inyectas `pedidosApiHttp` en producción y una implementación falsa en Storybook o en las pruebas de componentes.

> [!tip] Agregar una capacidad nueva es agregar un puerto
> ¿Quieres enviar un correo al confirmar? Defines el puerto `Notificador` en el núcleo, escribes el adaptador SMTP y lo conectas en `main.ts`. El dominio y las pruebas existentes no cambian.

## Ventajas vs. Desventajas

| ✅ Ventajas | ⚠️ Desventajas |
|---|---|
| Núcleo testeable sin base de datos ni red: pruebas en milisegundos | Más indirección: interfaces, mappers y DTO extra |
| Cambiar de tecnología (Postgres → MongoDB, Stripe → otro proveedor) toca un solo adaptador | Sobrediseño en CRUD simples: ceremonia sin beneficio |
| La lógica de negocio queda explícita y protegida; encaja con DDD | Curva de aprendizaje: conductor vs. conducido, dónde va cada cosa |
| El mismo caso de uso sirve a REST, CLI, colas y pruebas | Riesgo de puertos que filtran la tecnología, como `ejecutarSQL()` |
| Permite posponer decisiones: empezar con adaptadores en memoria | Mapear entre modelo de dominio y modelo de persistencia tiene un costo |
| Funciona dentro de un monolito o dentro de cada microservicio | No resuelve por sí sola el despliegue ni la escalabilidad |

## Cuándo usarla

**Escenario ideal:** un sistema de **larga vida** con **reglas de negocio ricas** y **varias integraciones externas** que pueden cambiar: pagos, envíos, facturación electrónica, ERP. Por ejemplo, un e-commerce con promociones complejas, una fintech, una aseguradora o un sistema logístico.

- Cuando quieres practicar TDD o necesitas pruebas rápidas del núcleo.
- Cuando el mismo caso de uso debe ser accesible por varios canales (web, app móvil, colas, tareas programadas).
- Cuando todavía no decidiste la tecnología de persistencia y quieres avanzar con el negocio.

**Cuándo no:** formularios CRUD sin reglas, prototipos desechables o scripts. Si el caso de uso solo valida y guarda, el hexágono añade capas sin proteger nada.

## Errores comunes

> [!warning] Puertos que hablan el idioma de la tecnología
> `guardarEnPostgres()`, `ejecutarQuery(sql)` o un puerto que devuelve un `Response` de Express. El puerto debe expresar **lo que el negocio necesita**, no cómo se implementa.

> [!warning] El dominio importando infraestructura
> Entidades con decoradores del ORM o tipos generados por Prisma dentro de `dominio/`. Si el dominio no compila sin la librería de base de datos, el hexágono tiene una fuga.

> [!warning] Lógica de negocio en los adaptadores
> El controlador decide el descuento o el adaptador de Stripe decide si el pedido se confirma. Los adaptadores **traducen**; las decisiones son del núcleo.

> [!warning] Confundirla con «capas con otros nombres»
> Renombrar `services/` a `application/` no la vuelve hexagonal. La prueba es simple: ¿quién define la interfaz del repositorio y hacia dónde apunta el `import`?

> [!info] Sobre la evidencia
> Busqué estudios empíricos revisados por pares específicos de la arquitectura hexagonal y no encontré ninguno sólido: casi toda la literatura es de practicantes (Cockburn, Martin). Su respaldo teórico viene del ocultamiento de información de Parnas (1972) y del principio de inversión de dependencias. Tómala como un buen patrón de diseño respaldado por la experiencia, no como algo medido experimentalmente.

## Relación con otras arquitecturas

- Nació como alternativa a las [[02 - En Capas (N-Tier)|capas]]: la diferencia no es cuántos niveles hay, sino que la persistencia pasa a ser un adaptador y no la base de todo.
- Es una forma de organizar **el interior** de una unidad desplegable: funciona dentro de un [[01 - Monolitica|monolito modular]] y dentro de cada [[03 - Microservicios|microservicio]].
- En [[04 - Orientada a Eventos (EDA)|EDA]], el broker es un adaptador más: un puerto de salida `PublicadorEventos` y un adaptador de entrada que consume la cola y llama al caso de uso.
- En [[06 - Serverless|serverless]], el *handler* de la función es solo un adaptador de entrada; mantener el núcleo aparte reduce la dependencia del proveedor de nube.

## Preguntas de repaso

> [!question]- ¿Qué es un puerto y quién lo define?
> Una interfaz expresada en el lenguaje del negocio. La define **el núcleo** según lo que ofrece (puerto de entrada) o lo que necesita (puerto de salida).

> [!question]- ¿Qué diferencia hay entre un adaptador conductor y uno conducido?
> El conductor inicia la interacción y llama al núcleo (controlador REST, CLI, test). El conducido es llamado por el núcleo a través de un puerto de salida e implementa ese puerto con una tecnología (Postgres, Stripe).

> [!question]- ¿Por qué un hexágono?
> Por nada relacionado con el número seis: Cockburn buscaba una figura que dejara espacio para dibujar varios puertos y que rompiera con la imagen vertical de las capas, donde la base de datos parece el cimiento.

> [!question]- ¿Qué papel juega el configurador o *composition root*?
> Es el código de arranque que crea los adaptadores concretos y los inyecta en los casos de uso. Es el único lugar que conoce a la vez el núcleo y la tecnología.

> [!question]- ¿Qué principio de Parnas (1972) respalda esta arquitectura?
> El ocultamiento de información: cada módulo debe ocultar una decisión de diseño con probabilidad de cambiar. El hexágono oculta la base de datos, el framework y los proveedores detrás de puertos.

> [!question]- ¿Cómo pruebas `ConfirmarPedido` sin base de datos ni Stripe?
> Inyectando adaptadores en memoria o falsos que implementan los mismos puertos, por ejemplo una pasarela que siempre rechaza y un repositorio en memoria.

## Referencias bibliográficas

- Cockburn, A. (2005, 4 de septiembre). *Hexagonal architecture*. https://alistair.cockburn.us/hexagonal-architecture/
- Cockburn, A., y Garrido de Paz, J. M. (2024). *Hexagonal architecture explained*. Humans and Technology.
- Martin, R. C. (2017). *Clean architecture: A craftsman's guide to software structure and design*. Prentice Hall.
- Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058. https://doi.org/10.1145/361598.361623

> [!info] Verificación
> URL y fecha del artículo de Cockburn, DOI de Parnas (Crossref) e ISBN de los libros (978-1-7375197-8-2 y 978-0-13-449416-6) comprobados el 1 de diciembre de 2026.
