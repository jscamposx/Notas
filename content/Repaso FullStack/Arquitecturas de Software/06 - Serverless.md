---
tags: [fullstack, arquitectura, repaso, academico]
fecha: 2026-12-02
estado: pendiente
aliases: [Serverless, Arquitectura serverless, Sin servidor, FaaS, Funciones como servicio]
---

# Arquitectura serverless

> [!abstract] En una frase
> Escribes **funciones** que se ejecutan cuando ocurre un evento, y el proveedor de nube se encarga de servidores, escalado y disponibilidad. **Pagas solo por lo que se ejecuta**, y si nadie usa la aplicación, el costo de cómputo es cero. Los servidores existen; simplemente ya no son tu problema.

**Serie:** [[00 - Mapa de Arquitecturas|Mapa de arquitecturas]] · **Anterior:** [[05 - Hexagonal (Puertos y Adaptadores)|Hexagonal]]

## Concepto clave

Modelo de nube en el que la aplicación se compone de **funciones disparadas por eventos (FaaS)** y **servicios gestionados (BaaS)**: serverless = FaaS + BaaS. Para que algo cuente como serverless debe **escalar automáticamente sin aprovisionamiento explícito** y **cobrarse según el uso** (Jonas et al., 2019).

## Analogía del mundo real

Moverte en **Uber** en lugar de tener coche. No compras el auto, no pagas seguro, ni estacionamiento, ni mantenimiento: pides un viaje cuando lo necesitas y pagas solo ese trayecto. Si mañana viajan diez amigos, pides diez autos al mismo tiempo; nadie tuvo que comprarlos por adelantado.

Las desventajas también se parecen. Si pides a las 3 a. m., el auto tarda más en llegar (**arranque en frío**). No puedes dejar tus cosas en el asiento para el próximo viaje, porque será otro auto (**funciones sin estado**). Si haces el mismo trayecto largo todos los días, tener coche propio sale más barato (**carga constante**). Y quedas atado a las reglas de la plataforma (**dependencia del proveedor**).

| En Uber | En serverless |
|---|---|
| Pedir un viaje | Invocar una función con un evento |
| Pagar por trayecto | Pagar por invocación y por tiempo de ejecución |
| Diez autos a la vez sin planearlo | Escalado automático, incluso hasta cero |
| El auto tarda si no hay ninguno cerca | Arranque en frío (*cold start*) |
| No dejas cosas en el asiento | Funciones sin estado: el estado vive en servicios externos |
| Trayecto diario largo: mejor coche propio | Tráfico alto y constante: mejor servidores o contenedores |

