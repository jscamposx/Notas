---
tema: Semántica HTML
area: Front End
tipo: cuestionario
tags: [html, semantica, accesibilidad, frontend, repaso]
---

# Cuestionario: Semántica HTML

> [!info] Cómo usarlo
> Responde cada pregunta antes de abrir la respuesta (clic en el bloque plegado). Anota tus fallos al final para repasarlos.

---

## Parte 1 · Conceptos (opción múltiple)

### 1. ¿Qué significa que una etiqueta HTML sea "semántica"?
- a) Que tiene estilos predefinidos por el navegador
- b) Que describe el **significado** o rol de su contenido, no solo su apariencia
- c) Que solo funciona dentro de `<body>`
- d) Que es obligatoria en HTML5

> [!success]- Respuesta
> **b)** Una etiqueta semántica comunica *qué es* el contenido (un encabezado, una navegación, un artículo), lo que entienden navegadores, lectores de pantalla y buscadores. `<div>` y `<span>` no aportan significado.

### 2. ¿Cuál de estas NO es una etiqueta semántica?
- a) `<article>`
- b) `<nav>`
- c) `<div>`
- d) `<aside>`

> [!success]- Respuesta
> **c)** `<div>` es un contenedor genérico sin significado. Úsalo solo cuando ninguna etiqueta semántica encaje (por ejemplo, para agrupar con fines de estilo/layout).

### 3. ¿Cuántos `<main>` visibles debe haber por página?
- a) Uno por cada sección
- b) Ilimitados
- c) Uno solo
- d) Ninguno, es opcional y obsoleto

> [!success]- Respuesta
> **c)** Solo un `<main>` visible por documento. Representa el contenido principal y único de la página; no debe ir dentro de `<article>`, `<aside>`, `<header>`, `<footer>` ni `<nav>`.

### 4. ¿Cuándo usar `<article>` en lugar de `<section>`?
- a) Cuando el contenido tiene más de 3 párrafos
- b) Cuando el contenido es **autónomo** y tendría sentido por sí solo fuera de la página (un post, una tarjeta de producto, un comentario)
- c) Siempre que haya un encabezado
- d) Son equivalentes

> [!success]- Respuesta
> **b)** Prueba rápida: *¿podría publicarlo en otro sitio o en un feed RSS y seguiría teniendo sentido?* → `<article>`. Si es solo una parte temática de algo mayor → `<section>` (idealmente con su propio encabezado).

### 5. ¿Para qué sirve `<aside>`?
- a) Para el pie de página
- b) Para contenido **relacionado tangencialmente** con el contenido principal (barra lateral, notas, publicidad, enlaces relacionados)
- c) Para alinear contenido a la derecha
- d) Para el menú principal

> [!success]- Respuesta
> **b)** `<aside>` es contenido complementario. Su posición visual (derecha, izquierda, abajo) la define el CSS, no la etiqueta.

### 6. ¿Qué diferencia hay entre `<strong>` y `<b>`?
- a) Ninguna
- b) `<strong>` indica **importancia**; `<b>` solo resalta visualmente sin añadir importancia
- c) `<b>` está prohibido en HTML5
- d) `<strong>` es más grueso

> [!success]- Respuesta
> **b)** Igual ocurre con `<em>` (énfasis que cambia el sentido de la frase) frente a `<i>` (texto en otra voz: términos técnicos, palabras extranjeras, nombres de obras).

### 7. ¿Qué etiqueta es la correcta para una fecha u hora legible por máquinas?
- a) `<date>`
- b) `<time datetime="2026-11-26">`
- c) `<span class="date">`
- d) `<calendar>`

> [!success]- Respuesta
> **b)** `<time>` con el atributo `datetime` en formato ISO permite que buscadores y herramientas interpreten la fecha aunque el texto visible sea "26 de noviembre".

### 8. ¿Qué par de etiquetas usarías para una imagen con pie de foto?
- a) `<img>` + `<p>`
- b) `<picture>` + `<caption>`
- c) `<figure>` + `<figcaption>`
- d) `<div>` + `<label>`

