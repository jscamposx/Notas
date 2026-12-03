---
tags: [fullstack, arquitectura, repaso, academico, indice]
fecha: 2026-12-02
aliases: [Arquitecturas de software, Mapa de arquitecturas, Índice de arquitecturas]
---

# Mapa de arquitecturas de software

> [!abstract] Resumen
> Esta serie compara seis arquitecturas usando **un mismo ejemplo**, la tienda en línea «MiTienda» y su checkout, para que las diferencias se vean en el código y no solo en la teoría. La idea más importante: **no son seis opciones excluyentes**. Responden a tres preguntas distintas (cómo se despliega, cómo se organiza el código por dentro y cómo se comunican las partes), y los sistemas reales combinan una respuesta de cada eje.

## Notas de la serie

| # | Nota | Pregunta que responde | Eje |
|---|---|---|---|
| 1 | [[01 - Monolitica\|Monolítica]] | ¿Qué gano desplegando todo junto? | Despliegue |
| 2 | [[02 - En Capas (N-Tier)\|En capas (N-Tier)]] | ¿Cómo separo responsabilidades por nivel técnico? | Organización interna |
| 3 | [[03 - Microservicios\|Microservicios]] | ¿Cómo dejo que cada equipo despliegue por su cuenta? | Despliegue |
| 4 | [[04 - Orientada a Eventos (EDA)\|Orientada a eventos (EDA)]] | ¿Cómo comunico partes sin acoplarlas en el tiempo? | Comunicación |
| 5 | [[05 - Hexagonal (Puertos y Adaptadores)\|Hexagonal]] | ¿Cómo protejo el negocio de la tecnología? | Organización interna |
| 6 | [[06 - Serverless\|Serverless]] | ¿Cómo dejo de administrar servidores? | Despliegue |

## Tres preguntas, no seis respuestas