## Cómo funciona por dentro

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 470" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="MiTienda serverless: CDN, navegador, autenticación gestionada, API Gateway, funciones, DynamoDB y un bus de eventos con funciones asíncronas">
<defs><marker id="sl-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="12" y="24" width="150" height="52" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="87" y="46" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">CDN + S3</text>
<text x="87" y="63" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">archivos estáticos de React</text>
<line x1="87" y1="76" x2="87" y2="147" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#sl-flecha)"/>
<text x="95" y="116" style="fill:var(--text-muted);font-size:10px">HTML / JS</text>
<rect x="12" y="150" width="150" height="60" rx="10" style="fill:rgba(var(--color-blue-rgb),.12);stroke:var(--color-blue);stroke-width:1.5"/>
<text x="87" y="175" text-anchor="middle" style="fill:var(--text-normal);font-size:13.5px;font-weight:600">Navegador</text>
<text x="87" y="193" text-anchor="middle" style="fill:var(--text-muted);font-size:11px">React SPA</text>
<line x1="87" y1="213" x2="87" y2="259" style="stroke:var(--text-muted);stroke-width:1.5" marker-start="url(#sl-flecha)" marker-end="url(#sl-flecha)"/>
<text x="95" y="240" style="fill:var(--text-muted);font-size:10px">login / JWT</text>
<rect x="12" y="262" width="150" height="52" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5;stroke-dasharray:5 3"/>
<text x="87" y="284" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Auth (Cognito)</text>
<text x="87" y="301" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">BaaS · emite el JWT</text>
<line x1="163" y1="180" x2="197" y2="180" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#sl-flecha)"/>
<text x="180" y="171" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">HTTPS</text>
<rect x="200" y="150" width="130" height="60" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="265" y="175" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">API Gateway</text>
<text x="265" y="193" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">valida JWT · rutas</text>
<line x1="300" y1="150" x2="369" y2="100" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#sl-flecha)"/>
<line x1="330" y1="180" x2="369" y2="180" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#sl-flecha)"/>
<text x="350" y="172" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">invoca</text>
<rect x="372" y="70" width="140" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="442" y="90" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">λ listarProductos</text>
<text x="442" y="106" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">GET /productos</text>
<rect x="372" y="150" width="140" height="60" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="442" y="175" text-anchor="middle" style="fill:var(--text-normal);font-size:13px;font-weight:600">λ crearPedido</text>
<text x="442" y="193" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">POST /pedidos</text>
<line x1="512" y1="96" x2="584" y2="141" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#sl-flecha)"/>
<line x1="512" y1="180" x2="569" y2="180" style="stroke:var(--text-muted);stroke-width:1.5" marker-end="url(#sl-flecha)"/>
<text x="541" y="172" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">PutItem</text>
<path d="M572 150 v52 a60 11 0 0 0 120 0 v-52" style="fill:rgba(var(--color-orange-rgb),.12);stroke:var(--color-orange);stroke-width:1.5"/>
<ellipse cx="632" cy="150" rx="60" ry="11" style="fill:rgba(var(--color-orange-rgb),.22);stroke:var(--color-orange);stroke-width:1.5"/>
<text x="632" y="182" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">DynamoDB</text>
<text x="632" y="198" text-anchor="middle" style="fill:var(--text-muted);font-size:9.5px">BaaS · pago por uso</text>
<line x1="442" y1="210" x2="442" y2="259" style="stroke:var(--color-pink);stroke-width:1.4;stroke-dasharray:5 3" marker-end="url(#sl-flecha)"/>
<text x="450" y="240" style="fill:var(--text-muted);font-size:10px">PedidoCreado</text>
<rect x="372" y="262" width="140" height="48" rx="10" style="fill:rgba(var(--color-pink-rgb),.12);stroke:var(--color-pink);stroke-width:1.5"/>
<text x="442" y="282" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">EventBridge</text>
<text x="442" y="299" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">bus de eventos</text>
<line x1="512" y1="278" x2="553" y2="268" style="stroke:var(--color-pink);stroke-width:1.4;stroke-dasharray:5 3" marker-end="url(#sl-flecha)"/>
<line x1="512" y1="294" x2="553" y2="319" style="stroke:var(--color-pink);stroke-width:1.4;stroke-dasharray:5 3" marker-end="url(#sl-flecha)"/>
<rect x="556" y="246" width="152" height="42" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="632" y="264" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">λ procesarPago</text>
<text x="632" y="279" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">→ Stripe</text>
<rect x="556" y="300" width="152" height="42" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="632" y="318" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">λ enviarCorreo</text>
<text x="632" y="333" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">→ SES (correo)</text>
<text x="12" y="362" style="fill:var(--text-muted);font-size:10.5px;font-weight:700">OTROS DISPARADORES</text>
<rect x="12" y="372" width="150" height="40" rx="10" style="fill:var(--background-primary);stroke:var(--text-muted);stroke-width:1.2"/>
<text x="87" y="397" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">Cron diario 02:00</text>
<line x1="162" y1="392" x2="197" y2="392" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#sl-flecha)"/>
<rect x="200" y="372" width="150" height="40" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="275" y="397" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">λ reporteVentas</text>
<rect x="372" y="372" width="140" height="40" rx="10" style="fill:rgba(var(--color-orange-rgb),.10);stroke:var(--color-orange);stroke-width:1.2"/>
<text x="442" y="397" text-anchor="middle" style="fill:var(--text-normal);font-size:12px">S3: foto subida</text>
<line x1="512" y1="392" x2="553" y2="392" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#sl-flecha)"/>
<rect x="556" y="372" width="152" height="40" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="632" y="397" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">λ generarMiniatura</text>
<text x="360" y="448" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">λ = función (FaaS) · línea punteada = BaaS o evento asíncrono · escala a cero · pagas por invocación y por GB-s</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. MiTienda serverless: el frontend se sirve desde un CDN, cada ruta dispara una función y el estado vive en servicios gestionados (FaaS + BaaS). Los pasos lentos viajan por un bus de eventos.</div>
</div>

