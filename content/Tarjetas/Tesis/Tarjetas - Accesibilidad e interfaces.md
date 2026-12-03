---
tags: [tarjetas]
fuente: "[[Accesibilidad e interfaces, índice]]"
---
#flashcards/tesis/accesibilidad-ui

# Tarjetas: Accesibilidad e interfaces

Fuentes: [[Accesibilidad e interfaces, índice]] · [[Accesibilidad en Apple]] · [[Accesibilidad en Google]] · [[Tendencias de interfaz 2026]] · [[Interfaces de hogar inteligente, HomeView y Google Home]] · [[Accesibilidad y UI, recomendaciones para el prototipo]]

## Ideas generales

¿En qué ideas convergen Apple y Google en accesibilidad?::IA como intérprete del entorno, voz en lenguaje natural, ajustes del sistema que toda app respeta e interfaces que se adaptan a quién mira y desde qué distancia.

¿Por qué la accesibilidad no es un extra en una casa inteligente?::La usan niños, adultos mayores y personas con discapacidad, a menudo desde un panel fijo y a distancia.

## Apple

Ajustes de comodidad de Apple y su equivalente CSS
?
- Texto más grande → unidades `rem` y zoom
- Aumentar contraste → `prefers-contrast: more`
- Reducir transparencia → `prefers-reduced-transparency`
- Reducir movimiento → `prefers-reduced-motion`
- Modo oscuro → `prefers-color-scheme: dark`

¿Qué es Assistive Access?::Una versión simplificada del sistema de Apple para personas con discapacidad cognitiva.

¿Qué es Switch Control?::Control del dispositivo con interruptores externos (botón, soplido, movimiento de cabeza).

¿Qué son las Accessibility Nutrition Labels?::Desde iOS 26, fichas en la App Store que declaran las funciones de accesibilidad que admite cada app.

Criterio de Apple para declarar una función de accesibilidad::La app debe permitir completar todas las tareas habituales usando esa función.

¿Qué es Liquid Glass y su principal crítica?::El material translúcido de Apple (2025) que refracta el fondo; pierde legibilidad sobre fondos con detalle.

Lección de Liquid Glass para el diseño::Todo efecto visual llamativo necesita una versión sólida y quieta para quien la necesite.

## Google

¿Qué hace TalkBack con Gemini?::Describe imágenes y la pantalla completa, y responde preguntas sobre ellas.

¿Qué es Project Gameface?::Controlar el cursor y acciones del dispositivo con gestos faciales.

¿Qué es Look to Speak?::Elegir frases con la mirada para que el teléfono las diga; tiene un modo sin texto con símbolos.

¿Qué son los Action Blocks y por qué se parecen a una escena de hogar?::Widgets grandes que ejecutan una tarea completa con un toque, como "Buenas noches" o "Salir de casa".

Rasgo común de privacidad en la accesibilidad con IA::El procesamiento local: los datos no salen del dispositivo.

¿Cómo agrupa Google Home sus opciones de accesibilidad?::Por necesidad (visión, audición, interacción), no por función.

Beneficio y barrera de la casa inteligente para personas con discapacidad (Georgia Tech)::Beneficio: la voz como control alternativo. Barrera: la falta de integración entre dispositivos.

¿Por qué la voz nunca debe ser la única vía de control?::Porque excluye a personas con dificultades del habla.

¿Qué encontró Google al probar Material 3 Expressive con eye-tracking?::Acciones hasta 4 veces más rápidas y adultos mayores tan rápidos como jóvenes, gracias a botones más grandes.

¿Qué empeoró la usabilidad en las pruebas de Material 3 Expressive?::Quitar las etiquetas de texto de los iconos. Siempre icono **y** etiqueta.

## Tendencias

Liquid Glass vs. Material 3 Expressive
?
- Apple: vidrio translúcido, sobrio, transformación entre estados; riesgo de legibilidad.
- Google: superficies sólidas con color, lúdico, física de resortes; riesgo de exceso decorativo.

¿Qué es la cuadrícula bento y cuál es su condición?::Bloques de distintos tamaños; el tamaño debe comunicar importancia, si no es una pared de cajas iguales.

¿Qué son las interfaces ambientales o de un vistazo?::Información presente y visible sin abrir una app, como widgets y pantallas siempre encendidas.

¿Qué es la UI generativa o adaptativa?::La interfaz se arma según la tarea, el contexto o el usuario, en vez de pantallas fijas.

## Hogar inteligente

Rasgos de la interfaz de Apple HomeView::Pantalla cuadrada de 7", widgets, esferas de reloj, reconocimiento facial de hasta 6 personas e interfaz que cambia con la distancia.

¿Cómo protege HomeView el contenido personal en una pantalla compartida?::Solo lo muestra si reconoce el rostro y el iPhone de esa persona está cerca y desbloqueado recientemente.

¿Cómo se rediseñó Google Home para Gemini?::Tres pestañas, barra "Ask Home" como entrada principal y automatizaciones en lenguaje natural.

HomeView vs. Google Home: superficie principal::HomeView es un panel físico en casa; Google Home es una app en el teléfono.

## Prototipo

¿Qué ya respeta el prototipo en accesibilidad?::Reducción de movimiento, foco visible con teclado y etiquetas ARIA parciales.

¿Qué es lo que más le falta al prototipo?::Contraste alto, transparencia reducida, no depender solo del color y un modo de reposo legible de lejos.

Tamaño mínimo de objetivos táctiles::44 × 44 px (Apple) o 48 × 48 dp (Google); más grandes en un panel de pared.

Contraste AAA de texto::7:1.

¿Qué es el modo "vista de lejos"?::Tras unos segundos sin uso, mostrar solo hora, clima y alertas en tamaño grande.

¿Cómo simular `prefers-contrast` y otras media features sin cambiar el sistema?::Chrome DevTools → Rendering → Emulate CSS media feature.

¿Para qué sirve `aria-live` en el panel?::Para anunciar cambios de estado al lector de pantalla ("Luz del salón encendida").

Consistencia espacial en una interfaz adaptativa::Destacar mosaicos según la hora sin moverlos de lugar.