<div style="border:1px solid var(--background-modifier-border);border-radius:12px;padding:14px 10px 10px;margin:14px 0;background:var(--background-secondary)">
<svg viewBox="0 0 720 380" style="width:100%;height:auto;max-width:720px;display:block;margin:0 auto;font-family:var(--font-interface)" role="img" aria-label="Tres ejes: despliegue (monolito a serverless), organización interna (capas o hexagonal) y comunicación (petición-respuesta o eventos)">
<defs><marker id="mapa-flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0L10,5L0,10z" style="fill:var(--text-muted)"/></marker></defs>
<rect x="12" y="32" width="164" height="56" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="94" y="56" text-anchor="middle" style="fill:var(--text-normal);font-size:11px;font-weight:700">¿CÓMO SE DESPLIEGA?</text>
<text x="94" y="73" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">unidad de despliegue</text>
<rect x="196" y="36" width="118" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="255" y="63" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Monolito</text>
<rect x="328" y="36" width="118" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5;stroke-dasharray:5 3"/>
<text x="387" y="63" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">Monolito modular</text>
<rect x="460" y="36" width="118" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="519" y="63" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Microservicios</text>
<rect x="592" y="36" width="118" height="44" rx="10" style="fill:rgba(var(--color-purple-rgb),.12);stroke:var(--color-purple);stroke-width:1.5"/>
<text x="651" y="63" text-anchor="middle" style="fill:var(--text-normal);font-size:12px;font-weight:600">Serverless</text>
<line x1="196" y1="96" x2="708" y2="96" style="stroke:var(--text-muted);stroke-width:1.4" marker-end="url(#mapa-flecha)"/>
<text x="453" y="114" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">unidad más pequeña → más autonomía y escalado fino, pero más complejidad operativa</text>
<line x1="12" y1="130" x2="708" y2="130" style="stroke:var(--background-modifier-border);stroke-width:1"/>
<rect x="12" y="148" width="164" height="56" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="94" y="172" text-anchor="middle" style="fill:var(--text-normal);font-size:11px;font-weight:700">¿CÓMO SE ORGANIZA?</text>
<text x="94" y="189" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">estructura del código</text>
<rect x="196" y="150" width="244" height="52" rx="10" style="fill:rgba(var(--color-green-rgb),.12);stroke:var(--color-green);stroke-width:1.5"/>
<text x="318" y="171" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">En capas</text>
<text x="318" y="190" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">las dependencias apuntan hacia abajo</text>
<rect x="466" y="150" width="244" height="52" rx="10" style="fill:rgba(var(--color-green-rgb),.12);stroke:var(--color-green);stroke-width:1.5"/>
<text x="588" y="171" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Hexagonal</text>
<text x="588" y="190" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">las dependencias apuntan hacia el centro</text>
<text x="453" y="222" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">se aplica dentro de cualquier unidad desplegable: un monolito, un microservicio o una función</text>
<line x1="12" y1="236" x2="708" y2="236" style="stroke:var(--background-modifier-border);stroke-width:1"/>
<rect x="12" y="254" width="164" height="56" rx="10" style="fill:var(--background-primary);stroke:var(--background-modifier-border);stroke-width:1.2"/>
<text x="94" y="278" text-anchor="middle" style="fill:var(--text-normal);font-size:11px;font-weight:700">¿CÓMO SE COMUNICAN?</text>
<text x="94" y="295" text-anchor="middle" style="fill:var(--text-muted);font-size:10px">estilo de interacción</text>
<rect x="196" y="256" width="244" height="52" rx="10" style="fill:rgba(var(--color-cyan-rgb),.12);stroke:var(--color-cyan);stroke-width:1.5"/>
<text x="318" y="277" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Petición–respuesta</text>
<text x="318" y="296" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">síncrona: espero tu respuesta</text>
<rect x="466" y="256" width="244" height="52" rx="10" style="fill:rgba(var(--color-pink-rgb),.12);stroke:var(--color-pink);stroke-width:1.5"/>
<text x="588" y="277" text-anchor="middle" style="fill:var(--text-normal);font-size:12.5px;font-weight:600">Eventos (EDA)</text>
<text x="588" y="296" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">asíncrona: aviso lo que pasó y sigo</text>
<text x="453" y="328" text-anchor="middle" style="fill:var(--text-muted);font-size:10.5px">un mismo sistema suele mezclar ambas: consultas síncronas y procesos asíncronos</text>
<line x1="12" y1="342" x2="708" y2="342" style="stroke:var(--background-modifier-border);stroke-width:1"/>
<text x="360" y="366" text-anchor="middle" style="fill:var(--text-normal);font-size:11.5px;font-weight:600">Ejemplo real: microservicios (despliegue) + hexagonal por dentro + eventos entre servicios</text>
</svg>
<div style="text-align:center;font-size:12px;color:var(--text-muted);margin-top:8px">Figura 1. Las seis arquitecturas de la serie ordenadas en tres ejes independientes. Para describir un sistema completo eliges una opción de cada eje.</div>
</div>

Combinaciones frecuentes:

- **Monolito modular + hexagonal + eventos internos.** Un solo despliegue, núcleo protegido y módulos que se avisan por un bus en memoria. Es un punto de partida excelente y fácil de dividir después.
- **Microservicios + hexagonal + Kafka.** Cada servicio con su núcleo aislado; la coordinación entre servicios, por eventos.
- **Serverless + EDA.** Funciones disparadas por eventos de un bus (EventBridge), con estado en servicios gestionados.
- **Monolito en capas.** El clásico de los frameworks MVC: perfecto para un CRUD con lógica moderada.

## Comparativa rápida

Valoración orientativa (elaboración propia a partir de las fuentes de cada nota), no una medición. Más puntos = mejor en ese atributo. Un guion indica que el atributo no depende de esa arquitectura, porque se refiere al despliegue y ella solo organiza el código.