### Las tres diferencias con el modelo «con servidor»

Jonas et al. (2019) resumen lo que cambia respecto a rentar máquinas virtuales:

1. **Cómputo y almacenamiento desacoplados.** Escalan y se cobran por separado; el cómputo no guarda estado y el almacenamiento lo provee otro servicio.
2. **Ejecutar código sin gestionar recursos.** No pides «dos servidores con 4 GB»: entregas código y la nube aprovisiona lo necesario para ejecutarlo.
3. **Pagar por lo usado, no por lo reservado.** Una máquina virtual cuesta lo mismo esté ocupada o no; una función cuesta según sus invocaciones y su duración.

Los autores comparan este salto con el paso del lenguaje ensamblador a los lenguajes de alto nivel: así como el programador dejó de administrar registros, el desarrollador deja de administrar servidores.

### FaaS y BaaS

| | FaaS (funciones como servicio) | BaaS (backend como servicio) |
|---|---|---|
| Qué es | Tu código, en funciones pequeñas que se disparan por eventos | Servicios gestionados que usas sin administrar |
| Ejemplos | AWS Lambda, Azure Functions, Google Cloud Run functions, Cloudflare Workers, Vercel Functions | Autenticación (Cognito, Auth0, Firebase Auth), bases de datos (DynamoDB, Firestore), almacenamiento (S3), colas (SQS), correo (SES) |
| Tú escribes | La lógica del *handler* | Configuración y llamadas a su API |
| Estado | Ninguno entre invocaciones | Es donde vive el estado |

**Disparadores típicos de una función:** una petición HTTP (API Gateway), un mensaje en una cola, un archivo subido a un bucket, un cambio en una tabla, un evento en un bus o una programación tipo cron.

### Arranque en frío y en caliente

Cuando llega una invocación y no hay ninguna instancia lista, la plataforma debe crear el entorno antes de ejecutar tu código: es el **arranque en frío**. Jonas et al. (2019) lo descomponen en tres factores: el tiempo de arrancar la función, el de inicializar el entorno de software (por ejemplo, cargar librerías de Python) y la inicialización específica de tu código. Los dos últimos pueden pesar más que el primero.

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px;margin:14px 0;background:var(--background-secondary)">
<div style="display:flex;align-items:center;gap:10px;margin:4px 0 10px">
<div style="width:96px;flex-shrink:0;font-size:12.5px;font-weight:600">En frío</div>
<div style="display:flex;flex:1;height:34px;border-radius:6px;overflow:hidden;font-size:11px;line-height:1.15;text-align:center">
<div style="flex:2;display:flex;align-items:center;justify-content:center;padding:0 4px;background:rgba(var(--color-red-rgb),.25)">Crear el entorno</div>
<div style="flex:2.4;display:flex;align-items:center;justify-content:center;padding:0 4px;background:rgba(var(--color-orange-rgb),.25)">Cargar runtime y librerías</div>
<div style="flex:1.8;display:flex;align-items:center;justify-content:center;padding:0 4px;background:rgba(var(--color-yellow-rgb),.3)">Tu init: SDK, conexiones</div>
<div style="flex:1;display:flex;align-items:center;justify-content:center;padding:0 4px;background:rgba(var(--color-green-rgb),.3)">Handler</div>
</div>
</div>
<div style="display:flex;align-items:center;gap:10px;margin:4px 0">
<div style="width:96px;flex-shrink:0;font-size:12.5px;font-weight:600">En caliente</div>
<div style="display:flex;flex:1;height:34px;border-radius:6px;overflow:hidden;font-size:11px;text-align:center">
<div style="flex:1;display:flex;align-items:center;justify-content:center;background:rgba(var(--color-green-rgb),.3)">Handler</div>
<div style="flex:6.2"></div>
</div>
</div>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:10px">Figura 2. Ilustrativo, no a escala. En caliente, la instancia ya existe y solo se ejecuta el handler; por eso conviene inicializar clientes y conexiones fuera de él.</div>
</div>

