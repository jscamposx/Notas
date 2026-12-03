---
tags: [hogar, investigacion, home-theater, audio, dolby-atmos, acustica]
creado: 2026-11-28
tipo: articulo-de-investigacion
---
	
# Sonido de cine en casa: cómo instalar un home theater en una sala o cuarto

> [!question] Pregunta
> ¿Qué sistema de sonido usan los cines, qué se necesita para tener la mejor experiencia auditiva en casa y dónde va cada bocina en una sala o un cuarto?

> [!abstract] Resumen
> Los cines modernos usan **sonido basado en objetos** (Dolby Atmos, DTS:X): además de las bocinas que rodean al público, tienen bocinas en el **techo**, y cada sonido se ubica en un punto del espacio 3D. En casa se reproduce lo mismo a menor escala con una configuración como **7.1.4** o **5.1.4**. La calidad final depende, en este orden, de **colocar bien las bocinas** (ángulos respecto al asiento) [^dolby-guia] [^itu775], de **controlar los graves y la acústica del cuarto** [^harman-subs] [^toole] y de **calibrar el sistema** [^dolby-setup]. Las bocinas caras ayudan menos de lo que parece si estas tres cosas están mal.

---

## 1. Qué usan los cines

| Elemento | Qué es | Por qué importa |
|---|---|---|
| **Dolby Atmos / DTS:X** | Formatos *basados en objetos*: el sonido no se manda a un canal fijo, sino a una posición en el espacio, y el procesador decide qué bocinas lo reproducen. | Añade la dimensión vertical. Un helicóptero puede pasar *por encima* de ti [^dolby-guia]. |
| **Bocinas tras la pantalla** | La pantalla es acústicamente transparente (microperforada) y las bocinas izquierda, central y derecha van detrás. | La voz sale del lugar donde está el actor. |
| **Surrounds en paredes y techo** | Filas de bocinas en los costados, al fondo y en el techo. | Envuelven al público y dan precisión a los movimientos. |
| **Varios subwoofers** | Los graves se reparten entre varias fuentes. | Los graves suenan parejos en todos los asientos [^harman-subs]. |
| **Tratamiento acústico y calibración** | Paredes absorbentes y ecualización de cada canal según la sala. Es lo que certifica THX. | Sin ecos ni retumbes, y la mezcla suena como la pensó el director. |

### Origen de la norma
La disposición clásica 5.1 está definida en la recomendación **ITU-R BS.775**, en su versión vigente BS.775-4 de 2022. Coloca el canal central a 0°, el izquierdo y el derecho a ±30° y los surrounds entre 100° y 120° [^itu775] [^itu2159]. El propio ITU reconoce que esta norma deja todas las bocinas a la altura del oído y limita la espacialidad al plano horizontal. Por eso surgieron los sistemas con bocinas en altura, como Atmos y el 22.2 [^itu2159].

---

## 2. Cómo leer la nomenclatura

`7.1.4` = **7** bocinas a la altura del oído · **1** subwoofer · **4** bocinas de techo.

| Configuración | Ideal para |
|---|---|
| **5.1.2** | Cuarto chico (menos de 12 m²) o primer sistema. |
| **5.1.4** | Cuarto mediano en el que no caben las traseras. |
| **7.1.4** | Sala o cuarto de 12 a 25 m². Es el "punto dulce" doméstico. |
| **7.2.4 / 9.2.6** | Salas grandes o cine dedicado con varias filas. |

Dolby publica guías de colocación para cada configuración: 5.1.2, 5.1.4, 7.1.2, 7.1.4, 9.1.6 y otras [^dolby-setup] [^dolby-714].

---

## 3. Dónde va cada bocina (7.1.4)

Todos los ángulos se miden **desde el asiento principal**, con 0° apuntando a la pantalla.

```
                    ┌──────── PANTALLA ────────┐
            ┌───────────────────────────────────────┐
            │      L           C           R    SUB │
            │                                       │
            │     TFL  (techo)            TFR       │
            │                                       │
            │ SL        [ ASIENTO PRINCIPAL ]     SR│
            │                                       │
            │     TRL  (techo)            TRR       │
            │          RL              RR           │
            └───────────────────────────────────────┘
```

