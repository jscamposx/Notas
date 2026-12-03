---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-01
estado: pendiente
aliases: [Monolítica, Arquitectura monolítica, Monolito, Monolito modular]
---

# Arquitectura monolítica

> [!abstract] En una frase
> Toda la aplicación (interfaz, lógica de negocio y acceso a datos) se construye, se prueba y se despliega como **una sola unidad**. Es el punto de partida natural de casi cualquier proyecto y, bien modularizada, sigue siendo una opción seria.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Siguiente:** [[02 - En Capas (N-Tier)|En capas (N-Tier)]]

## Concepto clave

Un monolito es una aplicación **cuyos módulos no pueden ejecutarse de forma independiente**, porque comparten los recursos de la misma máquina: memoria, base de datos y archivos (Dragoni et al., 2017). Se compila y despliega como un único artefacto y escala clonándose completo.

## Analogía del mundo real

Un **restaurante familiar con una sola cocina**. El mismo equipo toma pedidos, cocina, cobra y lava platos. Todo está a un paso: para coordinarse basta con gritar «¡sale una pizza!». Abrir el negocio es barato y rápido.

El problema llega con el éxito. Si los sábados se triplican los pedidos de pizza, no puedes ampliar solo «la parte de pizzas»: tienes que abrir **otro restaurante completo**. Y si la freidora se incendia, cierra todo el local.

| En el restaurante | En el software |
|---|---|
| Una sola cocina para todo | Un solo proceso con todos los módulos |
| Gritar el pedido al compañero | Llamar a una función en memoria, sin red |
| Abrir otro local idéntico | Escalar horizontalmente clonando la app entera |
| La freidora incendia el local | Una fuga de memoria en un módulo tumba toda la aplicación |
| Remodelar la cocina obliga a cerrar | Cualquier cambio obliga a redesplegar todo |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 360" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Diagrama de un monolito: navegador, un único proceso con seis módulos y una sola base de datos">
<defs><marker id="mono-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="16" y="130" width="130" height="84" rx="10" style="fill:rgba(var(--color-blue-rgb),.12);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="81" y="162" text-anchor="middle" style="fill:var(--text-normal);font-size:14px;font-weight:600">Navegador</text>
<text x="81" y="182" text-anchor="middle" style="fill:var(--text-muted);font-size:12px">React SPA</text>
<text x="81" y="199" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">HTML · JS · CSS</text>
<line x1="149" y1="172" x2="203" y2="172" style="stroke:var(--text-muted);stroke-width:1.5" marker-start="url(#mono-flecha)" marker-end="url(#mono-flecha)"/>
<text x="176" y="163" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">HTTP</text>
<text x="176" y="189" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">JSON</text>
<rect x="206" y="16" width="318" height="328" rx="14" style="fill:rgba(var(--color-purple-rgb),.08);stroke:var(--color-purple);stroke-width:2"/>
<text x="365" y="42" text-anchor="middle" style="fill:var(--text-normal);font-size:15px;font-weight:700">mitienda-app</text>
<text x="365" y="60" text-anchor="middle" style="fill:var(--text-muted);font-size:11.5px">1 proceso · 1 artefacto · 1 despliegue</text>
<rect x="224" y="76" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="289" y="103" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Catálogo</text>
<rect x="378" y="76" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="443" y="103" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Carrito</text>
<rect x="224" y="132" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="289" y="159" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Pedidos</text>
<rect x="378" y="132" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="443" y="159" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Inventario</text>
<rect x="224" y="188" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="289" y="215" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Pagos</text>
<rect x="378" y="188" width="130" height="44" rx="8" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.6);stroke-width:1.2"/>
<text x="443" y="215" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">Notificaciones</text>
<rect x="224" y="246" width="284" height="30" rx="6" style="fill:rgba(var(--color-purple-rgb),.18)"/>
<text x="366" y="266" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px">⇄ llamadas a funciones en memoria (sin red)</text>
<rect x="224" y="284" width="284" height="44" rx="6" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="366" y="302" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Infraestructura compartida</text>
<text x="366" y="319" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">ORM · autenticación · logs · configuración</text>
<line x1="527" y1="172" x2="582" y2="172" style="stroke:var(--text-muted);stroke-width:1.5" marker-start="url(#mono-flecha)" marker-end="url(#mono-flecha)"/>
<text x="554" y="163" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">SQL</text>
<path d="M585 130 v80 a55 12 0 0 0 110 0 v-80" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<ellipse cx="640" cy="130" rx="55" ry="12" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="640" y="170" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">PostgreSQL</text>
<text x="640" y="187" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">una sola BD</text>
<text x="640" y="202" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">esquema compartido</text>
<line x1="524" y1="279" x2="569" y2="279" style="stroke:var(--text-muted);stroke-width:1.2;stroke-dasharray:4 3" marker-end="url(#mono-flecha)"/>
<rect x="572" y="262" width="136" height="34" rx="8" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.2"/>
<text x="640" y="283" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Pasarela de pago</text>
<line x1="524" y1="323" x2="569" y2="323" style="stroke:var(--text-muted);stroke-width:1.2;stroke-dasharray:4 3" marker-end="url(#mono-flecha)"/>
<rect x="572" y="306" width="136" height="34" rx="8" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.2"/>
<text x="640" y="327" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Servidor de correo</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. Anatomía de un monolito: todos los módulos viven en el mismo proceso y comparten la base de datos.</div>
</div>