> [!success]- Respuesta
> **c)** `<figure>` agrupa contenido referenciado (imagen, gráfico, bloque de código) y `<figcaption>` es su leyenda. `<caption>` es solo para tablas.

---

## Parte 2 · Verdadero o falso

### 9. Puede haber varios `<header>` y `<footer>` en una misma página. v

> [!success]- Respuesta
> **Verdadero.** Cada `<article>` o `<section>` puede tener su propio `<header>` y `<footer>`. Lo que es único es `<main>`.

### 10. Es buena práctica saltar de `<h1>` a `<h4>` si el `<h4>` "se ve del tamaño correcto". f

> [!success]- Respuesta
> **Falso.** Los niveles de encabezado forman un esquema jerárquico (como un índice). No se deben saltar niveles; el tamaño se ajusta con CSS.

### 11. `<nav>` debe envolver **todos** los grupos de enlaces de la página.  F

> [!success]- Respuesta
> **Falso.** `<nav>` es para bloques de navegación **principales** (menú, migas de pan, índice). Unos enlaces sueltos en el footer no necesitan necesariamente `<nav>`.

### 12. Un `<div>` con `onclick` es equivalente a un `<button>`. F

> [!success]- Respuesta
> **Falso.** `<button>` trae de serie: foco con teclado (Tab), activación con Enter/Espacio, rol `button` para lectores de pantalla y estado `disabled`. Con un `<div>` habría que reimplementar todo eso a mano.

### 13. El atributo `alt` de una imagen decorativa debe quedar vacío (`alt=""`). F

> [!success]- Respuesta
> **Verdadero.** `alt=""` le indica al lector de pantalla que ignore la imagen. Omitir `alt` por completo es un error: algunos lectores leerían el nombre del archivo.

### 14. La semántica HTML afecta el SEO. V

> [!success]- Respuesta
> **Verdadero.** Los buscadores usan la estructura (`<h1>`, `<article>`, `<main>`, `<time>`…) para entender de qué trata la página y qué parte es la importante.

---

## Parte 3 · Lectura de código

### 15. ¿Qué está mal en este fragmento?
```html
<div class="header">
  <div class="logo">MiSitio</div>
  <div class="menu">
    <a href="/">Inicio</a>
    <a href="/blog">Blog</a>
  </div>
</div>
```

> [!success]- Respuesta
> Es "divitis": todo son `<div>` sin significado. Versión semántica:
> ```html
> <header>
>   <a href="/" class="logo">MiSitio</a>
>   <nav aria-label="Principal">
>     <ul>
>       <li><a href="/">Inicio</a></li>
>       <li><a href="/blog">Blog</a></li>
>     </ul>
>   </nav>
> </header>
> ```
> Los enlaces de un menú se suelen agrupar en una lista (`<ul>`) para que el lector de pantalla anuncie "lista de 2 elementos".

### 16. ¿Qué problema de accesibilidad tiene este formulario?
```html
<p>Correo</p>
<input type="text" id="email">
<div class="btn" onclick="enviar()">Enviar</div>
```

> [!success]- Respuesta
> 1. El texto "Correo" no está asociado al campo → usar `<label for="email">`.
> 2. `type="text"` debería ser `type="email"` (validación y teclado móvil adecuado).
> 3. El "botón" es un `<div>` → no es accesible por teclado.
> ```html
> <form>
>   <label for="email">Correo</label>
>   <input type="email" id="email" name="email" required>
>   <button type="submit">Enviar</button>
> </form>
> ```

### 17. ¿Qué etiqueta usarías para cada caso?
| Caso | Tu respuesta |
|---|---|
| Un post de blog completo | |
| La barra lateral de "artículos relacionados" | |
| Las migas de pan (Inicio › Blog › Post) | |
| El bloque de copyright al final de la página | |
| Un capítulo dentro de un artículo largo | |
| Una cita larga de otro autor | |
| Una abreviatura como "HTML" | |