| Bocina | Ángulo horizontal | Altura | Notas |
|---|---|---|---|
| **C** (central) | 0° | Lo más cerca posible del oído, justo arriba o abajo de la pantalla | Da casi todo el diálogo; es **la bocina más importante**. Apúntala a la cabeza del espectador. |
| **L / R** (frontales) | 22°–30° | Tweeter a la altura del oído sentado, ≈ 1.2 m (3.9 ft) [^dolby-setup] | Gíralas hacia el asiento (*toe-in*). El ángulo exacto depende de la bocina y del cuarto [^dolby-setup]. |
| **SL / SR** (laterales) | 90°–110° | Altura del oído o un poco más arriba | La ITU usa 100°–120° para el 5.1. En 7.1, Dolby las acerca a 90°–110° [^dolby-guia] [^itu2159]. |
| **RL / RR** (traseras) | 135°–150° | Igual que las laterales | Solo en 7.x. Si el sillón está pegado a la pared trasera, mejor usa 5.x. |
| **TFL / TFR** (techo frontal) | Alineadas con L/R | 30°–55° de elevación, delante del asiento | Mejor si se empotran en el techo [^dolby-guia]. |
| **TRL / TRR** (techo trasero) | Alineadas con L/R | 125°–150°, detrás del asiento | Van en espejo de las frontales [^dolby-guia]. |
| **Subwoofer** | Casi cualquier lugar | En el piso | Los graves no son direccionales; Dolby recomienda probar varias ubicaciones [^dolby-setup]. Ver §4. |

> [!tip] Si no puedes perforar el techo
> Las bocinas *Dolby Atmos enabled* van encima de L/R y rebotan el sonido en el techo. Funcionan con techos planos y de altura normal, pero no igualan a las bocinas empotradas [^dolby-guia].

---

## 4. Graves: el problema real de los cuartos

En un cuarto pequeño, las **ondas estacionarias** (modos de la sala) crean puntos donde los graves retumban y otros donde casi desaparecen. Esto depende de las medidas del cuarto, no de la calidad del subwoofer [^toole].

- **Varios subwoofers.** La investigación de Harman (Welti y Devantier, con base en Toole) muestra que el objetivo es que la respuesta en graves *varíe poco de un asiento a otro*. La herramienta más efectiva para lograrlo es el **número y la posición de los subwoofers** [^harman-subs]. Dos subwoofers, por ejemplo al centro de las paredes delantera y trasera, ya son una gran mejora.
- **"Sub crawl".** Pon el subwoofer en tu asiento, gatea por el perímetro del cuarto y colócalo donde los graves suenen más parejos.
- **Posición del asiento.** No te sientes en el centro exacto del cuarto (ahí se cancelan modos) ni pegado a la pared. La "regla del 38 %" (sentarse a 38 % del largo desde una pared) es un buen **punto de partida**, pero viene de foros, no de un estudio formal: hay que verificarla midiendo [^38-regla].

---

## 5. Acústica del cuarto

1. **Primeras reflexiones.** Una persona se sienta en el asiento y otra desliza un espejo por las paredes laterales. Donde se vea una bocina, va un panel absorbente [^toole].
2. **Trampas de graves en las esquinas,** que es donde se acumulan los modos.
3. **Superficies.** Alfombra al frente del sillón, cortinas gruesas sobre ventanas y difusores en la pared trasera.
4. **Forma.** Evita los cuartos cuadrados y las medidas que sean múltiplos entre sí (por ejemplo 3 × 3 m o 3 × 6 m), porque los modos se suman.

---

## 6. Pantalla y distancia

THX recomienda que la pantalla ocupe **unos 40° de tu campo de visión horizontal** [^thx-wiki] [^kaleidescape]. Para pantallas 16:9:

$$\text{distancia} \approx \frac{\text{diagonal}}{0.84}$$

Ejemplo: una pantalla de 65″ queda a unos 77″, es decir, **≈ 1.96 m** [^soundvision].

---

## 7. Equipo necesario

