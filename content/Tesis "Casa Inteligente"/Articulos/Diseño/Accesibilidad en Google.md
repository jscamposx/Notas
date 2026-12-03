---
tags: [tesis, investigacion, diseño, accesibilidad, google, android, gemini, google-home]
fecha: 2026-11-26
relacionado: "[[Accesibilidad e interfaces, índice]]"
---

# Accesibilidad en Google

> [!abstract] Resumen
> Google sigue dos líneas. La primera es **integrar Gemini en las herramientas de apoyo**: TalkBack describe la pantalla y responde preguntas, el dictado corrige con órdenes habladas y Guided Frame describe la escena de la cámara (Google, 2025a, 2025b). La segunda son **entradas alternativas y accesibilidad cognitiva**: controlar el teléfono con gestos de la cara (Gameface), con la mirada (Look to Speak) o con accesos grandes de un solo toque (Action Blocks) (Google, 2024). En el hogar, la **voz es la vía principal** y el mayor obstáculo es la **falta de integración** entre dispositivos (Georgia Tech, s. f.).

## 1. Gemini en las herramientas de apoyo

| Función                               | Qué hace                                                                                       |
| ------------------------------------- | ---------------------------------------------------------------------------------------------- |
| **TalkBack con Gemini**               | Describe imágenes y la pantalla completa, y responde preguntas sobre ellas                     |
| **Dictado con Gemini**                | Se activa con un doble toque con dos dedos. Corrige con órdenes como "cambia lunes por martes" |
| **Voice Access**                      | Control total por voz. Se puede iniciar diciendo "Hey Google"                                  |
| **Expressive Captions**               | Subtítulos en tiempo real que también indican la emoción y el tono de quien habla              |
| **Guided Frame (Pixel)**              | Guía por voz para hacer fotos. Con Gemini describe la escena completa, no solo "hay una cara"  |
| **Tema oscuro ampliado (Android 16)** | Oscurece también las apps que no tienen modo oscuro propio                                     |

*Fuentes: Google (2025a, 2025b).*

En 2026 la AFB reporta además un **mapa de teclado ampliado** para teclados físicos, con más atajos y un modo de navegación dedicado para la web, y mejoras en Zoom y Magnifier (AFB, 2026).

> [!warning] Vacío de información
> No encontré un anuncio propio de Google para el Día Mundial de Concienciación sobre la Accesibilidad de 2026. Lo más reciente son las novedades de diciembre de 2025 y el resumen de la AFB de primavera de 2026.

## 2. Entradas alternativas y accesibilidad cognitiva

### 2.1 Project Gameface
Controla el cursor y las acciones del dispositivo con **gestos faciales**: por ejemplo, abrir un poco la boca hace una acción y abrirla más, otra. Usa la API de accesibilidad de Android para saber qué acciones ofrecer (Google Developers, 2024).

### 2.2 Look to Speak
La persona elige frases **con la mirada** y el teléfono las dice en voz alta. En 2024 sumó un **modo sin texto** con emojis, símbolos y fotos, pensado para personas con diferencias cognitivas, dificultades de lectoescritura o barreras de idioma (Google, 2024).

### 2.3 Action Blocks
Son **widgets grandes y personalizables** en la pantalla de inicio que ejecutan una tarea completa con **un solo toque**, como llamar a alguien o encender las luces. Google se asoció con Tobii para usar sus símbolos pictográficos (Google, s. f.-a).

> [!tip] Relación con el prototipo
> Action Blocks es casi lo mismo que una **escena** de hogar inteligente ("Buenas noches", "Salir de casa"). Un botón grande con pictograma sirve a niños, adultos mayores y personas con discapacidad cognitiva.

### 2.4 Privacidad
Google destaca que Gameface y Look to Speak **procesan todo en el teléfono** y los datos no salen del dispositivo (Google, 2024). Lo mismo hace Apple con sus subtítulos generados, así que el **procesamiento local** es un rasgo común de la accesibilidad con IA.

## 3. Google Home y Nest

La guía de accesibilidad de Google Home agrupa las opciones **por necesidad**, no por función (Google, s. f.-b):

1. **Visión:** de baja visión a ceguera (lectura de pantalla, ampliación, contraste).
2. **Audición:** subtítulos y alertas visuales.
3. **Interacción:** necesidades cognitivas y de movilidad.

El asistente funciona con **más de 50 000 dispositivos**, por lo que la voz es la vía principal de control para personas con movilidad reducida (Google, s. f.-b).

### Evidencia de investigación
Un estudio de Georgia Tech con usuarios con discapacidad encontró (Georgia Tech, s. f.):

- **Beneficio clave:** la voz como forma alternativa de control.
- **Barrera principal:** la **falta de integración** percibida entre dispositivos y apps.

TechCrunch (2017) advertía ya que la voz también excluye a quien tiene **dificultades del habla**, así que nunca debe ser la *única* vía de control.

## 4. Investigación sobre Material 3 Expressive

Google probó su nuevo lenguaje visual con *eye-tracking* en 10 apps (Google Design, 2025):

- Las **personas mayores encontraron los elementos clave tan rápido como las jóvenes**, cuando normalmente tardan más. Google lo atribuye a los **botones más grandes**.
- Algunas acciones se localizaron **hasta 4 veces más rápido**.
- **Límites:** quitar las etiquetas de texto de los iconos **empeoró** la usabilidad, y en un caso la interfaz parecía "moderna y emocionante" pero puntuó más bajo en usabilidad.

> [!important] Conclusión aplicable
> El tamaño y la jerarquía ayudan a todas las edades, pero los **iconos sin texto perjudican**. Siempre icono **y** etiqueta.

Más detalle de este lenguaje visual en [[Tendencias de interfaz 2026]].

## Referencias

- American Foundation for the Blind. (2026). *Google Android updates*. AccessWorld, primavera de 2026. https://afb.org/aw/spring2026/google-android-updates
- Georgia Tech. (s. f.). *Smart home technology and people with disabilities* [Publicación]. Institute for People and Technology. https://iac.gatech.edu/publications/pubFile/6130
- Google. (2024, 16 de mayo). *8 new accessibility updates across Lookout, Google Maps and more*. The Keyword. https://blog.google/outreach-initiatives/accessibility/ai-accessibility-update-gaad-2024/
- Google. (2025a, mayo). *New AI and accessibility updates across Android, Chrome and more*. The Keyword. https://blog.google/outreach-initiatives/accessibility/android-gemini-ai-gaad-2025/
- Google. (2025b, diciembre). *7 ways we're making Android more accessible*. The Keyword. https://blog.google/products/android/accessibility-update-expanded-dark-theme-gemini-talkback/
- Google. (s. f.-a). *Get started with mobility & dexterity resources*. Google Accessibility Help. https://support.google.com/accessibility/answer/15527540
- Google. (s. f.-b). *Google smart speakers and displays accessibility overview*. Google Home Help. https://support.google.com/googlehome/answer/9286728?hl=en
- Google Design. (2025). *Better, easier, emotional UX: Expressive Material Design research*. https://design.google/library/expressive-material-design-google-research
- Google Developers. (2024). *Project Gameface launches on Android*. https://developers.googleblog.com/en/project-gameface-launches-on-android/
- TechCrunch. (2017, 31 de mayo). *The pleasure and the pain of the accessible smart home*. https://techcrunch.com/2017/05/31/the-pleasure-and-the-pain-of-the-accessible-smart-home

*Consultado el 26 de noviembre de 2026.*
