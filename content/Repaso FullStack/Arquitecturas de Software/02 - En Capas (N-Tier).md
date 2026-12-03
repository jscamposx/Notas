---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-01
estado: pendiente
aliases: [En capas, Arquitectura en capas, N-Tier, N capas, Layered architecture, Tres capas]
---

# Arquitectura en capas (N-Tier)

> [!abstract] En una frase
> El código se organiza en **niveles horizontales de abstracción** (presentación, negocio, persistencia, datos) y cada nivel solo usa los servicios del inmediatamente inferior. Es la arquitectura que casi todos aprendimos primero, y la base de frameworks como Spring, NestJS, Laravel o Django.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Anterior:** [[01 - Monolitica|Monolítica]] · **Siguiente:** [[03 - Microservicios|Microservicios]]

## Concepto clave

Un sistema en capas agrupa sus responsabilidades en **niveles de abstracción apilados**: cada capa ofrece servicios a la de arriba y consume solo los de la de abajo (Buschmann et al., 1996). Las **capas** (*layers*) separan el código de forma lógica; los **niveles** (*tiers*) lo separan físicamente en máquinas o procesos (Fowler, 2002).

## Analogía del mundo real

Un **restaurante formal**. El cliente nunca entra a la cocina: habla con el **mesero** (presentación), que pasa la comanda al **chef** (negocio: decide cómo se prepara cada plato), que pide ingredientes al **almacenista** (persistencia), que los saca de la **despensa** (base de datos).

Cada rol solo trata con el de al lado. Puedes cambiar al mesero por una tablet de autoservicio sin que el chef se entere, porque la comanda (el contrato) sigue igual. Pero si el cliente pide «sin cebolla», el cambio viaja por toda la cadena.