El navegador habla con **un solo servidor**. Dentro de ese proceso, el módulo de Pedidos llama a Inventario o a Pagos como quien llama a una función: sin latencia de red, sin serializar JSON y sin fallos parciales. Todos escriben en **la misma base de datos**, así que un pedido completo puede guardarse en una sola transacción ACID.

### Tipos de monolito

| Tipo | Qué es | Veredicto |
|---|---|---|
| **Monolito clásico** | Un proceso, con el código organizado por capas técnicas o sin estructura clara | Válido para apps pequeñas |
| **Monolito modular** | Un despliegue, pero con módulos de fronteras explícitas: cada uno expone una API pública y no toca las tablas de los demás | La opción recomendada hoy para empezar |
| **Gran bola de lodo** (*big ball of mud*) | Todo depende de todo y nadie sabe qué rompe qué | Antipatrón: es falta de diseño, no culpa del monolito |
| **Monolito distribuido** | Varios servicios que deben desplegarse juntos porque están acoplados | Antipatrón: lo peor de ambos mundos (ver [[03 - Microservicios\|microservicios]]) |

> [!tip] El monolito modular, en tendencia
> Su y Li (2024) revisaron sistemáticamente la literatura gris (blogs, charlas y documentación de la industria) y concluyen que el monolito modular **combina ventajas del monolito y de los microservicios**. Es una alternativa a estos y también puede ser el **paso previo** a una migración. Encontraron tres frameworks y cuatro casos que lo construyen, entre ellos Service Weaver, de Google, que permite escribir la aplicación como monolito modular y desplegarla como microservicios.

### Problemas que señala la literatura

Dragoni et al. (2017) enumeran los problemas típicos de un monolito que crece:

1. **Complejidad.** Es difícil de mantener y evolucionar; rastrear un bug exige recorrer un código enorme.
2. **Infierno de dependencias** (*dependency hell*). Actualizar una librería para un módulo puede romper a otro.
3. **Reinicio total.** Cualquier cambio en un módulo obliga a reiniciar toda la aplicación.
4. **Despliegue subóptimo.** Módulos con necesidades distintas (CPU, memoria) comparten una configuración única.
5. **Escalabilidad limitada.** Se replica todo aunque solo un subconjunto de módulos esté saturado.
6. **Bloqueo tecnológico.** Todo el equipo queda atado al mismo lenguaje y framework.

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 232" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Escalar un monolito: un balanceador reparte tráfico entre tres copias completas que comparten la misma base de datos">
<defs><marker id="mono-flecha2" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="16" y="88" width="140" height="56" rx="10" style="fill:var(--background-primary);stroke:var(--text-muted);stroke-width:1.5"/>
<text x="86" y="112" text-anchor="middle" style="fill:var(--text-normal);font-size:14px;font-weight:600">Balanceador</text>
<text x="86" y="130" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">de carga</text>
<line x1="156" y1="108" x2="217" y2="44" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<line x1="156" y1="116" x2="217" y2="116" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<line x1="156" y1="124" x2="217" y2="188" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<rect x="220" y="12" width="262" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.08);stroke:var(--color-purple);stroke-width:1.5"/>
<rect x="232" y="24" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="273" y="24" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="314" y="24" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="355" y="24" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="396" y="24" width="34" height="34" rx="6" style="fill:rgba(var(--color-red-rgb),.3);stroke:var(--color-red)"/>
<rect x="437" y="24" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<text x="249" y="45" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Cat</text>
<text x="290" y="45" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Car</text>
<text x="331" y="45" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Ped</text>
<text x="372" y="45" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Inv</text>
<text x="413" y="45" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px;font-weight:700">Pag</text>
<text x="454" y="45" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Not</text>
<rect x="220" y="87" width="262" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.08);stroke:var(--color-purple);stroke-width:1.5"/>
<rect x="232" y="99" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="273" y="99" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="314" y="99" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="355" y="99" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="396" y="99" width="34" height="34" rx="6" style="fill:rgba(var(--color-red-rgb),.3);stroke:var(--color-red)"/>
<rect x="437" y="99" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<text x="249" y="120" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Cat</text>
<text x="290" y="120" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Car</text>
<text x="331" y="120" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Ped</text>
<text x="372" y="120" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Inv</text>
<text x="413" y="120" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px;font-weight:700">Pag</text>
<text x="454" y="120" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Not</text>
<rect x="220" y="162" width="262" height="58" rx="10" style="fill:rgba(var(--color-purple-rgb),.08);stroke:var(--color-purple);stroke-width:1.5"/>
<rect x="232" y="174" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="273" y="174" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="314" y="174" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="355" y="174" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<rect x="396" y="174" width="34" height="34" rx="6" style="fill:rgba(var(--color-red-rgb),.3);stroke:var(--color-red)"/>
<rect x="437" y="174" width="34" height="34" rx="6" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<text x="249" y="195" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Cat</text>
<text x="290" y="195" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Car</text>
<text x="331" y="195" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Ped</text>
<text x="372" y="195" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Inv</text>
<text x="413" y="195" text-anchor="middle" style="fill:var(--text-normal);font-size:10.5px;font-weight:700">Pag</text>
<text x="454" y="195" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">Not</text>
<line x1="482" y1="41" x2="567" y2="96" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<line x1="482" y1="116" x2="567" y2="116" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<line x1="482" y1="191" x2="567" y2="138" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mono-flecha2)"/>
<path d="M570 92 v52 a60 12 0 0 0 120 0 v-52" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<ellipse cx="630" cy="92" rx="60" ry="12" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="630" y="126" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">PostgreSQL</text>
<text x="630" y="142" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">compartida</text>
<rect x="566" y="178" width="10" height="10" rx="2" style="fill:rgba(var(--color-red-rgb),.3);stroke:var(--color-red)"/>
<text x="582" y="187" style="fill:var(--text-muted);font-size:10.5px">saturado: Pagos</text>
<rect x="566" y="196" width="10" height="10" rx="2" style="fill:var(--background-primary);stroke:rgba(var(--color-purple-rgb),.5)"/>
<text x="582" y="205" style="fill:var(--text-muted);font-size:10.5px">clonados sin necesidad</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 2. Escalar un monolito es clonarlo entero: aunque solo Pagos esté saturado, cada réplica carga los seis módulos y todas comparten la misma BD.</div>
</div>

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** un cliente confirma su carrito. Hay que verificar el stock, cobrar, registrar el pedido, descontar inventario y enviar un correo.

**Stack:** React (Vite) + Node.js/Express + PostgreSQL, todo en **un repositorio y un despliegue**. El build de React se sirve desde el mismo servidor Express, así que no hay CORS: frontend y API comparten dominio.

### Estructura del proyecto (monolito modular)