¿Qué tan frecuente es? Shahrad et al. (2020) caracterizaron toda la carga de Azure Functions en producción: **la mayoría de las funciones se invocan muy rara vez**, mientras que las frecuencias de invocación abarcan unos **ocho órdenes de magnitud**. Con esa información propusieron una política de gestión de recursos que reduce significativamente los arranques en frío y además gasta menos recursos que las políticas habituales.

### ¿Para qué se usa en la práctica?

Eismann et al. (2021) analizaron 89 aplicaciones serverless (proyectos de código abierto, fuentes industriales, literatura académica y cómputo científico). Algunos hallazgos:

| Pregunta | Hallazgo |
|---|---|
| ¿Por qué se adopta? | Ahorrar costos (47 %), escalabilidad incluida (34 %) y no tener que operar servidores (34 %) |
| ¿Qué tareas? | Sobre todo tareas cortas, con poco volumen de datos y carga en ráfagas: el 75 % dura segundos y el 69 % maneja menos de 10 MB |
| ¿Solo para cosas no críticas? | No: el 32 % tiene requisitos de latencia en toda su funcionalidad, y se usa también para funcionalidad central de alto volumen |
| ¿Cómo se implementa? | 80 % en AWS; JavaScript y Python (42 % cada uno); suelen combinar almacenamiento (61 %), base de datos (48 %) y mensajería (38 %) gestionados |

## Ejemplo práctico FullStack: «MiTienda»

**Caso de uso:** confirmar un pedido. La función responde de inmediato con `202 Accepted`; el cobro y el correo ocurren después, en otras funciones disparadas por eventos.

**Stack:** React compilado y servido desde S3 + CloudFront; Cognito para autenticación; API Gateway (HTTP API); funciones Lambda en Node.js; DynamoDB; EventBridge; infraestructura como código con AWS SAM.

### Flujo del checkout

```mermaid
sequenceDiagram
    autonumber
    participant FE as React (CDN)
    participant API as API Gateway
    participant FN as λ crearPedido
    participant DB as DynamoDB
    participant BUS as EventBridge
    participant PAY as λ procesarPago
    participant MAIL as λ enviarCorreo
    FE->>API: POST /pedidos con el JWT de Cognito
    API->>API: Valida el JWT
    API->>FN: Invoca con el evento HTTP
    Note over FN: Si no hay instancia caliente,<br/>arranque en frío
    FN->>DB: PutItem pedido PENDIENTE
    FN->>BUS: PedidoCreado
    FN-->>API: 202 Accepted
    API-->>FE: 202 con pedidoId
    BUS->>PAY: PedidoCreado
    PAY->>PAY: Cobra con Stripe
    PAY->>DB: UpdateItem PAGADO
    PAY->>BUS: PagoAprobado
    BUS->>MAIL: PagoAprobado
    MAIL->>MAIL: Envía el correo con SES
```

### La función

`functions/crear-pedido.ts`. Los clientes de AWS se crean **fuera** del handler para reutilizarlos en las invocaciones en caliente:

