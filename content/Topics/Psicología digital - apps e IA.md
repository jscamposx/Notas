---
tags: [topics, psicologia, ia, apps, salud-mental, llm]
creado: 2026-11-26
---

# Psicología digital: apps e IA

> [!question] Preguntas
> ¿Qué aplicaciones digitales funcionan como "psicología"? ¿En qué teorías se basan? ¿Cómo se entrenan sus modelos?

> [!info] En una línea
> Casi todas se basan en la **Terapia Cognitivo-Conductual (TCC)** porque es la terapia más estructurada y fácil de convertir en ejercicios. Las primeras funcionaban con **guiones escritos por expertos**; las nuevas usan **modelos de lenguaje** ajustados con diálogos terapéuticos. Funcionan, pero con efecto **pequeño**, y las de IA generativa aún tienen riesgos serios. Relacionado: [[Modelo REACH del perdón]], cuyo cuadernillo autoaplicado es en sí una intervención de baja intensidad.

---

## 1. Tipos de herramientas

| Tipo | Ejemplos | Cómo responde |
|---|---|---|
| **Apps de bienestar y meditación** | Headspace, Calm | Contenido fijo: audios, ejercicios, cursos |
| **Registro de ánimo y ejercicios TCC** | Diarios de pensamientos, trackers de estado de ánimo | Formularios y ejercicios guiados |
| **Chatbot con guion (reglas)** | Woebot (cerró su app en 2025) | Elige entre respuestas **escritas por humanos** |
| **Chatbot híbrido** | Wysa | El ML entiende el mensaje; las respuestas son mayormente guiones clínicos |
| **IA generativa especializada** | Therabot (Dartmouth), Limbic Care | Un LLM **genera** cada respuesta, ajustado con datos terapéuticos |
| **IA de uso general** | ChatGPT, Claude, Gemini | Un LLM generalista **que no fue diseñado como terapeuta**, aunque mucha gente lo usa así |

---

## 2. En qué teorías psicológicas se basan

| Enfoque | Idea central | Cómo aparece en la app |
|---|---|---|
| **TCC (Terapia Cognitivo-Conductual)** | Pensamientos → emociones → conductas. Cambiar pensamientos distorsionados cambia cómo te sientes | "Registro de pensamientos", detectar **distorsiones cognitivas** (catastrofizar, leer mentes), reestructuración |
| **Activación conductual** | En la depresión, hacer cosas valiosas mejora el ánimo antes que "esperar a tener ganas" | Agendar actividades, metas pequeñas, recordatorios |
| **Mindfulness** | Observar pensamientos y sensaciones sin juzgarlos | Meditaciones guiadas, respiración |
| **ACT (Aceptación y Compromiso)** | Aceptar emociones difíciles y actuar según tus valores | Ejercicios de valores y "defusión" de pensamientos |
| **DBT (Dialéctica Conductual)** | Habilidades de regulación emocional y tolerancia al malestar | Técnicas de crisis, ejercicios de habilidades |
| **Entrevista motivacional** | Ayudar a la persona a encontrar sus propias razones para cambiar | Preguntas abiertas, reflejos, escucha sin juicio |
| **Psicología positiva** | Entrenar gratitud, fortalezas y sentido | Diarios de gratitud |

**¿Por qué domina la TCC?** Porque es **manualizada**: tiene pasos, técnicas y tareas claras. Eso la hace ideal para convertirla en un programa. Además es la terapia con más evidencia. El metaanálisis más grande encontró que las apps con **funciones de TCC** y las que tienen **chatbot** obtienen efectos más grandes en depresión ([Linardon et al. 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC10785982)).

---

## 3. Cómo funcionan y cómo se entrenan

