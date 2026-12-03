---
tags: [tesis, diseño, accesibilidad, ui, prototipo, frontend, checklist]
fecha: 2026-11-26
relacionado: "[[Diseño]]"
---

# Accesibilidad y UI: recomendaciones para el prototipo

> [!abstract] Resumen
> Esta nota aplica la investigación de la serie ([[Accesibilidad e interfaces, índice]]) al frontend del prototipo (React + Tailwind). El prototipo **ya respeta** la reducción de movimiento, tiene un foco visible al navegar con teclado y usa etiquetas ARIA en clima y ventiladores. Lo que más falta es **respetar el contraste alto y la transparencia reducida**, **no depender solo del color** para los estados y un **modo de reposo legible desde lejos**.

## 1. Estado actual

| Aspecto | Estado | Dónde |
|---|---|---|
| Reducir movimiento | ✅ Hecho | `styles/animations.css` (`prefers-reduced-motion`) |
| Foco visible con teclado | ✅ Hecho | `styles/global.css`, `Tile.jsx`, `BigSlider.jsx` |
| Etiquetas ARIA | 🟡 Parcial | Clima (`aria-live`), ventilador (`aria-pressed`), sliders (`aria-label`) |
| Contraste alto | ❌ Falta | `prefers-contrast` |
| Transparencia reducida | ❌ Falta | `prefers-reduced-transparency` |
| Tema oscuro del sistema | ❌ Falta | `prefers-color-scheme` |
| Estados sin depender del color | ❓ Por revisar | Luces, ventiladores, control parental |

## 2. Lista de verificación

### Prioridad alta
- [ ] **Contraste alto:** con `prefers-contrast: more`, bordes sólidos en los mosaicos y texto con contraste AAA (7:1). *Inspiración: Aumentar contraste de Apple.*
- [ ] **Transparencia reducida:** todo fondo translúcido o con `backdrop-filter` necesita una alternativa sólida. *Lección de Liquid Glass.*
- [ ] **No solo color:** cada estado (encendido/apagado, bloqueado/permitido) se muestra también con texto o icono. Ejemplo: "Encendida · 70 %". *Diferenciar sin color de Apple.*
- [ ] **Icono + etiqueta siempre.** *Hallazgo de Material 3 Expressive: quitar texto empeora la usabilidad.*
- [ ] **Objetivos táctiles grandes:** al menos 44 × 44 px (Apple) o 48 × 48 dp (Google). En un panel de pared, más grandes.
- [ ] **Texto escalable:** unidades `rem` y comprobar el diseño con el zoom al 200 %.

### Prioridad media
- [ ] **Modo "vista de lejos":** tras unos segundos sin uso, solo hora, clima y alertas en tamaño grande. *HomeView.*
- [ ] **Escenas de un toque** ("Buenas noches", "Salir de casa") con iconos grandes. *Action Blocks.*
- [ ] **Anunciar cambios de estado** con `aria-live` en luces y multimedia ("Luz del salón encendida").
- [ ] **Tema oscuro** que siga `prefers-color-scheme`, útil de noche en el panel. Ya está como idea en [[Diseño]].
- [ ] **Jerarquía bento real:** el mosaico más usado es el más grande.
- [ ] **Acción principal destacada** en cada vista (apagar todo, modo eco). *Material 3 Expressive.*
- [ ] **Consistencia espacial:** si la interfaz se adapta a la hora, que destaque mosaicos **sin moverlos de lugar**.

### Exploración futura
- [ ] **Control por voz** con la Web Speech API y órdenes en lenguaje natural.
- [ ] **Perfiles familiares** (niño, adulto mayor) con interfaz simplificada. Relación con [[Autonomía digital progresiva, Guía para la crianza]].
- [ ] **Proteger lo personal en la pantalla compartida** (calendario, control parental) con PIN o verificación.
- [ ] **Barra de búsqueda u órdenes** de dispositivos y escenas, al estilo Ask Home.
- [ ] **Ficha de accesibilidad propia**, al estilo de las Nutrition Labels, para documentar en la tesis qué cumple el prototipo.

## 3. Ejemplo de implementación (CSS)

```css
@media (prefers-contrast: more) {
  :root {
    --tile-border: 2px solid currentColor;
  }
}

@media (prefers-reduced-transparency: reduce) {
  .glass {
    backdrop-filter: none;
    background: var(--surface-solid);
  }
}
```

> [!tip] Cómo probarlo
> En Chrome DevTools: *Rendering → Emulate CSS media feature* permite simular `prefers-contrast`, `prefers-reduced-motion`, `prefers-reduced-transparency` y `prefers-color-scheme` sin cambiar el sistema.

## 4. Matriz de criterios por tipo de usuario

| Usuario | Necesidad principal | Recomendación que lo cubre |
|---|---|---|
| Adulto mayor | Ver y acertar al tocar | Texto escalable, objetivos grandes, icono + etiqueta |
| Niño | Simplicidad, límites | Escenas de un toque, perfiles, proteger lo personal |
| Baja visión | Contraste y tamaño | Contraste alto, vista de lejos, tema oscuro |
| Ceguera | Lector de pantalla | ARIA, `aria-live`, orden lógico |
| Daltonismo | Distinguir estados | No solo color |
| Movilidad reducida | Control sin tacto | Voz, navegación por teclado o interruptor |
| Sensibilidad al movimiento | Evitar mareo | Reducir movimiento (ya hecho) |
| Discapacidad cognitiva | Pocas opciones claras | Escenas con pictogramas, consistencia espacial |