| Atributo | Monolítica | En capas | Microservicios | EDA | Hexagonal | Serverless |
|---|---|---|---|---|---|---|
| Simplicidad inicial | ●●●●● | ●●●●● | ●○○○○ | ●●○○○ | ●●●○○ | ●●●○○ |
| Despliegue independiente | ●○○○○ | ●○○○○ | ●●●●● | ●●●●○ | — | ●●●●● |
| Escalado granular | ●○○○○ | ●●○○○ | ●●●●● | ●●●●○ | — | ●●●●● |
| Consistencia de datos | ●●●●● | ●●●●● | ●●○○○ | ●●○○○ | — | ●●○○○ |
| Testabilidad del negocio | ●●●○○ | ●●●○○ | ●●●○○ | ●●○○○ | ●●●●● | ●●●○○ |
| Costo operativo bajo | ●●●●● | ●●●●● | ●○○○○ | ●●○○○ | — | ●●●●○ ¹ |
| Facilidad de depuración | ●●●●● | ●●●●○ | ●●○○○ | ●○○○○ | ●●●●○ | ●●○○○ |

¹ Muy bajo con tráfico intermitente; puede subir con tráfico alto y constante (ver [[06 - Serverless|Serverless]]).

## El mismo checkout en seis arquitecturas

| Arquitectura | Cómo viaja el pedido | Consistencia | Qué recibe el usuario |
|---|---|---|---|
| [[01 - Monolitica\|Monolítica]] | Llamadas en memoria y una transacción ACID | Fuerte | `201 Created` inmediato |
| [[02 - En Capas (N-Tier)\|En capas]] | Controlador → servicio → repositorio | Fuerte | `201 Created` inmediato |
| [[03 - Microservicios\|Microservicios]] | Pedidos orquesta a Inventario y Pagos por HTTP | Eventual (saga orquestada) | `201` o `409` al terminar la saga |
| [[04 - Orientada a Eventos (EDA)\|EDA]] | `PedidoCreado` y cada servicio reacciona | Eventual (saga coreografiada) | `202 Accepted` y estado en vivo por SSE |
| [[05 - Hexagonal (Puertos y Adaptadores)\|Hexagonal]] | Adaptador REST → caso de uso → puertos → adaptadores | La del despliegue elegido | `201 Created` |
| [[06 - Serverless\|Serverless]] | API Gateway → λ → DynamoDB y EventBridge | Eventual | `202 Accepted` |

## ¿Cuál elijo?

```mermaid
flowchart TD
    A([Nuevo sistema]) --> B{¿Tareas cortas por eventos,<br/>tráfico intermitente y<br/>cero servidores que operar?}
    B -- Sí --> S[Serverless<br/>con eventos]
    B -- No --> C{¿Varios equipos que<br/>necesitan desplegar<br/>por separado?}
    C -- No --> M[Monolito modular]
    C -- Sí --> D{¿Fronteras de dominio<br/>claras y madurez DevOps?}
    D -- No --> M
    D -- Sí --> MS[Microservicios]
    MS --> E{¿Procesos asíncronos o<br/>muchos consumidores<br/>del mismo hecho?}
    E -- Sí --> EV[Comunicación por eventos]
    E -- No --> SY[REST o gRPC con<br/>timeouts y reintentos]
    M --> F{¿Reglas de negocio ricas<br/>o muchas integraciones?}
    MS --> F
    S --> F
    F -- Sí --> HEX[Por dentro: hexagonal]
    F -- No --> CAP[Por dentro: en capas]
```

> [!warning] Es una heurística, no un algoritmo
> Sirve para ordenar la conversación, no para sustituirla. Las preguntas que más pesan en la práctica son el tamaño y la organización del equipo, cuánto conoces el dominio y cuánta infraestructura puedes operar. Ante la duda, empieza por lo más simple que funcione y diseña fronteras claras para poder cambiar después.

## Glosario rápido