- **Receptor AV (AVR) compatible con Atmos/DTS:X.** Para 7.1.4 necesita 11 canales de amplificación, o 9 canales más un amplificador externo.
- **Calibración automática de sala:** Dirac Live, Audyssey MultEQ XT32 o YPAO. Dolby la recomienda para obtener el mejor resultado [^dolby-setup].
- **Bocinas frontales de la misma marca y línea (L, C, R)** para que el timbre no cambie cuando el sonido cruza la pantalla.
- **Cableado:** calibre 14–16 AWG. Si vas a remodelar, deja tubería en paredes y techo antes de cerrarlos.

---

## 8. Checklist de instalación

- [ ] Medir el cuarto (largo, ancho, alto) y marcar puertas y ventanas.
- [ ] Definir el asiento principal (≈ 38 % del largo como punto de partida).
- [ ] Marcar con cinta los ángulos de L/R (22°–30°), laterales (90°–110°) y traseras (135°–150°).
- [ ] Ubicar las bocinas de techo (30°–55° delante y 125°–150° detrás).
- [ ] Hacer el sub crawl y fijar la posición del subwoofer (o de los dos).
- [ ] Tratar las primeras reflexiones y las esquinas.
- [ ] Correr la calibración del AVR con el micrófono en el asiento principal.
- [ ] Probar con escenas de demostración de Atmos y ajustar a oído.

---

## Relacionado
- [[Hoja de ruta InnovaTec]] (tesis "Casa Inteligente"): posible integración del home theater con escenas de la casa (luces, TV, cortinas).
- [[Control de television]]

---

## Referencias

[^dolby-guia]: Dolby Laboratories. (2018). *Dolby Atmos Home Theater Installation Guidelines*. https://displaydaily.com/wp-content/uploads/2014/10/dolby-atmos-home-theater-installation-guidelines.pdf (copia alterna: https://www.arcam.co.uk/ugc/tor/AV40/Dolby%20Atmos%20Installation%20Guide/Dolby-Atmos-Home-Theater-Installation-Guidelines.pdf)

[^dolby-setup]: Dolby Laboratories. (s. f.). *Dolby Atmos speaker setup*. https://www.dolby.com/about/support/guide/dolby-atmos-speaker-setup

[^dolby-714]: Dolby Laboratories. (s. f.). *7.1.4 in-wall speaker setup guide*. https://dolby.com/us/en/guide/speaker-setup-guides/7.1.4-in-wall-speaker-setup-guide.html

[^itu775]: International Telecommunication Union. (2022). *Recommendation ITU-R BS.775-4: Multichannel stereophonic sound system with and without accompanying picture*. https://www.itu.int/dms_pubrec/itu-r/rec/bs/R-REC-BS.775-4-202212-I!!PDF-E.pdf

[^itu2159]: International Telecommunication Union. (2012). *Report ITU-R BS.2159-4: Multichannel sound technology in home and broadcasting applications*. https://www.itu.int/dms_pub/itu-r/opb/rep/R-REP-BS.2159-4-2012-PDF-E.pdf

[^harman-subs]: Welti, T., & Devantier, A. (s. f.). *Low-Frequency Optimization Using Multiple Subwoofers*. Harman International. https://www.harman.com/Documents/multsubs.pdf

[^toole]: Toole, F. E. (2018). *Sound Reproduction: The Acoustics and Psychoacoustics of Loudspeakers and Rooms* (3.ª ed.). Routledge. Resumen relacionado: Harman, *Loudspeakers and Rooms for Sound Reproduction, Part 3*. https://harman.com/Documents/LoudspeakersandRoomsPt3.pdf

[^38-regla]: Audioholics Forums. (s. f.). *The 38% rule* [discusión]. https://forums.audioholics.com/forums/threads/the-38-rule.15211/latest (fuente informal; véase también Audioholics, *Optimum locations for subwoofers in rectangular rooms*: https://www.audioholics.com/room-acoustics/optimum-locations-for-subwoofers-in-rectangular-rooms)

[^thx-wiki]: Wikipedia. (s. f.). *Optimum HDTV viewing distance*. https://en.wikipedia.org/wiki/Optimum_HDTV_viewing_distance

[^kaleidescape]: Kaleidescape. (s. f.). *Home theater guide: Screen size*. https://www.kaleidescape.com/home-theater-guide/screen-size/

[^soundvision]: Sound & Vision. (s. f.). *What's your viewing distance?* https://www.soundandvision.com/content/what-your-viewing-distance
