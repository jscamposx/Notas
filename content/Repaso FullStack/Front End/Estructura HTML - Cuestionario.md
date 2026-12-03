---
tema: Estructura HTML
area: Front End
tipo: cuestionario
tags: [html, estructura, documento, frontend, repaso]
---

# Cuestionario: Estructura HTML

> [!info] Cómo usarlo
> Responde cada pregunta antes de abrir la respuesta (clic en el bloque plegado). Anota tus fallos al final para repasarlos.
> Relacionado: [[Semántica HTML - Cuestionario]]

---

## Parte 1 · El documento base (opción múltiple)

### 1. ¿Para qué sirve `<!DOCTYPE html>`?
- a) Importa la librería de HTML5
- b) Le indica al navegador que renderice en **modo estándar** (HTML5) y no en *quirks mode*
- c) Es una etiqueta de cierre obligatoria
- d) Define el idioma de la página

> [!success]- Respuesta
> **b)** No es una etiqueta HTML, es una **declaración**. Debe ir en la primera línea. Sin ella, el navegador entra en *quirks mode* y emula comportamientos antiguos (por ejemplo, otro modelo de caja), lo que provoca diferencias raras en el CSS.

### 2. ¿Cuál es el elemento raíz de todo documento HTML?
- a) `<body>`
- b) `<head>`
- c) `<html>`
- d) `<!DOCTYPE>`

> [!success]- Respuesta
> **c)** `<html>` es la raíz del árbol DOM y contiene exactamente dos hijos: `<head>` y `<body>`, en ese orden.

### 3. ¿Para qué sirve el atributo `lang` en `<html lang="es">`?
- a) Traduce la página automáticamente
- b) Indica el idioma del contenido para lectores de pantalla, buscadores, traductores y la separación silábica del CSS
- c) Es obligatorio solo en páginas en inglés
- d) Define el idioma del código JavaScript

> [!success]- Respuesta
> **b)** Con `lang`, el lector de pantalla usa la pronunciación correcta, Google sabe en qué idioma indexar y `hyphens: auto` del CSS funciona. Lighthouse marca como error un `<html>` sin `lang`. Se puede cambiar por fragmentos: `<span lang="en">deploy</span>`.

### 4. ¿Qué contiene `<head>`?
- a) El contenido visible de la página
- b) **Metadatos**: título, codificación, viewport, enlaces a CSS, scripts, favicon, SEO
- c) El menú de navegación
- d) El encabezado visual (logo y menú)

> [!success]- Respuesta
> **b)** Nada de `<head>` se muestra en la página (salvo `<title>`, que aparece en la pestaña). No confundir `<head>` con `<header>`: `<header>` es contenido visible y va dentro de `<body>`.

### 5. ¿Qué hace `<meta charset="UTF-8">`?
- a) Comprime el HTML
- b) Define la **codificación de caracteres** para que tildes, ñ y emojis se muestren bien
- c) Activa el modo responsive
- d) Mejora el SEO

> [!success]- Respuesta
> **b)** Debe ir **lo más arriba posible** dentro de `<head>` (en los primeros 1024 bytes), antes de `<title>`. Sin él puedes ver "CampaÃ±a" en lugar de "Campaña".

### 6. ¿Qué pasa si omites `<meta name="viewport" content="width=device-width, initial-scale=1">`?
- a) Nada, es opcional
- b) En móvil la página se renderiza como si fuera de escritorio (~980px) y se ve diminuta; las media queries no responden bien
- c) La página no carga en móvil
- d) Se desactiva el CSS

> [!success]- Respuesta
> **b)** `width=device-width` hace que el ancho del viewport sea el del dispositivo, e `initial-scale=1` fija el zoom inicial. Es la base del diseño responsive.

### 7. ¿Cuántos `<title>` debe tener un documento?
- a) Uno por sección
- b) Exactamente uno, dentro de `<head>`
- c) Ninguno, es opcional
- d) Uno en `<head>` y otro en `<body>`