```text
mitienda/
├── frontend/                  React: páginas, componentes, llamadas a /api
├── src/
│   ├── modules/
│   │   ├── catalogo/
│   │   ├── carrito/
│   │   ├── pedidos/
│   │   │   ├── pedidos.routes.ts
│   │   │   ├── pedidos.service.ts
│   │   │   └── index.ts       API pública del módulo
│   │   ├── inventario/
│   │   ├── pagos/
│   │   └── notificaciones/
│   ├── shared/db.ts           una sola conexión a PostgreSQL
│   └── server.ts              un solo proceso
└── package.json               un build, un despliegue
```

### Flujo del checkout

```mermaid
sequenceDiagram
    autonumber
    actor U as Cliente
    participant FE as React (navegador)
    participant APP as Monolito MiTienda
    participant PSP as Pasarela de pago
    participant DB as PostgreSQL
    U->>FE: Clic en "Pagar"
    FE->>APP: POST /api/pedidos
    Note over APP: Pedidos llama a Inventario y Pagos<br/>como funciones en memoria
    APP->>DB: Verifica stock y precios
    APP->>PSP: Cobra el total
    PSP-->>APP: Pago aprobado
    APP->>DB: BEGIN, descuenta stock, INSERT pedido, COMMIT
    APP-->>FE: 201 Created
    FE-->>U: Pedido confirmado
```

### Código clave

Backend, `src/modules/pedidos/pedidos.service.ts`:

```ts
import { db } from '../../shared/db';
import { catalogo } from '../catalogo';
import { inventario } from '../inventario';
import { pagos } from '../pagos';
import { notificaciones } from '../notificaciones';

export async function confirmarPedido(usuarioId: string, items: ItemCarrito[]) {
  await inventario.verificarDisponibilidad(items);
  const total = await catalogo.calcularTotal(items);
  const cobro = await pagos.cobrar(usuarioId, total);

  const pedido = await db
    .transaction(async (tx) => {
      await inventario.descontar(tx, items);
      return tx.pedidos.insertar({ usuarioId, items, total, cobroId: cobro.id });
    })
    .catch(async (error) => {
      await pagos.reembolsar(cobro.id);
      throw error;
    });

  await notificaciones.enviarConfirmacion(pedido);
  return pedido;
}
```

Frontend, `frontend/src/features/checkout/checkout.api.ts`. Como la API vive en el mismo servidor, basta una ruta relativa:

```ts
const ENDPOINT_PEDIDOS = '/api/pedidos';

export async function enviarPedido(items: ItemCarrito[]) {
  const respuesta = await fetch(ENDPOINT_PEDIDOS, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ items }),
  });
  if (!respuesta.ok) throw new Error(`Error ${respuesta.status} al confirmar el pedido`);
  return respuesta.json();
}
```

Base de datos: un solo esquema, con integridad referencial real entre módulos.

```sql
CREATE TABLE productos (
  id      serial PRIMARY KEY,
  nombre  text NOT NULL,
  precio  numeric(10,2) NOT NULL,
  stock   int NOT NULL CHECK (stock >= 0)
);

CREATE TABLE pedidos (
  id          serial PRIMARY KEY,
  usuario_id  int NOT NULL REFERENCES usuarios(id),
  total       numeric(10,2) NOT NULL,
  creado_en   timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE pedido_items (
  pedido_id    int REFERENCES pedidos(id),
  producto_id  int REFERENCES productos(id),
  cantidad     int NOT NULL,
  PRIMARY KEY (pedido_id, producto_id)
);
```

> [!tip] Lo que el monolito te regala
> - **Una transacción para todo.** Si falla el `INSERT`, el stock no se descuenta. En [[03 - Microservicios|microservicios]] esto mismo exige sagas.
> - **Integridad referencial.** `pedido_items.producto_id` es una *foreign key* real hacia `productos`, y el `CHECK (stock >= 0)` hace que la base de datos rechace vender lo que no hay.
> - **Refactorizar es barato.** Renombrar una función entre módulos es un clic en el IDE, no un cambio de contrato entre equipos.