- **Acoplamiento.** Cuánto necesita saber un componente de otro para funcionar. Menos es mejor.
- **Cohesión.** Cuánto pertenecen juntas las cosas dentro de un módulo. Más es mejor.
- **Monolito modular.** Un solo despliegue con módulos de fronteras explícitas. → [[01 - Monolitica|Monolítica]]
- **Capa vs. nivel (*layer* vs. *tier*).** Separación lógica del código frente a separación física en máquinas. → [[02 - En Capas (N-Tier)|En capas]]
- **BFF (*Backend for Frontend*).** Backend delgado a la medida de un cliente concreto. → [[03 - Microservicios|Microservicios]]
- **Saga.** Secuencia de transacciones locales con compensaciones si un paso falla. → [[03 - Microservicios|Microservicios]], [[04 - Orientada a Eventos (EDA)|EDA]]
- **Consistencia eventual.** Los datos coinciden en todos lados después de un tiempo, no al instante. → [[04 - Orientada a Eventos (EDA)|EDA]]
- **Idempotencia.** Procesar dos veces lo mismo da el mismo resultado que procesarlo una. → [[04 - Orientada a Eventos (EDA)|EDA]]
- **Outbox.** Guardar el evento en la misma transacción que el cambio para publicarlo después sin perderlo. → [[04 - Orientada a Eventos (EDA)|EDA]]
- **Puerto y adaptador.** Interfaz definida por el núcleo y su implementación tecnológica. → [[05 - Hexagonal (Puertos y Adaptadores)|Hexagonal]]
- **Arranque en frío (*cold start*).** Latencia extra cuando una función no tiene una instancia lista. → [[06 - Serverless|Serverless]]

## Progreso de repaso

Cuando termines una nota y respondas sus preguntas sin abrir las respuestas, cambia su propiedad `estado` de `pendiente` a `repasado`. Esta tabla (complemento *Bases*, que ya tienes activado) se actualiza sola:

```base
filters:
  and:
    - file.inFolder("Repaso FullStack/Arquitecturas de Software")
    - not:
        - file.name.startsWith("00")
views:
  - type: table
    name: Progreso de repaso
    order:
      - file.name
      - estado
      - fecha
```

**Orden sugerido:** del 1 al 6. Cada nota sigue la misma estructura: concepto clave, analogía, diagrama, ejemplo con MiTienda, ventajas y desventajas, cuándo usarla, errores comunes y preguntas de repaso.

## Lecturas transversales

Obras que cubren varias arquitecturas a la vez y sirven para profundizar después de la serie:

- Evans, E. (2003). *Domain-driven design: Tackling complexity in the heart of software*. Addison-Wesley. Para trazar fronteras de dominio, la decisión más difícil de los microservicios y el corazón del núcleo hexagonal.
- Garlan, D., y Shaw, M. (1993). An introduction to software architecture. En V. Ambriola y G. Tortora (Eds.), *Advances in software engineering and knowledge engineering* (pp. 1–39). World Scientific. https://doi.org/10.1142/9789812798039_0001. El texto que popularizó la idea de «estilos arquitectónicos», incluidos los sistemas en capas y los basados en eventos.
- Hohpe, G., y Woolf, B. (2003). *Enterprise integration patterns: Designing, building, and deploying messaging solutions*. Addison-Wesley. El catálogo clásico de patrones de mensajería que hay debajo de EDA.
- Richards, M., y Ford, N. (2020). *Fundamentals of software architecture: An engineering approach*. O'Reilly Media. Compara estilos (en capas, microservicios, orientado a eventos y otros) con los mismos criterios.

> [!info] Cómo se verificaron las fuentes
> Cada referencia de la serie se comprobó el 1 de diciembre de 2026 contra Crossref (DOI), arXiv, OpenAlex, Semantic Scholar, Open Library (ISBN) o la página del editor. Se descartaron las fuentes que no pudieron verificarse. Las afirmaciones atribuidas a artículos se basan en sus resúmenes o en su texto; las citas textuales son fragmentos breves.