| En el restaurante | En el software |
|---|---|
| Mesero | Capa de presentación (UI y controladores HTTP) |
| Chef y sus recetas | Capa de negocio (servicios y reglas) |
| Almacenista | Capa de persistencia (repositorios, ORM) |
| Despensa | Base de datos |
| La comanda en papel | El contrato entre capas: DTO, interfaces |
| Cambiar al mesero por una tablet | Reemplazar React por una app móvil sin tocar el negocio |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 470" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Cinco capas apiladas, de la interfaz a la base de datos, agrupadas en tres niveles físicos">
<defs><marker id="capas-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<text x="355" y="20" text-anchor="middle" style="fill:var(--text-muted);font-size:11px;font-weight:700;letter-spacing:.06em">CAPAS LÓGICAS (LAYERS)</text>
<text x="640" y="20" text-anchor="middle" style="fill:var(--text-muted);font-size:11px;font-weight:700;letter-spacing:.06em">TIERS FÍSICOS</text>
<line x1="70" y1="36" x2="70" y2="424" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#capas-flecha)"/>
<text x="56" y="230" text-anchor="middle" transform="rotate(-90 56 230)" style="fill:var(--text-muted);font-size:11.5px">Petición</text>
<line x1="112" y1="424" x2="112" y2="36" style="stroke:var(--text-muted);stroke-width:1.5;stroke-dasharray:5 3" marker-end="url(#capas-flecha)"/>
<text x="128" y="230" text-anchor="middle" transform="rotate(-90 128 230)" style="fill:var(--text-muted);font-size:11.5px">Respuesta</text>
<rect x="150" y="30" width="410" height="62" rx="10" style="fill:rgba(var(--color-blue-rgb),.12);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="170" y="57" style="fill:var(--text-normal);font-size:14px;font-weight:600">Presentación (UI)</text>
<text x="170" y="76" style="fill:var(--text-muted);font-size:11.5px">React SPA: páginas, componentes y estado de la interfaz</text>
<rect x="150" y="114" width="410" height="62" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="170" y="141" style="fill:var(--text-normal);font-size:14px;font-weight:600">Presentación HTTP (API)</text>
<text x="170" y="160" style="fill:var(--text-muted);font-size:11.5px">Controladores y rutas: validan, autentican y serializan DTO</text>
<rect x="150" y="198" width="410" height="62" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="170" y="225" style="fill:var(--text-normal);font-size:14px;font-weight:600">Lógica de negocio</text>
<text x="170" y="244" style="fill:var(--text-muted);font-size:11.5px">Servicios: reglas, cálculos y casos de uso</text>
<rect x="150" y="282" width="410" height="62" rx="10" style="fill:rgba(var(--color-green-rgb),.12);stroke:var(--color-green);stroke-width:1.5"/>
<text x="170" y="309" style="fill:var(--text-normal);font-size:14px;font-weight:600">Persistencia</text>
<text x="170" y="328" style="fill:var(--text-muted);font-size:11.5px">Repositorios y ORM: consultas, transacciones y mapeo</text>
<rect x="150" y="366" width="410" height="62" rx="10" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="170" y="393" style="fill:var(--text-normal);font-size:14px;font-weight:600">Base de datos</text>
<text x="170" y="412" style="fill:var(--text-muted);font-size:11.5px">PostgreSQL: tablas, índices y restricciones</text>
<line x1="355" y1="93" x2="355" y2="111" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#capas-flecha)"/>
<text x="366" y="107" style="fill:var(--text-muted);font-size:10.5px">HTTP / JSON por la red</text>
<line x1="355" y1="177" x2="355" y2="195" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#capas-flecha)"/>
<text x="366" y="191" style="fill:var(--text-muted);font-size:10.5px">llamada en el mismo proceso</text>
<line x1="355" y1="261" x2="355" y2="279" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#capas-flecha)"/>
<text x="366" y="275" style="fill:var(--text-muted);font-size:10.5px">llamada en el mismo proceso</text>
<line x1="355" y1="345" x2="355" y2="363" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#capas-flecha)"/>
<text x="366" y="359" style="fill:var(--text-muted);font-size:10.5px">SQL por la red</text>
<path d="M572 30 h10 v62 h-10" style="fill:none;stroke:var(--color-blue);stroke-width:2"/>
<text x="596" y="54" style="fill:var(--text-normal);font-size:12px;font-weight:700">Tier 1</text>
<text x="596" y="70" style="fill:var(--text-normal);font-size:11px">Cliente</text>
<text x="596" y="85" style="fill:var(--text-muted);font-size:10.5px">(navegador)</text>
<path d="M572 114 h10 v230 h-10" style="fill:none;stroke:var(--color-purple);stroke-width:2"/>
<text x="596" y="206" style="fill:var(--text-normal);font-size:12px;font-weight:700">Tier 2</text>
<text x="596" y="222" style="fill:var(--text-normal);font-size:11px">Servidor de</text>
<text x="596" y="237" style="fill:var(--text-normal);font-size:11px">aplicación</text>
<text x="596" y="253" style="fill:var(--text-muted);font-size:10.5px">(Node/Express)</text>
<path d="M572 366 h10 v62 h-10" style="fill:none;stroke:var(--color-orange);stroke-width:2"/>
<text x="596" y="390" style="fill:var(--text-normal);font-size:12px;font-weight:700">Tier 3</text>
<text x="596" y="406" style="fill:var(--text-normal);font-size:11px">Servidor</text>
<text x="596" y="421" style="fill:var(--text-normal);font-size:11px">de BD</text>
<text x="360" y="455" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">Capas = separación lógica del código · Tiers = separación física en máquinas o procesos</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. MiTienda en capas: cinco capas lógicas desplegadas en tres niveles físicos. Cada capa solo llama a la inmediatamente inferior.</div>
</div>

### Un poco de historia

La idea viene de lejos. Dijkstra (1968) estructuró el sistema operativo **THE** como una jerarquía de niveles: cada nivel ofrecía una abstracción al de arriba (el más bajo, por ejemplo, ocultaba la asignación del procesador) y solo usaba los servicios de los de abajo. Esa jerarquía le permitió **probar el sistema nivel por nivel**. Las pilas de red (OSI, TCP/IP) son otro ejemplo clásico: HTTP no sabe nada de cables, y Ethernet no sabe nada de HTTP.