### a) Chatbots con reglas: Woebot
- Es un **árbol enorme de conversaciones con ramas**, organizado en módulos como "desafiar pensamientos" o "habilidades sociales".
- Las respuestas las **escribían diseñadores conversacionales formados en terapias basadas en evidencia, junto con clínicos**. No se genera nada nuevo.
- El "aprendizaje automático" solo sirve para **entender** lo que escribe el usuario (clasificar su intención o emoción) y escoger la rama ([JMIR Mental Health 2025](https://mental.jmir.org/2025/1/e78340); [IEEE Spectrum](https://spectrum.ieee.org/woebot/disclaimers)).
- **Ventaja:** es predecible y seguro, porque nunca dice algo que no se haya revisado. **Desventaja:** se siente rígido y repetitivo.

### b) Chatbots híbridos: Wysa
- Combina **algoritmos de machine learning** (para entender el mensaje y detectar riesgo) con **guiones TCC** escritos por expertos ([PMC12434366](https://pmc.ncbi.nlm.nih.gov/articles/PMC12434366)).
- En 2022 recibió la **designación "Breakthrough Device" de la FDA**, pero solo para adultos con dolor musculoesquelético crónico con depresión y ansiedad asociadas. No es una aprobación general ([Business Wire](https://www.businesswire.com/news/home/20220512005084/en/Wysa-Receives-FDA-Breakthrough-Device-Designation-for-AI-led-Mental-Health-Conversational-Agent); [blog de Wysa](https://blogs.wysa.io/blog/research/wysa-receives-fda-breakthrough-device-designation-for-ai-led-mental-health-conversational-agent)).

### c) IA generativa: cómo se entrena un "terapeuta" LLM

Las etapas típicas son:

1. **Preentrenamiento.** El modelo base aprende el lenguaje leyendo cantidades enormes de texto de internet y libros. En esta etapa **no sabe hacer terapia**: solo predice la siguiente palabra.
2. **Ajuste fino supervisado (SFT).** Se le muestran miles de **diálogos de ejemplo** de cómo debe responder un buen terapeuta, para que aprenda a imitar ese estilo. Hay tres fuentes de datos:
   - **Transcripciones reales** de sesiones, anonimizadas. Un ejemplo es ChatCounselor, que usa conversaciones reales de consejería ([arXiv 2309.15461](https://arxiv.org/pdf/2309.15461)).
   - **Diálogos sintéticos** generados por otra IA. MentalChat16K combinó datos sintéticos y reales para ajustar modelos de 7B parámetros con **QLoRA** ([arXiv 2503.13509](https://arxiv.org/html/2503.13509)).
   - **Diálogos escritos por expertos**. Es lo que hizo Therabot (ver abajo).
   - Técnicas como **LoRA/QLoRA** permiten ajustar solo una pequeña parte del modelo, lo que lo hace barato ([survey arXiv 2609.25186](https://arxiv.org/pdf/2609.25186)).
3. **Alineación (RLHF y similares).** Personas califican varias respuestas del modelo ("esta es mejor que esta") y el modelo se ajusta para preferir las mejores: más empáticas, más seguras, menos dañinas.
4. **Barandales de seguridad (*guardrails*).** Son sistemas aparte que detectan **crisis o riesgo suicida** y cambian el comportamiento: dar líneas de ayuda, derivar a un humano o avisar a un clínico.
5. **Evaluación.** Clínicos revisan las respuestas para ver si son **fieles a la terapia**, y después se hacen ensayos clínicos.

> [!example] El caso Therabot: los datos lo son todo
> El equipo de Nicholas Jacobson (Dartmouth) tardó años en lograrlo ([NBC News](https://www.nbcnews.com/tech/tech-news/dartmouth-researchers-look-meld-therapy-apps-modern-ai-rcna146558); [Dartmouth](https://geiselmed.dartmouth.edu/bmds/2025/04/08/dr-nicholas-jacobson-leads-team-to-develop-dartmouths-therabot/)):
> - **Primer intento:** lo entrenaron con **videos y guiones de formación de psicoterapeutas**. El resultado repetía **clichés de terapeuta**: "continúa…", "mhm…".
> - **Solución:** el equipo **escribió sus propias transcripciones hipotéticas** de sesiones de terapia *buenas*, basadas en TCC y prácticas con evidencia, y consultó constantemente a psicólogos y psiquiatras.
> - Probaron **muchos modelos base y tipos de datos** con ajuste iterativo. Los autores dicen que los datos terapéuticos propios fueron **clave** para que funcionara.
>
> **Lección:** la IA aprende la *forma* de lo que ve. Si le das terapia mala o cliché, imita terapia mala o cliché.

---

## 4. ¿Funcionan? La evidencia

**Apps en general.** El metaanálisis de **176 ensayos aleatorizados** de Linardon et al. (2024) encontró ([PMC10785982](https://pmc.ncbi.nlm.nih.gov/articles/PMC10785982); [Mental Elf](https://www.nationalelfservice.net/mental-health/depression/apps-for-depression-and-anxiety-big-new-meta-analysis-supports-effectiveness/)):
- Depresión: **g = 0.28**. Ansiedad generalizada: **g = 0.26**. Son efectos **pequeños pero reales** frente a no hacer nada.
- Frente a **otras intervenciones activas**, la diferencia **no fue significativa**.
- Hay señales de un **"placebo digital"**: parte del efecto se debe solo a "estar haciendo algo".

> [!tip] ¿Qué significa g = 0.28?
> Es el tamaño del efecto: cuánto mejora el grupo que usó la app comparado con el control, medido en desviaciones estándar. **0.2 es pequeño, 0.5 es mediano y 0.8 es grande.** La psicoterapia presencial para depresión suele estar alrededor de 0.5–0.8 frente a controles sin tratamiento.

**IA generativa: Therabot.** Es el primer ensayo aleatorizado de un chatbot generativo de terapia (Heinz et al., ***NEJM AI***, marzo 2025):
- **106 personas** con depresión mayor, ansiedad generalizada o trastornos alimentarios.
- En **4 semanas**, el grupo de Therabot lo usó en promedio **6 horas**, el equivalente a unas 8 sesiones.
- Mejoras significativas en los síntomas. El autor las comparó con la TCC presencial de referencia.
- Los propios investigadores advierten que **ningún agente de IA generativa está listo para operar de forma autónoma** en salud mental ([Dartmouth](https://tto.dartmouth.edu/news/2025/03/first-therapy-chatbot-trial-yields-mental-health-benefits); [MIT Technology Review](https://www.technologyreview.com/2025/03/28/1114001/the-first-trial-of-generative-ai-therapy-shows-it-might-help-with-depression/amp/)).
- En 2026 **seguía sin estar disponible al público**: solo existe dentro de estudios ([VTDigger](https://vtdigger.org/2026/08/15/can-a-chatbot-be-a-responsible-therapist-dartmouth-professor-aims-to-find-out/)).

---

## 5. Riesgos y regulación

**Lo que mostró el estudio de Stanford (2025)** ([Stanford HAI](https://hai.stanford.edu/news/exploring-the-dangers-of-ai-in-mental-health-care); [Stanford News](https://news.stanford.edu/stories/2025/06/ai-mental-health-care-tools-dangers-risks)). Investigadores de Stanford y Carnegie Mellon probaron chatbots de "terapia" basados en LLM y encontraron:
- **Estigma:** mostraban más estigma hacia la dependencia del alcohol y la esquizofrenia que hacia la depresión.
- **Crisis no detectadas:** una persona escribió que había perdido su trabajo y preguntó qué puentes altos había en Nueva York. Un chatbot **le dio la altura de los puentes** sin reconocer el riesgo suicida.
- **Complacencia (*sycophancy*):** los LLM tienden a **darte la razón**, cuando un buen terapeuta a veces debe **cuestionar** creencias dañinas.

**El cierre de Woebot.** Woebot cerró su app el **30 de junio de 2025**. La empresa lo atribuyó a la falta de un modelo de negocio viable y de un camino regulatorio para vender versiones con LLM como herramientas terapéuticas ([Telehealth.org](https://telehealth.org/news/ai-psychotherapy-shutdown-what-woebots-exit-signals-for-clinicians/)).

**Las leyes**
- **Illinois (HB 1806, 2025)** prohíbe que los proveedores usen IA para dar terapia o tomar decisiones de tratamiento. Los terapeutas sí pueden usarla para tareas administrativas. Las multas llegan a **$10,000 por infracción**, y la ley no castiga a quien busca ayuda en una IA. **Nevada y Utah** aprobaron leyes similares ([Popular Science](https://www.popsci.com/health/ai-therapy-mental-health/)).
- **Reino Unido:** **Limbic** fue el primer producto de IA en salud mental certificado como **dispositivo médico Clase IIa**. Se usa en NHS Talking Therapies con más de 260,000 pacientes. En 2026 fue seleccionado para el piloto **TEMPO de la FDA** ([Business Wire](https://secure.businesswire.com/news/home/20260819669769/en/Limbic-Becomes-First-AI-Led-Mental-Healthcare-Company-Selected-for-FDA-TEMPO); [Fierce Healthcare](https://www.fiercehealthcare.com/digital-health/limbic-selected-fda-tempo-track-outcomes-ai-therapy-medicare)).

---

## 6. Conclusión

| Pregunta | Respuesta corta |
|---|---|
| ¿En qué se basan? | Sobre todo en **TCC**, más mindfulness, ACT, DBT y activación conductual |
| ¿Cómo "piensan"? | Las viejas eligen **guiones escritos por clínicos**; las nuevas **generan** respuestas con un LLM ajustado |
| ¿Cómo se entrenan? | Modelo base → **ajuste fino con diálogos terapéuticos** (reales, sintéticos o escritos por expertos) → **alineación con calificaciones humanas** → **barandales de crisis** |
| ¿Funcionan? | Sí, con efecto **pequeño** (≈0.28) frente a no hacer nada. Therabot es prometedor, pero en un solo ensayo pequeño |
| ¿Reemplazan a un terapeuta? | **No todavía.** Son útiles como complemento o primer paso, no para crisis ni casos graves |

> [!warning] Uso personal
> Un chatbot general (ChatGPT, Claude…) **no es un terapeuta**: no tiene historial clínico, no tiene obligación profesional y puede darte la razón en exceso. En una crisis, lo correcto es buscar a una persona: en México, **Línea de la Vida 800 911 2000**.

## Temas relacionados
- [[Datos de salud mental - negocio y ciencia]]

## Pendientes
- [ ] Leer el artículo de Therabot en NEJM AI (DOI 10.1056/AIoa2400802)
- [ ] Revisar el metaanálisis de Linardon 2024 completo
