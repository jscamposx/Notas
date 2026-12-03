---
tags: [tarjetas]
fuente: "[[Semántica HTML - Cuestionario]]"
---
#flashcards/fullstack/html-semantica

# Tarjetas: Semántica HTML

Fuente: [[Semántica HTML - Cuestionario]]

¿Qué significa que una etiqueta sea semántica?::Que describe el significado o rol de su contenido, no solo su apariencia.

¿Cuándo usar `<div>`?::Solo cuando ninguna etiqueta semántica encaja, por ejemplo para agrupar con fines de estilo o layout.

¿Cuántos `<main>` visibles puede haber por página?::Uno solo, y no debe ir dentro de `<article>`, `<aside>`, `<header>`, `<footer>` ni `<nav>`.

Prueba rápida para elegir `<article>` en vez de `<section>`::¿Tendría sentido publicado solo, en otro sitio o en un feed RSS? → `<article>`.

¿Para qué sirve `<aside>`?::Contenido relacionado tangencialmente: barra lateral, notas, publicidad, enlaces relacionados.

`<strong>` vs `<b>`::`<strong>` indica importancia; `<b>` solo resalta visualmente.

`<em>` vs `<i>`::`<em>` es énfasis que cambia el sentido; `<i>` es otra voz (términos técnicos, palabras extranjeras, obras).

Etiqueta para una fecha legible por máquinas::`<time datetime="2026-11-26">` con formato ISO.

Imagen con pie de foto::`<figure>` + `<figcaption>` (`<caption>` es solo para tablas).

¿Puede haber varios `<header>` y `<footer>` en una página?::Sí, cada `<article>` o `<section>` puede tener los suyos; lo único es `<main>`.

¿Se pueden saltar niveles de encabezado (`<h1>` → `<h4>`)?::No; forman un esquema jerárquico. El tamaño se ajusta con CSS.

¿`<nav>` debe envolver todos los grupos de enlaces?::No, solo los bloques de navegación principales (menú, migas de pan, índice).

¿Qué trae de serie un `<button>` que un `<div onclick>` no?::Foco con Tab, activación con Enter/Espacio, rol `button` para lectores de pantalla y estado `disabled`.

¿Qué `alt` lleva una imagen decorativa?::`alt=""` (vacío) para que el lector la ignore; omitir `alt` es un error. *(En el cuestionario marcaste Falso: la respuesta es Verdadero.)*

¿La semántica afecta el SEO?::Sí, los buscadores usan la estructura para entender la página y su parte importante.

¿Qué es la "divitis"?::Usar solo `<div>` sin significado donde deberían ir `<header>`, `<nav>`, `<ul>`, etc.

Tres errores de accesibilidad típicos en un formulario
?
1. Texto sin `<label for>` asociado al campo.
2. `type="text"` en vez de `type="email"`.
3. Un `<div>` como botón en lugar de `<button type="submit">`.

Etiqueta para migas de pan::`<nav aria-label="Migas de pan">` con una `<ol>`.

Etiqueta para una abreviatura::`<abbr title="HyperText Markup Language">HTML</abbr>`.

Etiqueta para una cita larga::`<blockquote cite="url">`.

¿Qué son los *landmarks*?::Regiones a las que un lector de pantalla puede saltar directamente.

Landmarks y su rol ARIA
?
- `<header>` de la página → `banner`
- `<nav>` → `navigation`
- `<main>` → `main`
- `<aside>` → `complementary`
- `<footer>` de la página → `contentinfo`
- `<section>` con nombre accesible → `region`

Primera regla de ARIA::Si existe un elemento HTML nativo con la semántica y el comportamiento que necesitas, úsalo en lugar de ARIA.

¿Cuándo sí usar ARIA?::En componentes sin equivalente nativo (pestañas, combobox, árboles) o para nombres y estados (`aria-label`, `aria-expanded`, `aria-current`).