En aplicaciones empresariales, Fowler (2002) popularizó las tres capas principales: **presentación**, **dominio** y **fuente de datos**. Además separó dos conceptos que suelen confundirse:

| | Capa (*layer*) | Nivel (*tier*) |
|---|---|---|
| Naturaleza | Lógica: carpetas, módulos, paquetes | Física: máquinas, contenedores, procesos |
| Pregunta | ¿Qué responsabilidad tiene este código? | ¿Dónde se ejecuta? |
| Ejemplo | `presentation/`, `business/`, `persistence/` | Navegador, servidor Node, servidor PostgreSQL |
| Comunicación | Llamadas a funciones | Red (HTTP, SQL sobre TCP) |

Una aplicación de tres capas puede desplegarse en un solo nivel (todo en tu laptop) o en tres. «Tenemos tres capas» no significa «tenemos tres servidores».

### Capas cerradas y capas abiertas

- **Cerrada** (estricta): la petición **debe** atravesarla; no se puede saltar. Es la opción por defecto, porque crea **capas de aislamiento**: si cambias la persistencia, la presentación ni se entera.
- **Abierta** (relajada): las capas superiores pueden saltársela. Útil para una capa de servicios compartidos (logging, correo) que cualquiera puede usar.

Buschmann et al. (1996) llaman a la primera variante *strict layering* y a la segunda *relaxed layered system*: la relajada gana flexibilidad y rendimiento a cambio de perder mantenibilidad.

> [!quote] Buschmann et al., *Pattern-Oriented Software Architecture* (1996)
> "each group of subtasks is at a particular level of abstraction"
>
> *Cada grupo de subtareas está en un nivel de abstracción determinado.* Es la condición para que el patrón Layers encaje: si no puedes ordenar tus responsabilidades de más abstracto a más concreto, las capas te van a estorbar.

### Particionado técnico

Richards y Ford (2020) señalan que la arquitectura en capas está **particionada técnicamente**: el código se agrupa por su rol técnico (UI, negocio, datos) y no por funcionalidad de negocio. La consecuencia es que una funcionalidad nueva casi siempre atraviesa todas las capas:

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px;margin:14px 0;background:var(--background-secondary)">
<div style="display:grid;grid-template-columns:minmax(92px,1.1fr) repeat(3,minmax(0,1fr));gap:6px;font-size:12.5px;line-height:1.3">
<div></div>
<div style="text-align:center;font-weight:700;padding:4px">Catálogo</div>
<div style="text-align:center;font-weight:700;padding:4px;color:var(--color-orange)">Pedidos ✎</div>
<div style="text-align:center;font-weight:700;padding:4px">Pagos</div>
<div style="font-weight:600;color:var(--text-muted);padding:6px 4px">Presentación UI</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">CatalogoPage</div>
<div style="padding:6px;border-radius:6px;background:rgba(var(--color-orange-rgb),.2);border:1px solid var(--color-orange);text-align:center">CheckoutPage</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">PagoForm</div>
<div style="font-weight:600;color:var(--text-muted);padding:6px 4px">Presentación HTTP</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">CatalogoController</div>
<div style="padding:6px;border-radius:6px;background:rgba(var(--color-orange-rgb),.2);border:1px solid var(--color-orange);text-align:center">PedidosController</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">PagosController</div>
<div style="font-weight:600;color:var(--text-muted);padding:6px 4px">Negocio</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">CatalogoService</div>
<div style="padding:6px;border-radius:6px;background:rgba(var(--color-orange-rgb),.2);border:1px solid var(--color-orange);text-align:center">PedidosService</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">PagosService</div>
<div style="font-weight:600;color:var(--text-muted);padding:6px 4px">Persistencia</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">ProductoRepository</div>
<div style="padding:6px;border-radius:6px;background:rgba(var(--color-orange-rgb),.2);border:1px solid var(--color-orange);text-align:center">PedidoRepository</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">PagoRepository</div>
<div style="font-weight:600;color:var(--text-muted);padding:6px 4px">Base de datos</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">productos</div>
<div style="padding:6px;border-radius:6px;background:rgba(var(--color-orange-rgb),.2);border:1px solid var(--color-orange);text-align:center">pedidos · cupones</div>
<div style="padding:6px;border-radius:6px;background:var(--background-primary);text-align:center">pagos</div>
</div>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:10px">Figura 2. Agregar un «cupón de descuento» al checkout obliga a tocar una pieza en cada capa (columna resaltada).</div>
</div>