> [!success]- Respuesta
> **b)** Es obligatorio y único. Aparece en la pestaña, en los favoritos y como título azul en los resultados de Google. Conviene que sea descriptivo y único por página: "Carrito – MiTienda", no "Página".

---

## Parte 2 · Recursos en el `<head>`

### 8. ¿Cuál es la forma correcta de enlazar una hoja de estilos?
- a) `<style src="estilos.css">`
- b) `<link rel="stylesheet" href="estilos.css">`
- c) `<css href="estilos.css">`
- d) `<script href="estilos.css">`

> [!success]- Respuesta
> **b)** `<link>` es un elemento vacío (no tiene cierre). `<style>` sirve para CSS escrito dentro del propio HTML, no para archivos externos.

### 9. ¿Qué diferencia hay entre `<script>`, `<script defer>` y `<script async>`?

> [!success]- Respuesta
> | Atributo | Descarga | Ejecución | Orden garantizado |
> |---|---|---|---|
> | (ninguno) | **Bloquea** el parseo del HTML | En cuanto se descarga | Sí |
> | `defer` | En paralelo | **Cuando el HTML termina de parsearse**, antes de `DOMContentLoaded` | Sí |
> | `async` | En paralelo | En cuanto se descarga (interrumpe el parseo) | **No** |
> | `type="module"` | En paralelo | Como `defer` por defecto | Sí |
>
> **Regla práctica:** `defer` para tu código, que manipula el DOM; `async` para scripts independientes como analíticas.

### 10. Antes de que existiera `defer`, ¿por qué se ponían los scripts al final del `<body>`?

> [!success]- Respuesta
> Porque un `<script>` normal **bloquea** el parseo: el navegador se detiene a descargarlo y ejecutarlo. Ponerlo al final permitía mostrar el contenido primero y que el script encontrara el DOM ya construido. Hoy lo habitual es `<script defer>` en el `<head>`, que logra lo mismo y empieza la descarga antes.

### 11. ¿Para qué sirven estas etiquetas?
```html
<meta name="description" content="...">
<link rel="icon" href="/favicon.ico">
<meta property="og:image" content="https://.../portada.jpg">
<link rel="preconnect" href="https://fonts.googleapis.com">
```

> [!success]- Respuesta
> - `description`: el texto gris bajo el título en los resultados de Google (SEO).
> - `icon`: el favicon de la pestaña.
> - `og:image`: la imagen que aparece al compartir el enlace en WhatsApp, Facebook o LinkedIn (protocolo **Open Graph**).
> - `preconnect`: abre la conexión con otro dominio por adelantado para cargar más rápido sus recursos (rendimiento).

---

## Parte 3 · Verdadero o falso

### 12. HTML distingue entre mayúsculas y minúsculas en los nombres de etiquetas (`<DIV>` ≠ `<div>`).

> [!success]- Respuesta
> **Falso.** HTML no los distingue, pero la convención es escribir **todo en minúsculas**.

### 13. `<br>`, `<img>`, `<input>`, `<meta>` y `<link>` son elementos vacíos y no llevan etiqueta de cierre.

> [!success]- Respuesta
> **Verdadero.** Son *void elements*. La barra final (`<br />`) es opcional en HTML5; es un resto de XHTML y JSX la exige.

### 14. Un `<div>` puede ir dentro de un `<p>`.

> [!success]- Respuesta
> **Falso.** `<p>` solo acepta **contenido de frase** (texto, `<a>`, `<strong>`, `<span>`, `<img>`…). Si pones un `<div>` dentro, el navegador **cierra el `<p>` automáticamente** antes del `<div>` y el DOM queda distinto de lo que escribiste. Es un bug clásico de hidratación en React/Next.js.

### 15. Un `<a>` puede envolver un bloque completo (por ejemplo, una tarjeta con `<h3>` y `<p>`).

> [!success]- Respuesta
> **Verdadero.** En HTML5, `<a>` es *transparente*: acepta lo que aceptaría su padre. Lo que **no** puede contener es otro elemento interactivo (otro `<a>`, un `<button>`, un `<input>`).

### 16. Los IDs pueden repetirse si están en secciones distintas de la página.

