---
tags: [tarjetas]
fuente: "[[Estructura HTML - Cuestionario]]"
---
#flashcards/fullstack/html-estructura

# Tarjetas: Estructura HTML

Fuente: [[Estructura HTML - Cuestionario]]

## Documento base

¿Para qué sirve `<!DOCTYPE html>`?::Es una declaración (no una etiqueta) que hace que el navegador renderice en modo estándar HTML5 y no en *quirks mode*.

¿Cuál es el elemento raíz del documento y qué hijos tiene?::`<html>`, con exactamente dos hijos: `<head>` y `<body>`, en ese orden.

¿Para qué sirve `lang` en `<html lang="es">`?::Pronunciación del lector de pantalla, indexación de buscadores, traductores y `hyphens: auto` del CSS.

¿Qué diferencia hay entre `<head>` y `<header>`?::`<head>` contiene metadatos no visibles; `<header>` es contenido visible dentro de `<body>`.
<!--SR:!2026-12-01,3,250-->

¿Dónde debe ir `<meta charset="UTF-8">`?::Lo más arriba posible en `<head>` (primeros 1024 bytes), antes de `<title>`.
<!--SR:!2026-12-02,4,270-->

¿Qué pasa si omites la meta viewport?::En móvil la página se renderiza como escritorio (~980px), se ve diminuta y las media queries no responden bien.

La meta viewport estándar es `<meta name="viewport" content="==width=device-width, initial-scale=1==">`.

¿Cuántos `<title>` debe tener un documento y dónde aparece?::Exactamente uno, en `<head>`; aparece en la pestaña, favoritos y resultados de Google.
<!--SR:!2026-11-29,1,230-->

## Recursos

¿Cómo se enlaza una hoja de estilos externa?::`<link rel="stylesheet" href="estilos.css">` (`<style>` es para CSS embebido).

`<script>` normal vs `defer` vs `async`
?
- Normal: bloquea el parseo y se ejecuta al descargarse.
- `defer`: descarga en paralelo, se ejecuta al terminar el parseo, mantiene el orden.
- `async`: descarga en paralelo, se ejecuta al descargarse, sin orden garantizado.
- `type="module"`: se comporta como `defer` por defecto.

Regla práctica para `defer` y `async`::`defer` para tu código que manipula el DOM; `async` para scripts independientes como analíticas.

¿Por qué antes se ponían los scripts al final del `<body>`?::Porque un script normal bloquea el parseo; al final se mostraba el contenido primero y el DOM ya estaba construido.

¿Para qué sirve `<meta property="og:image">`?::Es la imagen que aparece al compartir el enlace en redes (protocolo Open Graph).
<!--SR:!2026-11-29,1,230-->

¿Qué hace `<link rel="preconnect">`?::Abre por adelantado la conexión con otro dominio para cargar más rápido sus recursos.

## Reglas

¿HTML distingue mayúsculas en las etiquetas?::No; la convención es escribir todo en minúsculas.

Ejemplos de elementos vacíos (*void elements*)::`<br>`, `<img>`, `<input>`, `<meta>`, `<link>`; no llevan cierre.

¿Puede ir un `<div>` dentro de un `<p>`?::No. `<p>` solo acepta contenido de frase; el navegador cierra el `<p>` antes del `<div>` (bug clásico de hidratación en React).

¿Puede un `<a>` envolver una tarjeta completa?::Sí, `<a>` es transparente; lo que no puede contener es otro elemento interactivo (`<a>`, `<button>`, `<input>`).

¿Por qué no se deben repetir los `id`?::Rompen `getElementById`, `<label for>`, anclas `#id` y referencias ARIA.

¿Los comentarios HTML llegan al navegador?::Sí, cualquiera los ve con "Ver código fuente"; nunca pongas datos privados.

¿Qué hijos acepta un `<ul>`?::Solo `<li>` (y `<script>`/`<template>`).

Ruta `contacto.html` vs `/contacto.html`::La primera es relativa a la carpeta actual; la segunda es relativa a la raíz del sitio.

## Conceptos de entrevista

Pasos del *Critical Rendering Path*
?
1. HTML → DOM.
2. CSS → CSSOM (bloquea el renderizado).
3. DOM + CSSOM → árbol de renderizado.
4. Layout (reflow).
5. Paint y composite.

¿Qué es el DOM y por qué puede diferir del HTML escrito?::Es la representación en memoria, en árbol de objetos; difiere porque el navegador corrige errores y porque JavaScript lo modifica.

`id` vs `class`::`id` es único por documento; `class` es reutilizable y puede haber varias por elemento.

¿Cómo lee JavaScript los atributos `data-*`?::Con `elemento.dataset`.

Atajo de Emmet para generar la plantilla HTML5 en VS Code::Escribir `!` y pulsar Tab.
<!--SR:!2026-11-28,0,230-->