```ts
import { randomUUID } from 'node:crypto';
import { DynamoDBClient } from '@aws-sdk/client-dynamodb';
import { DynamoDBDocumentClient, PutCommand } from '@aws-sdk/lib-dynamodb';
import { EventBridgeClient, PutEventsCommand } from '@aws-sdk/client-eventbridge';
import type { APIGatewayProxyHandlerV2WithJWTAuthorizer } from 'aws-lambda';

const dynamo = DynamoDBDocumentClient.from(new DynamoDBClient({}));
const eventBridge = new EventBridgeClient({});

export const handler: APIGatewayProxyHandlerV2WithJWTAuthorizer = async (event) => {
  const usuarioId = event.requestContext.authorizer.jwt.claims.sub;
  const { items } = JSON.parse(event.body ?? '{}');
  const pedido = { id: randomUUID(), usuarioId, items, estado: 'PENDIENTE', creadoEn: new Date().toISOString() };

  await dynamo.send(new PutCommand({ TableName: process.env.TABLA_PEDIDOS, Item: pedido }));
  await eventBridge.send(
    new PutEventsCommand({
      Entries: [
        {
          EventBusName: process.env.BUS_PEDIDOS,
          Source: 'mitienda.pedidos',
          DetailType: 'PedidoCreado',
          Detail: JSON.stringify(pedido),
        },
      ],
    }),
  );

  return { statusCode: 202, body: JSON.stringify({ pedidoId: pedido.id }) };
};
```

### La infraestructura como código

`template.yaml` (AWS SAM). La función, su ruta HTTP, sus permisos mínimos y la tabla:

```yaml
Transform: AWS::Serverless-2016-10-31
Resources:
  CrearPedidoFn:
    Type: AWS::Serverless::Function
    Properties:
      Handler: crear-pedido.handler
      Runtime: nodejs22.x
      MemorySize: 512
      Timeout: 10
      Environment:
        Variables:
          TABLA_PEDIDOS: !Ref TablaPedidos
          BUS_PEDIDOS: !Ref BusPedidos
      Policies:
        - DynamoDBCrudPolicy:
            TableName: !Ref TablaPedidos
        - EventBridgePutEventsPolicy:
            EventBusName: !Ref BusPedidos
      Events:
        Api:
          Type: HttpApi
          Properties:
            Path: /pedidos
            Method: post
  TablaPedidos:
    Type: AWS::Serverless::SimpleTable
  BusPedidos:
    Type: AWS::Events::EventBus
    Properties:
      Name: mitienda-pedidos
```

### Si usas Next.js

En Vercel, cada *Route Handler* se despliega como una función serverless sin configuración extra. Es serverless aunque nunca escribas la palabra «Lambda»:

```ts
export async function POST(request: Request) {
  const { items } = await request.json();
  const pedido = await crearPedido(items);
  return Response.json({ pedidoId: pedido.id }, { status: 202 });
}
```

> [!tip] Evita la doble escritura también aquí
> Escribir en DynamoDB y después publicar en EventBridge son dos operaciones separadas: si la función falla entre ambas, el pedido queda sin evento. En producción es más robusto activar **DynamoDB Streams** y conectarlo al bus con **EventBridge Pipes**, de modo que el evento salga del propio cambio en la tabla. Es la misma idea que el patrón outbox de [[04 - Orientada a Eventos (EDA)|EDA]].

### Cómo se cobra

No hay precios aquí porque cambian, pero el modelo es estable:

> **costo ≈ número de invocaciones × precio por invocación + Σ (duración × memoria asignada) × precio por GB-segundo**

Con tráfico cero, el cómputo cuesta cero. Con tráfico alto y **constante** las 24 horas, la suma puede superar lo que costaría un contenedor o una máquina virtual encendida todo el tiempo. Haz la cuenta con tu carga real antes de decidir.