> [!success]- Respuesta
> **Falso.** Un `id` debe ser **único en todo el documento**. Si se repite, rompen `getElementById`, los `<label for>`, los enlaces con ancla `#id` y las referencias de ARIA. Para repetir estilos se usa `class`.

### 17. Los comentarios HTML (`<!-- -->`) no se envían al navegador.

> [!success]- Respuesta
> **Falso.** Se envían y cualquiera puede verlos con "Ver código fuente". Nunca pongas en ellos contraseñas, rutas internas ni notas privadas.

---

## Parte 4 · Lectura de código

### 18. Encuentra los errores
```html
<html>
<head>
  <title>Mi página</title>
  <meta charset="UTF-8">
</head>
<body>
  <head>
    <h1>Bienvenido</h1>
  </head>
  <p>Hola <div>mundo</div></p>
  <ul>
    <p>Elemento 1</p>
    <li>Elemento 2
  </ul>
</body>
</html>
```

> [!success]- Respuesta
> 1. Falta `<!DOCTYPE html>` en la primera línea.
> 2. Falta `lang="es"` en `<html>`.
> 3. `<meta charset>` debe ir **antes** de `<title>`.
> 4. Falta `<meta name="viewport" ...>`.
> 5. `<head>` dentro de `<body>`: lo correcto es `<header>`.
> 6. `<div>` dentro de `<p>`: no es válido.
> 7. `<ul>` solo puede tener hijos `<li>` (o `<script>`/`<template>`), no un `<p>`.
> 8. El `</li>` es técnicamente opcional, pero cerrarlo siempre es buena práctica.
>
> ```html
> <!DOCTYPE html>
> <html lang="es">
> <head>
>   <meta charset="UTF-8">
>   <meta name="viewport" content="width=device-width, initial-scale=1">
>   <title>Mi página</title>
> </head>
> <body>
>   <header>
>     <h1>Bienvenido</h1>
>   </header>
>   <p>Hola <span>mundo</span></p>
>   <ul>
>     <li>Elemento 1</li>
>     <li>Elemento 2</li>
>   </ul>
> </body>
> </html>
> ```

### 19. ¿Qué diferencia hay entre estos tres enlaces?
```html
<a href="contacto.html">A</a>
<a href="/contacto.html">B</a>
<a href="https://misitio.com/contacto.html">C</a>
```

> [!success]- Respuesta
> - **A, ruta relativa:** busca `contacto.html` en la **misma carpeta** que la página actual. Desde `/blog/post.html` iría a `/blog/contacto.html`.
> - **B, relativa a la raíz:** siempre va a `misitio.com/contacto.html`, estés donde estés.
> - **C, absoluta:** incluye el dominio; se usa para enlazar a otros sitios.
>
> Extras: `../` sube una carpeta; `#seccion` salta a un `id` de la misma página; para abrir en otra pestaña se usa `target="_blank"` (los navegadores modernos ya aplican `rel="noopener"` por defecto, pero añadirlo explícitamente es buena práctica).

### 20. ¿Qué diferencia hay entre elementos de bloque y en línea? Clasifica:
`<div>`, `<span>`, `<p>`, `<a>`, `<h2>`, `<strong>`, `<ul>`, `<img>`, `<section>`, `<em>`

> [!success]- Respuesta
> | Bloque (ocupan todo el ancho y empiezan en línea nueva) | En línea (ocupan solo su contenido y fluyen con el texto) |
> |---|---|
> | `<div>`, `<p>`, `<h2>`, `<ul>`, `<section>` | `<span>`, `<a>`, `<strong>`, `<em>`, `<img>` |
>
> **Matiz:** en HTML5 la clasificación oficial son las *categorías de contenido* (flow, phrasing, sectioning, heading, embedded, interactive). "Bloque" y "en línea" son hoy valores del `display` de CSS, que puedes cambiar. `<img>` es en realidad un elemento *reemplazado*, en línea pero con ancho y alto propios.

---

## Parte 5 · Ejercicio práctico