> [!warning] No llames a servicios externos dentro de la transacción
> El cobro va **antes** del `BEGIN`. Si llamas a la pasarela con la transacción abierta, mantienes filas bloqueadas mientras esperas a la red. Si el `COMMIT` falla después de cobrar (por ejemplo, otro cliente se llevó la última unidad y saltó el `CHECK`), se reembolsa: eso hace el `catch`.

## Ventajas vs. Desventajas

| ✅ Ventajas                                                   | ⚠️ Desventajas                                                       |
| ------------------------------------------------------------ | -------------------------------------------------------------------- |
| Simple de desarrollar, depurar y desplegar: un artefacto     | La complejidad crece con el código y cuesta mantenerlo               |
| Llamadas en memoria: sin latencia de red ni fallos parciales | Cualquier cambio obliga a redesplegar y reiniciar todo               |
| Transacciones ACID locales y consistencia fuerte             | Escala clonando todo, aunque el cuello de botella sea un módulo      |
| Pruebas end-to-end sencillas en un solo repositorio          | Bloqueo tecnológico: un lenguaje y un framework para todo            |
| Bajo costo operativo: un servidor y un pipeline              | Un fallo grave, como una fuga de memoria, tumba la aplicación entera |
| Refactorizar entre módulos es trivial                        | Muchos equipos en el mismo código se estorban al desplegar           |

## Cuándo usarla

**Escenario ideal:** un MVP o un producto cuyo dominio aún estás descubriendo, construido por **uno o pocos equipos**, con carga moderada y necesidad de consistencia fuerte (inventario, pagos, reservas).

- Startups y proyectos nuevos: Fowler (2015) recomienda empezar con un monolito y extraer servicios cuando las fronteras del dominio estén claras.
- Equipos pequeños sin una plataforma DevOps madura.
- Aplicaciones internas, back-offices y la mayoría de los proyectos académicos.

> [!quote] Martin Fowler, *Monolith First* (2015)
> "you shouldn't start a new project with microservices"
>
> *No deberías empezar un proyecto nuevo con microservicios.* Fowler observa que casi todas las historias exitosas de microservicios empezaron con un monolito que creció demasiado, y que los sistemas diseñados como microservicios desde cero suelen terminar en problemas serios.

**Señales de que el monolito se te quedó chico:**

- Desplegar exige coordinar a varios equipos y tarda horas.
- Un módulo necesita escalar mucho más que el resto, como el catálogo en Black Friday.
- Un fallo en un módulo secundario (reportes) tumba el checkout.
- El tiempo de compilación o de arranque frena al equipo.
- Una parte necesita otra tecnología, por ejemplo Python para recomendaciones con machine learning.

> [!tip] Cómo migrar sin reescribir todo
> Usa el patrón **Strangler Fig** (higuera estranguladora): pon un proxy delante del monolito y extrae módulos uno a uno hacia servicios nuevos, empezando por el que más se beneficia (el que más escala o más cambia). Si el monolito ya es modular, cada módulo es un candidato natural a [[03 - Microservicios|microservicio]].

## ¿Qué dice la evidencia?

- **Villamizar et al. (2015)** implementaron la misma aplicación empresarial como monolito y como microservicios (con el framework Play), la desplegaron en la nube y compararon ambas con pruebas de desempeño. Además, documentan los beneficios y los retos que enfrentan las empresas al adoptar microservicios: la decisión no es gratis.
- **Dragoni et al. (2017)** usan los problemas del monolito como motivación histórica de los microservicios, pero dedican una sección a los problemas abiertos que estos traen.
- **Su y Li (2024)** muestran que la industria está revalorizando el monolito, en su versión modular, como punto de equilibrio.

## Errores comunes

> [!warning] Confundir «monolito» con «código espagueti»
> El monolito es una decisión de **despliegue**; la bola de lodo es falta de **diseño**. Un monolito puede estar impecablemente modularizado.

