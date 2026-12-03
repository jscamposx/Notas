---
tags: [tesis, investigacion, diseño, ui, hogar-inteligente, apple, google, homeview, google-home]
fecha: 2026-11-26
relacionado: "[[Accesibilidad e interfaces, índice]]"
---

# Interfaces de hogar inteligente: HomeView y Google Home

> [!abstract] Resumen
> Apple y Google llegan al hogar por caminos distintos. **Apple HomeView** (a la venta desde el 13 de noviembre de 2026) es un **panel físico**: pantalla cuadrada de 7", widgets, esferas de reloj, **reconocimiento facial de hasta 6 personas** y una interfaz que **cambia según la distancia** (MacRumors, 2026; Macworld, 2026). **Google Home** se rediseñó en torno a **Gemini**: solo tres pestañas, una barra "Ask Home" como entrada principal y automatizaciones descritas en lenguaje natural (Google, 2025). Las dos tratan la **voz como vía principal** y el tacto como secundaria.

## 1. Apple HomeView

### 1.1 Hardware
- Pantalla **Liquid Retina cuadrada de 7"** (1088 × 1088), sobre una base con altavoz o montada en la pared (MacRumors, 2026).
- No se venderá en la Unión Europea (TechCrunch, 2026).

### 1.2 Interfaz
| Rasgo | Descripción |
|---|---|
| **Widgets** | Galería de widgets, compatible con los del iPhone |
| **Esferas (Faces)** | Relojes elegibles al estilo watchOS que mantienen la información visible en reposo |
| **Personalización por rostro** | Hasta 6 miembros del hogar, cada uno con su pantalla de inicio, apps y widgets |
| **Sensible a la distancia** | Desde lejos, información simple y grande; al acercarse, más detalle (iDrop News, 2026) |
| **Voz primero** | Siri es la vía principal; el tacto queda para los widgets |

### 1.3 Privacidad en un dispositivo compartido
El contenido personal (Mensajes, Calendario) **solo aparece si se reconoce el rostro y además el iPhone o iPad de esa persona está cerca y se desbloqueó hace poco** (Macworld, 2026). Es una buena solución al problema de una pantalla que **comparte toda la familia**.

### 1.4 Accesibilidad
Un medio reporta que la ficha técnica lista **12 funciones**, entre ellas VoiceOver, Zoom, Voice Control, Switch Control, Live Speech y Live Captions. El contenido personal sigue dependiendo del iPhone cercano, también para quien usa VoiceOver o Switch Control.

> [!warning] Por verificar
> La lista de funciones de accesibilidad de HomeView viene de **un solo medio**. No pude consultar la ficha técnica de Apple. Confírmala antes de citarla en el documento final.

## 2. Google Home rediseñado para Gemini

Lanzado a finales de 2025 junto con *Gemini for Home* (Google, 2025; 9to5Google, 2025):

- **Tres pestañas:** Home, Activity y Automation. Desaparece la pestaña de dispositivos y ajustes (Android Authority, 2025).
- **"Ask Home":** barra en la parte superior de cada pantalla. Es un chat con Gemini y a la vez buscador de dispositivos y automatizaciones.
- **Automatizaciones en lenguaje natural:** escribes lo que quieres y Gemini crea la regla en segundos.
- **Rendimiento:** carga hasta un **70 % más rápida** en algunos Android y casi un **80 % menos de cierres inesperados**.
- **Unificación:** absorbe la app Nest (termostatos, cámaras, cerraduras). Responde a la barrera de la "falta de integración" (ver [[Accesibilidad en Google#3. Google Home y Nest]]).
- **Modelo de negocio:** algunas funciones requieren la suscripción *Google Home Premium*.

## 3. Comparación

```mermaid
flowchart TB
    subgraph Apple["Apple HomeView"]
        A1[Panel físico 7"] --> A2[Widgets + esferas]
        A2 --> A3[Rostro → perfil]
        A3 --> A4[Distancia → nivel de detalle]
        A4 --> A5[Siri]
    end
    subgraph Google["Google Home"]
        G1[App en el teléfono] --> G2[3 pestañas]
        G2 --> G3[Ask Home / Gemini]
        G3 --> G4[Automatización en lenguaje natural]
    end
```

| Aspecto | Apple HomeView | Google Home |
|---|---|---|
| Superficie principal | Panel físico en casa | App en el teléfono |
| Punto de entrada | Widgets y voz | Barra conversacional |
| Personalización | Por rostro y distancia | Por IA |
| Privacidad compartida | Rostro + iPhone cercano | Cuentas de la familia |
| Fortaleza | Se lee de un vistazo en reposo | Crear automatizaciones sin saber programar |

## 4. Lecciones para el prototipo

El prototipo es, como HomeView, un **panel de mosaicos**, así que estas ideas aplican directamente:

1. **Vista de lejos:** en reposo, solo hora, clima y estados importantes en tamaño grande.
2. **Perfiles familiares:** interfaz simplificada para niños o adultos mayores, en relación con [[Autonomía digital progresiva, Guía para la crianza]].
3. **Proteger lo personal en una pantalla compartida:** el control parental y los calendarios personales no deberían verse sin verificar a la persona.
4. **Un buscador o barra de órdenes** como en Ask Home: primero búsqueda de dispositivos y escenas, después lenguaje natural.
5. **Velocidad percibida:** que la respuesta al tocar sea inmediata.

Detalle en [[Accesibilidad y UI, recomendaciones para el prototipo]].

## Referencias

- 9to5Google. (2025, 1 de octubre). *Gemini for Home app launch*. https://9to5google.com/2025/10/01/gemini-for-home-app-launch/
- Android Authority. (2025). *Google Home app Gemini redesign: First look*. https://www.androidauthority.com/google-home-app-gemini-redesign-frist-look-3599245
- Google. (2025). *A new Google Home app, redesigned for Gemini*. The Keyword. https://blog.google/products/google-nest/google-home-app-gemini-redesign/
- iDrop News. (2026). *Hands-on with HomeView: A promising smart hub with a few Siri quirks*. https://www.idropnews.com/homeview/apple-homeview-first-look-siri-ai-features/271119/
- MacRumors. (2026). *Apple HomeView: Everything we know*. https://www.macrumors.com/guide/apple-smart-home-display/
- MacRumors. (2026, 18 de agosto). *Apple's home hub will have a widget gallery with iPhone widget support*. https://macrumors.com/2026/08/18/apple-home-hub-widget-gallery
- Macworld. (2026). *Apple's completely personal HomeView smart home hub is built for sharing*. https://www.macworld.com/article/3259547/apples-completely-personal-homeview-smart-home-hub-is-built-for-sharing.html
- TechCrunch. (2026, 13 de octubre). *Apple makes another push into the smart home market with HomeView*. https://techcrunch.com/2026/10/13/apple-makes-another-push-into-the-smart-home-market-with-homeview/

*Consultado el 26 de noviembre de 2026.*