Esto también moldea a los equipos: es habitual tener un equipo de frontend, otro de backend y otro de base de datos, y que cualquier funcionalidad requiera coordinar a los tres.

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** confirmar un pedido. Para enfocarnos en las capas, dejamos fuera el cobro (sería otro servicio llamado desde la capa de negocio; ver [[01 - Monolitica|Monolítica]]).

**Stack:** React + TanStack Query en el navegador (tier 1), Node.js/Express + Prisma en el servidor (tier 2) y PostgreSQL en su propio servidor (tier 3).

### Estructura del proyecto

```text
backend/src/
├── presentation/              controladores, rutas, DTO y validación (zod)
│   └── pedidos.controller.ts
├── business/                  servicios con las reglas de negocio
│   └── pedidos.service.ts
├── persistence/               repositorios (Prisma)
│   ├── pedidos.repository.ts
│   └── productos.repository.ts
└── server.ts
frontend/src/features/checkout/   CheckoutPage, componentes y cliente de la API
```

### Flujo del checkout

```mermaid
sequenceDiagram
    autonumber
    participant UI as React (Presentación UI)
    participant C as PedidosController
    participant S as PedidosService
    participant R as Repositorios
    participant DB as PostgreSQL
    UI->>C: POST /api/pedidos (JSON)
    C->>C: Valida el formato y autentica
    C->>S: confirmarPedido(usuarioId, items)
    S->>R: buscarPorIds(ids)
    R->>DB: SELECT productos
    DB-->>R: filas
    R-->>S: lista de productos
    S->>S: Reglas: stock suficiente y total
    S->>R: crear(pedido)
    R->>DB: BEGIN, UPDATE stock, INSERT pedido, COMMIT
    R-->>S: Pedido
    S-->>C: Pedido
    C-->>UI: 201 Created con el DTO
```

### Código por capa

**Presentación HTTP**, `presentation/pedidos.controller.ts`. Solo traduce HTTP ↔ llamadas al negocio:

```ts
import { Router } from 'express';
import { z } from 'zod';
import { pedidosService } from '../business/pedidos.service';

const CrearPedidoSchema = z.object({
  items: z
    .array(z.object({ productoId: z.string(), cantidad: z.number().int().positive() }))
    .min(1),
});

export const pedidosRouter = Router();

pedidosRouter.post('/api/pedidos', async (req, res) => {
  const { items } = CrearPedidoSchema.parse(req.body);
  const pedido = await pedidosService.confirmarPedido(req.usuario.id, items);
  res.status(201).json({ id: pedido.id, total: pedido.total, estado: pedido.estado });
});
```

**Negocio**, `business/pedidos.service.ts`. Aquí viven las reglas; no sabe nada de HTTP:

```ts
import { productosRepository } from '../persistence/productos.repository';
import { pedidosRepository } from '../persistence/pedidos.repository';

export const pedidosService = {
  async confirmarPedido(usuarioId: string, items: ItemPedido[]) {
    const productos = await productosRepository.buscarPorIds(items.map((item) => item.productoId));
    validarStock(productos, items);
    const total = calcularTotal(productos, items);
    return pedidosRepository.crear({ usuarioId, items, total });
  },
};
```

**Persistencia**, `persistence/pedidos.repository.ts`. Aquí viven las consultas y las transacciones:

```ts
import { prisma } from './prisma';

export const pedidosRepository = {
  crear({ usuarioId, items, total }: NuevoPedido) {
    return prisma.$transaction(async (tx) => {
      for (const item of items) {
        await tx.producto.update({
          where: { id: item.productoId },
          data: { stock: { decrement: item.cantidad } },
        });
      }
      return tx.pedido.create({
        data: { usuarioId, total, estado: 'CONFIRMADO', items: { create: items } },
      });
    });
  },
};
```

**Presentación UI**, `frontend/src/features/checkout/BotonConfirmar.tsx`. La UI es delgada: muestra y envía, pero no decide precios ni stock:

```tsx
const TEXT = {
  confirmar: 'Confirmar pedido',
  procesando: 'Procesando…',
};

export function BotonConfirmar({ items }: { items: ItemCarrito[] }) {
  const { mutate, isPending } = useMutation({ mutationFn: () => enviarPedido(items) });

  return (
    <button onClick={() => mutate()} disabled={isPending}>
      {isPending ? TEXT.procesando : TEXT.confirmar}
    </button>
  );
}
```

> [!tip] Haz que el linter vigile las capas
> Con la regla `no-restricted-imports` de ESLint, la presentación no puede importar la persistencia ni Prisma. Así la regla de capas cerradas deja de depender de la buena voluntad del equipo:
>
> ```js
> export default [
>   {
>     files: ['src/presentation/**'],
>     rules: {
>       'no-restricted-imports': ['error', { patterns: ['**/persistence/**', '@prisma/client'] }],
>     },
>   },
> ];
> ```

> [!danger] Nunca confíes en el total que manda el frontend
> El cliente puede modificar cualquier petición desde DevTools. Precios, descuentos y stock se **recalculan en la capa de negocio** del servidor, aunque React ya los haya mostrado.

## Ventajas vs. Desventajas

| ✅ Ventajas | ⚠️ Desventajas |
|---|---|
| Fácil de entender; es la base de MVC, Spring, NestJS o Django | Antipatrón *sinkhole*: capas que solo pasan datos sin aportar lógica |
| Separación de responsabilidades: cambiar la UI no toca la BD | Particionado técnico: un cambio de negocio atraviesa todas las capas |
| Dependencias locales: cada capa solo conoce la de abajo | Cambios en cascada cuando una capa inferior cambia su interfaz |
| Capas reutilizables e intercambiables (otro motor de BD, otra UI) | Menor eficiencia: cada capa transforma los datos (DTO → entidad → fila) |
| Testeable por capa, simulando la inferior | El negocio suele quedar acoplado a la persistencia |
| Los tiers permiten escalar y proteger cada nivel por separado | Desplegada como un artefacto, escala igual que un [[01 - Monolitica\|monolito]] |

Varias de estas ventajas (reutilización, dependencias locales, intercambiabilidad) y desventajas (cambios en cascada, menor eficiencia, dificultad para elegir la granularidad de las capas) son las que Buschmann et al. (1996) documentan para el patrón Layers.

## Cuándo usarla

**Escenario ideal:** aplicaciones de gestión con lógica de negocio moderada, es decir, CRUD con reglas: back-offices, sistemas escolares, intranets, inventarios o un ERP pequeño. También cuando el equipo está empezando o el framework ya la propone.

- Como estructura interna de un [[01 - Monolitica|monolito]] o de cada [[03 - Microservicios|microservicio]] sencillo.
- Cuando el equipo está organizado por especialidad (frontend, backend, datos).
- Cuando el presupuesto y el plazo son ajustados: es la opción con menos ceremonia.

**Cuándo buscar otra cosa:**

- Si el dominio es complejo o depende de muchas integraciones externas, la [[05 - Hexagonal (Puertos y Adaptadores)|arquitectura hexagonal]] protege mejor el negocio.
- Si partes del sistema necesitan escalar o desplegarse por separado, mira [[03 - Microservicios|microservicios]].

## Errores comunes

