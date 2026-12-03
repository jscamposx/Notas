---
tags: [tesis, investigacion, diseño, ui, tendencias, liquid-glass, material-design]
fecha: 2026-11-26
relacionado: "[[Accesibilidad e interfaces, índice]]"
---

# Tendencias de interfaz 2026

> [!abstract] Resumen
> Los dos grandes lenguajes visuales del momento son **Liquid Glass** (Apple), con vidrio translúcido, controles flotantes y transiciones que se transforman, y **Material 3 Expressive** (Google), con formas variadas, color con carga emocional y movimiento con física de resortes, respaldado por estudios de usabilidad. En el resto del sector dominan la **cuadrícula bento**, las interfaces **de un vistazo y ambientales**, la **UI generativa o adaptativa** y una **vuelta a la estructura** como reacción a la estética genérica de la IA.

## 1. Apple: Liquid Glass (2025)

- **Capa de controles de vidrio** (barras, botones, menús) que flota sobre el contenido. El contenido manda y los controles se apartan (Apple, s. f.-a).
- **Transformación (*morphing*):** los elementos cambian de forma entre estados en lugar de aparecer y desaparecer.
- **Se adapta** a los ajustes de reducir transparencia, aumentar contraste y reducir movimiento (Apple, s. f.-b).
- **Crítica:** pierde legibilidad sobre fondos con mucho detalle. Ver [[Accesibilidad en Apple#5. Liquid Glass y la legibilidad]].

## 2. Google: Material 3 Expressive (2025)

| Elemento | Qué cambia |
|---|---|
| **Formas** | Una biblioteca de formas (círculo, píldora, "cookie", estrella suave) que se transforman al interactuar |
| **Movimiento** | Física de resortes en lugar de curvas de aceleración fijas |
| **Color** | Paletas con más contraste y carga emocional |
| **Tipografía** | Más peso y tamaño para marcar jerarquía |
| **Contenedores** | Agrupan la información relacionada |
| **Jerarquía** | La acción principal es claramente más grande y con más color |

**Lo que midió Google** (Google Design, 2025):
- Acciones clave localizadas **hasta 4 veces más rápido**.
- **Sin diferencia de edad**: las personas mayores encontraron los elementos tan rápido como las jóvenes.
- Preferencia especialmente marcada en el grupo de **18 a 24 años**.
- **Riesgo:** romper patrones conocidos o quitar etiquetas empeora la usabilidad. Google recomienda hacer pruebas con usuarios para comprobar que el diseño "no se pasó" (Android Developers, s. f.).

## 3. Comparación

| Aspecto | Apple | Google |
|---|---|---|
| Material | Vidrio translúcido | Superficies sólidas con color tonal |
| Tono | Sobrio y fluido | Lúdico y emocional |
| Movimiento | Transformación entre estados | Resortes |
| Respaldo | Ajustes de accesibilidad del sistema | Estudios de usabilidad publicados |
| Riesgo principal | Legibilidad | Exceso decorativo |

## 4. Tendencias del sector

> [!note] Calidad de las fuentes
> Casi todas las fuentes de esta sección son blogs de agencias y herramientas de diseño. Sirven como **señal de dirección**, no como evidencia.

1. **Cuadrícula bento.** Bloques de distintos tamaños, como una lonchera japonesa. Ya aparece en sistemas operativos, consolas y visores de realidad virtual. **Condición:** el tamaño debe comunicar importancia; si no, se vuelve una pared de cajas iguales (daisyUI, 2026).
2. **Interfaces de un vistazo y ambientales.** La información está presente y visible sin abrir una app, como los widgets y las pantallas siempre encendidas (ABP, 2026).
3. **UI generativa o adaptativa.** La interfaz se arma según la tarea, el contexto o la experiencia del usuario, en lugar de elegir entre pantallas fijas. Ejemplos: la UI generativa de Gemini y el modo IA de Google Search (uxdesign.cc, 2026).
4. **Agentes con puntos de confirmación.** La IA propone una acción y la persona la confirma antes de ejecutarla.
5. **Vuelta a la estructura.** Como reacción a la "uniformidad" del diseño hecho con IA, se regresa a cuadrículas claras y decisiones deliberadas.

## 5. Qué significa para el prototipo

- El hub del prototipo **ya usa una cuadrícula bento**. Falta que el tamaño de cada mosaico refleje su importancia o su frecuencia de uso.
- Conviene un **modo ambiental** que se lea de un vistazo cuando nadie toca el panel. Ver [[Interfaces de hogar inteligente, HomeView y Google Home]].
- Movimiento sí, pero **con propósito y siempre desactivable**.
- Detalle completo en [[Accesibilidad y UI, recomendaciones para el prototipo]].

## Referencias

- ABP. (2026). *UI & UX trends that will shape 2026*. https://abp.io/community/articles/ui-ux-trends-that-will-shape-2026-bx4c2kow
- Android Developers. (s. f.). *Benefits of expressive design*. https://developer.android.com/design/ui/wear/guides/get-started/benefits
- Apple. (s. f.-a). *Materials*. Human Interface Guidelines. https://developer.apple.com/design/human-interface-guidelines/materials
- Apple. (s. f.-b). *Adopting Liquid Glass*. Apple Developer Documentation. https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass
- daisyUI. (2026). *18 UI design trends for 2026*. https://trends.daisyui.com/ui-design-trends-2026/
- Dezeen. (2025, 28 de mayo). *Google ushers in age of "expressive" interfaces with Material Design update*. https://dezeen.com/2025/05/28/google-ushers-in-age-of-expressive-interfaces-with-material-design-update/
- Google Design. (2025). *Better, easier, emotional UX: Expressive Material Design research*. https://design.google/library/expressive-material-design-google-research
- uxdesign.cc. (2026). *The most popular experience design trends of 2026*. https://uxdesign.cc/the-most-popular-experience-design-trends-of-2026-3ca85c8a3e3d
- Wikipedia. (2025). *Liquid Glass*. https://en.wikipedia.org/wiki/Liquid_Glass

*Consultado el 26 de noviembre de 2026.*