> [!quote] Dos lecturas del mismo fenómeno (paráfrasis)
> **Jonas et al. (2019)**, el informe de Berkeley, predicen que los obstáculos actuales tienen solución y que serverless **crecerá hasta dominar el futuro de la computación en la nube**.
>
> **Hellerstein et al. (2019)** responden con el título «un paso adelante, dos pasos atrás»: la primera generación de FaaS es un **sistema que lleva los datos al código** (*data-shipping*), con vida limitada por invocación (15 minutos en AWS Lambda en 2018), cuellos de botella de entrada/salida, comunicación entre funciones solo a través de almacenamiento lento y sin acceso a hardware especializado.

## Ventajas vs. Desventajas

| ✅ Ventajas | ⚠️ Desventajas |
|---|---|
| Sin gestión de servidores: sistema operativo, parches y capacidad son del proveedor | Arranques en frío: latencia extra en la primera invocación |
| Escalado automático, incluso hasta cero | Límites de duración, memoria y tamaño de petición: malo para procesos largos |
| Pago por uso: ideal para cargas intermitentes o en ráfagas | Costo difícil de prever, y mayor con tráfico alto y constante |
| Salida rápida a producción: te concentras en la lógica | Dependencia del proveedor: disparadores, permisos (IAM) y servicios propietarios |
| Alta disponibilidad incluida | Sin estado: todo pasa por servicios externos, con más latencia de E/S |
| Encaja de forma natural con eventos | Depuración, pruebas locales y observabilidad más difíciles |

## Cuándo usarla

**Escenario ideal:** tráfico **impredecible, intermitente o en ráfagas**, tareas cortas disparadas por eventos y un equipo que prefiere no operar infraestructura.

- Procesar archivos subidos: miniaturas, OCR, conversión de formatos.
- *Webhooks* (Stripe, GitHub), tareas programadas, ETL ligeros, chatbots.
- Backends de SPA y apps móviles apoyados en BaaS: autenticación, almacenamiento, notificaciones.
- MVP y herramientas internas con poco uso, donde el costo cero en reposo es decisivo.
- APIs con requisitos de latencia también, siempre que el arranque en frío esté controlado (concurrencia aprovisionada, runtimes ligeros, funciones pequeñas).

**Cuándo no:** procesos largos o con mucho estado (codificación de video larga, entrenamiento de modelos), tráfico alto y estable 24/7, latencias ultrabajas garantizadas o necesidad de hardware especial. Revisa siempre los límites actuales de tu proveedor: cambian con frecuencia.

## Errores comunes

> [!warning] *Lambda pinball*
> Funciones que se llaman entre sí de forma síncrona en cadena: pagas la espera de cada una, sumas arranques en frío y multiplicas los puntos de fallo. Coordina con eventos o con un orquestador (Step Functions).

> [!warning] Agotar las conexiones de la base de datos
> Cada instancia concurrente abre su propia conexión. Con cientos de instancias, una base de datos relacional se queda sin conexiones. Usa un proxy de conexiones (como RDS Proxy), un *pooler* o bases de datos con API HTTP.

> [!warning] Inicializar dentro del handler
> Crear el cliente de la base de datos o del SDK en cada invocación desperdicia la reutilización en caliente. Créalo fuera del handler, como en el ejemplo.

> [!danger] Bucles recursivos
> Una función que escribe en el mismo bucket que la dispara se invoca a sí misma sin fin, y la factura crece igual de rápido. Separa buckets o prefijos de entrada y salida, y configura alertas de presupuesto.

> [!warning] Invocaciones asíncronas sin reintentos ni cola de fallidos
> Si una función disparada por un evento falla y no hay destino para los fallos, el evento se pierde en silencio. Configura reintentos, una cola de mensajes fallidos e idempotencia.

## Relación con otras arquitecturas

- Lleva al extremo la granularidad de los [[03 - Microservicios|microservicios]]: la unidad de despliegue pasa del servicio a la función.
- Es casi siempre **[[04 - Orientada a Eventos (EDA)|orientada a eventos]]**: cada función se dispara por un evento y publica otros.
- Mantener el núcleo en estilo [[05 - Hexagonal (Puertos y Adaptadores)|hexagonal]] y tratar el *handler* como un adaptador de entrada reduce la dependencia del proveedor y permite probar sin la nube.
- Es la antítesis operativa del [[01 - Monolitica|monolito]]: nada que administrar y todo distribuido. Una función no necesita [[02 - En Capas (N-Tier)|capas]] internas, pero la lógica compartida se extrae a librerías.