### 21. Escribe desde cero la plantilla base de un documento HTML5 lista para producción
Debe incluir: idioma español, codificación, responsive, título, descripción SEO, favicon, hoja de estilos, script que manipule el DOM y una estructura de `body` con cabecera, contenido principal y pie.

> [!success]- Solución propuesta
> ```html
> <!DOCTYPE html>
> <html lang="es">
> <head>
>   <meta charset="UTF-8">
>   <meta name="viewport" content="width=device-width, initial-scale=1">
>   <title>Inicio – Casa Inteligente</title>
>   <meta name="description" content="Controla luces, sensores y alarmas de tu hogar desde un solo panel.">
>   <link rel="icon" href="/favicon.svg" type="image/svg+xml">
>   <link rel="stylesheet" href="/css/estilos.css">
>   <script src="/js/app.js" defer></script>
> </head>
> <body>
>   <header>
>     <a href="/">Casa Inteligente</a>
>     <nav aria-label="Principal">
>       <ul>
>         <li><a href="/" aria-current="page">Inicio</a></li>
>         <li><a href="/dispositivos">Dispositivos</a></li>
>       </ul>
>     </nav>
>   </header>
>
>   <main>
>     <h1>Panel de control</h1>
>     <p>...</p>
>   </main>
>
>   <footer>
>     <small>&copy; 2026 Casa Inteligente</small>
>   </footer>
> </body>
> </html>
> ```
> **Puntos clave:** `charset` primero, `viewport`, `<title>` y `description` únicos, script con `defer` en el `<head>`, un solo `<h1>` y un solo `<main>`.
> Atajo en VS Code: escribe `!` y pulsa Tab para generar la estructura base (Emmet).

---

## Parte 6 · Preguntas de entrevista (respuesta abierta)

### 22. ¿Qué pasa desde que el navegador recibe el HTML hasta que pinta la página?

> [!success]- Respuesta modelo
> 1. **Parseo del HTML → DOM:** árbol de nodos.
> 2. **Parseo del CSS → CSSOM:** el CSS **bloquea el renderizado**.
> 3. Los `<script>` sin `defer`/`async` **bloquean el parseo** del HTML.
> 4. **DOM + CSSOM → árbol de renderizado:** solo nodos visibles; los de `display: none` quedan fuera.
> 5. **Layout (reflow):** calcula tamaños y posiciones.
> 6. **Paint y composite:** pinta los píxeles por capas.
>
> Esto es el *Critical Rendering Path*. Optimizarlo significa poco CSS crítico, scripts con `defer` y no bloquear el primer pintado.

### 23. ¿Qué es el DOM y en qué se diferencia del código HTML que escribiste?

> [!success]- Respuesta modelo
> El DOM es la **representación en memoria, en forma de árbol de objetos**, que el navegador construye a partir del HTML y que JavaScript puede leer y modificar. Puede ser distinto del código fuente porque el navegador **corrige errores** (cierra etiquetas, saca un `<div>` de un `<p>`, añade un `<tbody>` que falte) y porque JavaScript lo cambia después. "Ver código fuente" muestra el HTML original; la pestaña *Elements* de DevTools muestra el DOM actual.

### 24. ¿Qué diferencia hay entre `id` y `class`, y entre atributos globales y específicos?

> [!success]- Respuesta modelo
> - `id`: **único** por documento; sirve para anclas, `<label for>`, ARIA y `getElementById`.
> - `class`: **reutilizable** y puede tener varias (`class="btn btn-primario"`); se usa para estilos y selección múltiple.
> - **Globales:** sirven en cualquier elemento: `id`, `class`, `style`, `title`, `lang`, `hidden`, `tabindex`, `data-*`, `aria-*`.
> - **Específicos:** solo para ciertos elementos: `href` (`<a>`, `<link>`), `src` y `alt` (`<img>`), `type` (`<input>`, `<button>`).
> - `data-*` permite guardar datos propios que JavaScript lee con `elemento.dataset`.

---

## Registro de repaso

| Fecha | Aciertos /24 | Preguntas falladas |
|---|---|---|
| | | |