> [!warning] El sumidero (*architecture sinkhole*)
> Richards y Ford (2020) llaman así a las peticiones que atraviesan capas que no hacen nada: el controlador llama al servicio, que llama al repositorio, que hace un `SELECT`, y nadie aporta lógica. Unas cuantas rutas así son normales; si son la mayoría, el sistema es un CRUD y las capas solo añaden burocracia.

> [!warning] Saltarse capas sin decidirlo
> Un controlador que importa Prisma «para ir más rápido» rompe el aislamiento: ahora un cambio en la base de datos rompe la API. Si una capa debe ser abierta, que sea una decisión documentada, no un atajo.

> [!warning] Lógica de negocio en el lugar equivocado
> Reglas en el controlador, en componentes de React o repartidas en *triggers* y procedimientos almacenados. La regla debe vivir en **un solo lugar**: la capa de negocio.

> [!warning] Entidades del ORM viajando hasta la UI
> Si devuelves el modelo de Prisma tal cual, el frontend queda acoplado al esquema de la base de datos (y puedes filtrar campos sensibles como `passwordHash`). Usa DTO en la frontera HTTP.

## Relación con otras arquitecturas

- Es la organización interna más común dentro de un [[01 - Monolitica|monolito]].
- La [[05 - Hexagonal (Puertos y Adaptadores)|arquitectura hexagonal]] nació como alternativa a las capas: invierte la dependencia negocio → persistencia para que el núcleo no conozca la tecnología.
- En [[03 - Microservicios|microservicios]], cada servicio suele tener sus propias capas internas; la diferencia es que el corte principal pasa a ser **por dominio**, no por rol técnico.
- Una función de [[06 - Serverless|serverless]] es tan pequeña que normalmente no necesita capas; la lógica compartida se extrae a librerías.

## Preguntas de repaso

> [!question]- ¿Qué diferencia hay entre una capa (*layer*) y un nivel (*tier*)?
> La capa es una separación **lógica** del código (responsabilidades); el nivel es una separación **física** (dónde se ejecuta: máquina, contenedor o proceso). Tres capas pueden correr en un solo nivel.

> [!question]- ¿Qué es una capa cerrada y qué gana el sistema con ella?
> Una capa que la petición no puede saltarse. Crea **capas de aislamiento**: los cambios en una capa no se propagan a las que no son vecinas.

> [!question]- ¿Qué es el antipatrón *architecture sinkhole*?
> Peticiones que atraviesan varias capas sin que ninguna aporte lógica, solo pasando datos. Si es lo habitual, las capas no están justificando su costo.

> [!question]- ¿Por qué se dice que la arquitectura en capas está particionada técnicamente?
> Porque agrupa el código por rol técnico (UI, negocio, datos) y no por dominio. Por eso un cambio de negocio, como un cupón de descuento, suele tocar todas las capas.

> [!question]- ¿Qué sistema histórico mostró el valor de estructurar el software en niveles jerárquicos?
> El sistema operativo THE, de Dijkstra (1968): cada nivel construía una abstracción sobre el inferior, lo que permitió probarlo nivel por nivel.

> [!question]- ¿Dónde debe recalcularse el total de un pedido y por qué?
> En la capa de negocio del servidor, porque cualquier dato que venga del cliente puede estar manipulado.

## Referencias bibliográficas

- Buschmann, F., Meunier, R., Rohnert, H., Sommerlad, P., y Stal, M. (1996). *Pattern-oriented software architecture: Vol. 1. A system of patterns*. Wiley.
- Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346. https://doi.org/10.1145/363095.363143
- Fowler, M. (2002). *Patterns of enterprise application architecture*. Addison-Wesley.
- Richards, M., y Ford, N. (2020). *Fundamentals of software architecture: An engineering approach*. O'Reilly Media.

> [!info] Verificación
> DOI de Dijkstra comprobado en Crossref; libros verificados por ISBN en Open Library (978-0-471-95869-7, 978-0-321-12742-6 y 978-1-492-04345-4) el 1 de diciembre de 2026.
