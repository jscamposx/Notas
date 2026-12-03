---
tags: [tarjetas, indice]
creado: 2026-11-28
---

# Cómo repasar con tarjetas

Las tarjetas de esta carpeta usan el plugin **Spaced Repetition** (de Stephen Mwangi). El plugin aplica **repetición espaciada**: te pregunta más seguido lo que olvidas y espacia lo que ya dominas.

## Instalar el plugin (una sola vez)

1. *Ajustes → Complementos de la comunidad* (*Community plugins*).
2. Desactiva el **modo restringido** si está activo.
3. *Explorar* → busca **Spaced Repetition** → *Instalar* → *Activar*.

## Repasar

- Abre la paleta de comandos (`Ctrl + P`) y elige **Spaced Repetition: Review flashcards from all notes**. También puedes usar el icono de tarjetas de la barra lateral izquierda.
- Aparecen los mazos según la etiqueta (`#flashcards/topics/...`, `#flashcards/tesis/...`). Puedes repasar todo junto o un mazo a la vez.
- Después de ver la respuesta califica con **Fácil**, **Bien** o **Difícil**. El plugin programa la próxima revisión.
- El plugin guarda la programación como un comentario `<!--SR:...-->` debajo de cada tarjeta. Es normal: no lo borres.

> [!tip] Hábito sugerido
> De 10 a 15 minutos al día. Al principio, mete solo uno o dos mazos nuevos por semana para no acumular demasiadas revisiones.

## Formato de las tarjetas

| Tipo | Cómo se escribe |
|---|---|
| Una línea | `Pregunta::Respuesta` |
| Varias líneas | La pregunta, una línea con solo `?` y debajo la respuesta (sin líneas en blanco dentro) |
| Completar huecos | Texto con la parte oculta entre `==resaltado==` |

Para crear tarjetas en cualquier nota nueva, agrega la etiqueta `#flashcards/<tema>` y escribe con este formato.

## Mazos

| Área | Mazo | Nota de origen |
|---|---|---|
| Topics | [[Tarjetas - El perdón]] | [[El perdón - psicología y Biblia]] |
| Topics | [[Tarjetas - Modelo REACH]] | [[Modelo REACH del perdón]] |
| Topics | [[Tarjetas - Lecturas psicológicas de la Biblia]] | [[Lecturas psicológicas de la Biblia]] |
| Topics | [[Tarjetas - Psicología digital]] | [[Psicología digital - apps e IA]] |
| Topics | [[Tarjetas - Datos de salud mental]] | [[Datos de salud mental - negocio y ciencia]] |
| FullStack | [[Tarjetas - Estructura HTML]] | [[Estructura HTML - Cuestionario]] |
| FullStack | [[Tarjetas - Semántica HTML]] | [[Semántica HTML - Cuestionario]] |
| IA | [[Tarjetas - Inteligencia]] | [[Inteligencia]] |
| Tesis | [[Tarjetas - Planteamiento y hoja de ruta]] | [[Planteamiento del problema]], [[Hoja de ruta InnovaTec]] |
| Tesis | [[Tarjetas - Gastos del hogar en Durango]] | [[Gastos Mensuales De Vivienda en Durango]] y sus 5 notas |
| Tesis | [[Tarjetas - De la casa a la empresa]] | [[De la casa a la empresa]] y las notas de Empresa |
| Tesis | [[Tarjetas - Control parental]] | [[Control parental a nivel de red en el hogar]], [[Autonomía digital progresiva, Guía para la crianza]] |
| Tesis | [[Tarjetas - Accesibilidad e interfaces]] | Serie de [[Accesibilidad e interfaces, índice]] |
| Tesis | [[Tarjetas - Ofuscación de código]] | [[Ofuscación de código]] |
| Tesis | [[Tarjetas - Seguridad y módulos]] | [[Ideas pendientes - Seguridad y módulos]] |
| Tesis | [[Tarjetas - Base de datos]] | [[Base de Datos]] |
| Tesis | [[Tarjetas - Home theater]] | [[Sonido de cine en casa - home theater]] |

*Sin mazo:* Alarmas de turnos, Notas, Programa de estudios, Diseño y Control de television, porque son notas personales, vacías o solo de imágenes.
