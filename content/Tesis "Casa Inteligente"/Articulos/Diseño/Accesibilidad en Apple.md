---
tags: [tesis, investigacion, diseño, accesibilidad, apple, ios, liquid-glass]
fecha: 2026-11-26
relacionado: "[[Accesibilidad e interfaces, índice]]"
---

# Accesibilidad en Apple

> [!abstract] Resumen
> El enfoque de Apple tiene dos capas. La primera son los **ajustes del sistema** (texto grande, más contraste, menos transparencia, menos movimiento, no depender del color), que el usuario configura una vez y que toda app debe respetar. La segunda, que es hacia donde va, es la **IA en el dispositivo como intérprete**: en mayo de 2026 Apple anunció funciones que describen imágenes, responden preguntas sobre lo que ve la cámara y entienden órdenes de voz en lenguaje natural (Apple, 2026). Desde iOS 26, además, obliga a las apps a **declarar públicamente** su accesibilidad en la App Store (Apple, s. f.-a).

## 1. Ajustes de comodidad del sistema

Son la base de todo. El usuario los activa en *Ajustes > Accesibilidad* y cada app debe adaptarse a ellos.

| Ajuste | Qué hace | Equivalente web (CSS) |
|---|---|---|
| **Dynamic Type / Texto más grande** | Escala el texto en todo el sistema | Unidades `rem` y zoom del navegador |
| **Aumentar contraste** | Añade bordes visibles a los botones y quita transparencias | `prefers-contrast: more` |
| **Reducir transparencia** | Vuelve sólidos los fondos de vidrio | `prefers-reduced-transparency` |
| **Reducir movimiento** | Elimina paralajes, refracciones y transiciones con zoom | `prefers-reduced-motion` |
| **Diferenciar sin color** | Añade formas o iconos donde el color era la única señal | Diseño (texto e iconos de estado) |
| **Modo oscuro** | Tema oscuro en todo el sistema | `prefers-color-scheme: dark` |

## 2. Tecnologías de apoyo

- **VoiceOver:** lector de pantalla controlado con gestos.
- **Voice Control:** control total del dispositivo por voz.
- **Switch Control:** control con uno o varios interruptores externos (botón, soplido, movimiento de la cabeza).
- **Live Speech:** escribes y el dispositivo lo dice en voz alta.
- **Live Captions:** subtítulos en tiempo real de cualquier audio.
- **Assistive Access:** una versión simplificada del sistema para personas con discapacidad cognitiva.

## 3. Hacia dónde va: anuncios de mayo de 2026

Apple presentó estas funciones el 19 de mayo de 2026 y llegarán a finales de año (Apple, 2026):

1. **Image Explorer (VoiceOver y Magnifier).** Apple Intelligence describe fotos, facturas escaneadas y otro contenido visual en todo el sistema.
2. **Live Recognition con el botón de acción.** Permite preguntar en voz alta sobre lo que ve la cámara.
3. **Voice Control en lenguaje natural.** Describes el control ("el botón azul de abajo") en lugar de recordar su nombre o número.
4. **Subtítulos generados en el dispositivo** para videos que no los traen, en iPhone, iPad, Mac, Apple TV y Vision Pro.
5. **Accessibility Reader** mejorado: lee artículos con varias columnas y tablas, y genera resúmenes.
6. **Vision Pro:** el seguimiento ocular puede manejar sillas de ruedas eléctricas compatibles. También llega *Vehicle Motion Cues* para reducir el mareo de los pasajeros.
7. **Audífonos *Made for iPhone*** con emparejamiento más fiable, y nuevas opciones de *Touch Accommodations*.

> [!warning] Disponibilidad
> Voice Control en lenguaje natural y los subtítulos generados estarán, al principio, **solo en inglés** y en algunos países (Apple, 2026). Para un usuario en México, en español, todavía no aplican.

## 4. Accessibility Nutrition Labels

Desde iOS 26, cada app de la App Store muestra una ficha con las funciones de accesibilidad que admite (Apple, s. f.-a; Apple, s. f.-b):

- VoiceOver
- Voice Control
- Texto más grande
- Interfaz oscura
- Diferenciar sin color
- Contraste suficiente
- Movimiento reducido
- Subtítulos y audiodescripción

> [!important] Criterio de Apple
> Para declarar una función, la app debe permitir completar **todas las tareas habituales** usando esa función. Si la etiqueta es engañosa, App Review puede pedir que se corrija (Apple, s. f.-a).

Esta ficha sirve como **lista de verificación** para el prototipo, aunque no se publique en la App Store.

## 5. Liquid Glass y la legibilidad

En 2025 Apple rediseñó sus sistemas con **Liquid Glass**, un material translúcido que refracta el contenido de detrás (Wikipedia, 2025). Recibió críticas por pérdida de legibilidad. Apple las atenúa con los ajustes del sistema:

- **Reducir transparencia** oscurece los fondos translúcidos, aunque no elimina todos (MacRumors, 2025).
- **Aumentar contraste** añade un contorno a cada botón. Combinado con el ajuste anterior, elimina casi por completo que el fondo se transparente (TidBITS, 2025).
- **Reducir movimiento** quita las refracciones que distorsionan lo que hay detrás del vidrio.

Apple pide a los desarrolladores probar sus apps con todos estos ajustes activados (Apple, s. f.-c). Aun así, usuarios en los foros oficiales señalan que no hay forma de desactivar el efecto por completo (Apple Developer Forums, 2025).

> [!tip] Lección para el diseño
> Todo efecto visual llamativo (vidrio, desenfoque, animación) necesita una **versión sólida y quieta** para quien la necesite.

## Referencias

- Apple. (2026, 19 de mayo). *Apple unveils new accessibility features and updates with Apple Intelligence*. Apple Newsroom. https://www.apple.com/newsroom/2026/05/apple-unveils-new-accessibility-features-and-updates-with-apple-intelligence/
- Apple. (s. f.-a). *Overview of Accessibility Nutrition Labels*. App Store Connect Help. https://developer.apple.com/help/app-store-connect/manage-app-accessibility/overview-of-accessibility-nutrition-labels
- Apple. (s. f.-b). *About the accessibility information shown for apps in the App Store*. Apple Support. https://support.apple.com/123073
- Apple. (s. f.-c). *Adopting Liquid Glass*. Apple Developer Documentation. https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass
- Apple. (s. f.-d). *Materials*. Human Interface Guidelines. https://developer.apple.com/design/human-interface-guidelines/materials
- Apple Developer Forums. (2025). *iOS 26 UI transparency causes readability and accessibility issues*. https://developer.apple.com/forums/thread/811219
- MacRumors. (2025). *iOS 26: How to reduce the transparency of the Liquid Glass effect*. https://www.macrumors.com/how-to/ios-reduce-transparency-liquid-glass-effect/
- TidBITS. (2025, 9 de octubre). *How to turn Liquid Glass into a solid interface*. https://tidbits.com/2025/10/09/how-to-turn-liquid-glass-into-a-solid-interface/
- Wikipedia. (2025). *Liquid Glass*. https://en.wikipedia.org/wiki/Liquid_Glass

*Consultado el 26 de noviembre de 2026.*