> [!success]- Respuesta
> | Caso | Etiqueta |
> |---|---|
> | Post de blog | `<article>` |
> | Artículos relacionados | `<aside>` |
> | Migas de pan | `<nav aria-label="Migas de pan">` + `<ol>` |
> | Copyright | `<footer>` (con `<small>`) |
> | Capítulo de un artículo | `<section>` con su `<h2>` |
> | Cita larga | `<blockquote cite="url">` |
> | Abreviatura | `<abbr title="HyperText Markup Language">HTML</abbr>` |

---

## Parte 4 · Ejercicio práctico

### 18. Convierte esta estructura en HTML semántico
Página de un blog con: logo y menú arriba, un post con título, fecha de publicación, autor, dos subsecciones con imagen y pie de foto, una barra lateral con "posts populares" y un pie de página con copyright.

> [!success]- Solución propuesta
> ```html
> <body>
>   <header>
>     <a href="/">MiBlog</a>
>     <nav aria-label="Principal">
>       <ul>
>         <li><a href="/">Inicio</a></li>
>         <li><a href="/sobre-mi">Sobre mí</a></li>
>       </ul>
>     </nav>
>   </header>
>
>   <main>
>     <article>
>       <header>
>         <h1>Guía de semántica HTML</h1>
>         <p>Publicado el <time datetime="2026-11-26">26 de noviembre de 2026</time></p>
>         <address>Por <a href="/autor/campos" rel="author">Campos</a></address>
>       </header>
>
>       <section>
>         <h2>¿Qué es la semántica?</h2>
>         <p>...</p>
>         <figure>
>           <img src="arbol-dom.png" alt="Árbol DOM con header, main y footer">
>           <figcaption>Estructura básica de una página.</figcaption>
>         </figure>
>       </section>
>
>       <section>
>         <h2>Accesibilidad</h2>
>         <p>...</p>
>       </section>
>
>       <footer>
>         <p>Etiquetas: <a href="/tag/html">HTML</a></p>
>       </footer>
>     </article>
>
>     <aside aria-labelledby="populares">
>       <h2 id="populares">Posts populares</h2>
>       <ul>
>         <li><a href="/post/css-grid">CSS Grid desde cero</a></li>
>       </ul>
>     </aside>
>   </main>
>
>   <footer>
>     <small>&copy; 2026 MiBlog</small>
>   </footer>
> </body>
> ```
> **Puntos clave:** un solo `<h1>`, `<main>` único, `<header>`/`<footer>` también dentro del `<article>`, `<time>` con `datetime`, `alt` descriptivo y `<aside>` etiquetado con su encabezado.

---

## Parte 5 · Preguntas de entrevista (respuesta abierta)

### 19. ¿Por qué importa la semántica si visualmente todo se ve igual con `<div>`?

> [!success]- Respuesta modelo
> Porque la página no solo la "ven" personas: la leen **lectores de pantalla** (navegan por landmarks y encabezados), **buscadores** (SEO), **navegadores** (modo lectura, autocompletado) y **otros desarrolladores** (código más legible y mantenible). Además, los elementos nativos traen accesibilidad y comportamiento gratis.

### 20. ¿Qué son los *landmarks* y qué etiquetas los generan?

> [!success]- Respuesta modelo
> Son regiones de la página a las que un usuario de lector de pantalla puede saltar directamente. Se generan con:
> - `<header>` (de la página) → `banner`
> - `<nav>` → `navigation`
> - `<main>` → `main`
> - `<aside>` → `complementary`
> - `<footer>` (de la página) → `contentinfo`
> - `<form>` con nombre accesible → `form`
> - `<section>` con nombre accesible (`aria-label`/`aria-labelledby`) → `region`

### 21. ¿Cuándo usarías ARIA y cuándo no?

> [!success]- Respuesta modelo
> **Primera regla de ARIA:** si existe un elemento HTML nativo con la semántica y el comportamiento que necesitas, úsalo en lugar de añadir ARIA. `<button>` es mejor que `<div role="button">`. ARIA se reserva para componentes sin equivalente nativo (pestañas, combobox, árboles) o para añadir nombres/estados (`aria-label`, `aria-expanded`, `aria-current`).

---

## Registro de repaso

| Fecha | Aciertos /21 | Preguntas falladas |
|---|---|---|
| | | |