## Preguntas de repaso

> [!question]- Según Jonas et al. (2019), ¿qué condiciones debe cumplir un servicio para considerarse serverless?
> Escalar automáticamente sin aprovisionamiento explícito y cobrarse según el uso. En su definición, serverless = FaaS + BaaS.

> [!question]- ¿Qué es un arranque en frío y cuáles son sus tres componentes?
> La latencia extra cuando no hay una instancia lista. Incluye arrancar la función, inicializar el entorno de software (runtime y librerías) e inicializar el código de la aplicación.

> [!question]- ¿Qué descubrieron Shahrad et al. (2020) sobre la carga real de Azure Functions?
> Que la mayoría de las funciones se invoca muy rara vez y que las frecuencias abarcan unos ocho órdenes de magnitud. Con ello diseñaron una política que reduce los arranques en frío usando menos recursos.

> [!question]- ¿Por qué Hellerstein et al. (2019) llaman a FaaS una arquitectura que «lleva los datos al código»?
> Porque las funciones se ejecutan aisladas de los datos y, al ser efímeras y no direccionables, deben traer los datos por la red desde almacenamiento externo en cada invocación, en lugar de ejecutar el código cerca de los datos.

> [!question]- ¿Cuándo serverless puede salir más caro que un servidor?
> Con tráfico alto y constante, porque se paga por cada invocación y por su duración, mientras que un servidor encendido cuesta lo mismo esté ocupado o no.

> [!question]- ¿Por qué los clientes del SDK se crean fuera del handler?
> Para que las invocaciones en caliente reutilicen las conexiones y la inicialización, en lugar de repetirlas en cada petición.

## Referencias bibliográficas

- Eismann, S., Scheuner, J., van Eyk, E., Schwinger, M., Grohmann, J., Herbst, N., Abad, C. L., y Iosup, A. (2021). Serverless applications: Why, when, and how? *IEEE Software, 38*(1), 32–39. https://doi.org/10.1109/MS.2020.3023302
- Hellerstein, J. M., Faleiro, J., Gonzalez, J. E., Schleier-Smith, J., Sreekanti, V., Tumanov, A., y Wu, C. (2019). Serverless computing: One step forward, two steps back. En *Proceedings of the Conference on Innovative Data Systems Research (CIDR '19)*. https://www.cidrdb.org/cidr2019/papers/p119-hellerstein-cidr19.pdf
- Jonas, E., Schleier-Smith, J., Sreekanti, V., Tsai, C.-C., Khandelwal, A., Pu, Q., Shankar, V., Carreira, J., Krauth, K., Yadwadkar, N., Gonzalez, J. E., Popa, R. A., Stoica, I., y Patterson, D. A. (2019). *Cloud programming simplified: A Berkeley view on serverless computing* (Informe técnico UCB/EECS-2019-3). University of California, Berkeley. https://arxiv.org/abs/1902.03383
- Shahrad, M., Fonseca, R., Goiri, Í., Chaudhry, G., Batum, P., Cooke, J., Laureano, E., Tresness, C., Russinovich, M., y Bianchini, R. (2020). Serverless in the wild: Characterizing and optimizing the serverless workload at a large cloud provider. En *2020 USENIX Annual Technical Conference (USENIX ATC 20)* (pp. 205–218). USENIX Association. https://www.usenix.org/conference/atc20/presentation/shahrad

> [!info] Verificación
> Metadatos comprobados en Crossref, arXiv, la página de USENIX y el repositorio de informes técnicos de Berkeley el 1 de diciembre de 2026. Los porcentajes de Eismann et al. y los factores del arranque en frío se tomaron del texto de los artículos (versiones de arXiv).