> [!warning] Módulos que leen las tablas de otros
> Si `pedidos` hace `SELECT` directo sobre las tablas de `inventario`, ya no podrás separarlos. Accede siempre a través de la API pública del módulo (`inventario.descontar()`) y verifica las fronteras con herramientas como *dependency-cruiser* o *eslint-plugin-boundaries* en TypeScript, o *ArchUnit* en Java.

> [!danger] Migrar a microservicios por moda
> Partir un monolito sin fronteras claras produce un **monolito distribuido**: la misma complejidad, más latencia de red y despliegues que siguen acoplados.

## Relación con otras arquitecturas

- Por dentro, un monolito suele organizarse en [[02 - En Capas (N-Tier)|capas]] o con [[05 - Hexagonal (Puertos y Adaptadores)|arquitectura hexagonal]]; ambas son compatibles con desplegar una sola unidad.
- [[03 - Microservicios|Microservicios]] es su alternativa distribuida, y el monolito modular es el puente entre ambos.
- Un monolito puede publicar **eventos internos** (un bus en memoria) como preparación para [[04 - Orientada a Eventos (EDA)|EDA]].
- [[06 - Serverless|Serverless]] es el extremo opuesto en tamaño de la unidad de despliegue: una función en lugar de la aplicación completa.

## Preguntas de repaso

> [!question]- ¿Qué define a un monolito según Dragoni et al. (2017)?
> Que sus **módulos no pueden ejecutarse de forma independiente**: dependen de recursos compartidos de la misma máquina (memoria, base de datos, archivos).

> [!question]- ¿Por qué escalar un monolito puede desperdiciar recursos?
> Porque se replica la aplicación **completa** aunque solo un módulo esté saturado. Cada réplica carga también los módulos ociosos.

> [!question]- ¿Qué diferencia a un monolito modular de una gran bola de lodo?
> El modular tiene **fronteras explícitas**: cada módulo expone una API pública y no accede a los datos internos de otros. En la bola de lodo todo depende de todo. Ambos se despliegan como una unidad.

> [!question]- ¿Qué recomienda Fowler con *Monolith First*?
> Empezar con un monolito y extraer servicios **cuando las fronteras del dominio estén claras**, porque equivocarse en las fronteras con microservicios es muy caro.

> [!question]- ¿Por qué el cobro se hace fuera de la transacción de base de datos?
> Para no mantener filas bloqueadas mientras se espera una respuesta de red lenta o incierta. Si el `COMMIT` falla después del cobro, se compensa con un reembolso.

> [!question]- Nombra tres señales de que un monolito debe evolucionar.
> Despliegues lentos que requieren coordinar equipos, módulos con necesidades de escalado muy distintas y fallos en partes secundarias que tumban funciones críticas.

## Referencias bibliográficas

- Dragoni, N., Giallorenzo, S., Lluch Lafuente, A., Mazzara, M., Montesi, F., Mustafin, R., y Safina, L. (2017). Microservices: Yesterday, today, and tomorrow. En M. Mazzara y B. Meyer (Eds.), *Present and ulterior software engineering* (pp. 195–216). Springer. https://doi.org/10.1007/978-3-319-67425-4_12
- Fowler, M. (2015, 3 de junio). *Monolith first*. martinfowler.com. https://martinfowler.com/bliki/MonolithFirst.html
- Su, R., y Li, X. (2024). Modular monolith: Is this the trend in software architecture? En *Proceedings of the 1st International Workshop on New Trends in Software Architecture* (pp. 10–13). Association for Computing Machinery. https://doi.org/10.1145/3643657.3643911
- Villamizar, M., Garcés, O., Castro, H., Verano, M., Salamanca, L., Casallas, R., y Gil, S. (2015). Evaluating the monolithic and the microservice architecture pattern to deploy web applications in the cloud. En *2015 10th Computing Colombian Conference (10CCC)* (pp. 583–590). IEEE. https://doi.org/10.1109/ColumbianCC.2015.7333476

> [!info] Verificación
> Metadatos y DOI comprobados en Crossref y arXiv el 1 de diciembre de 2026. Su y Li (2024) es un artículo de workshop revisado por pares (SATrends 2024); su preprint está en arXiv:2401.11867.
