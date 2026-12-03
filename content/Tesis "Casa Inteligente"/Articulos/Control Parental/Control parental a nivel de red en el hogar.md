---
tags: [tesis, investigacion, control-parental, red-domestica, dns, router, menores, seguridad]
fecha: 2026-11-24
relacionado: "[[Autonomía digital progresiva, Guía para la crianza]]"
---

# Control parental a nivel de red en el hogar

> [!abstract] Resumen
> El control parental **a nivel de red** filtra y limita el acceso a internet desde un punto central del hogar (el router o el servidor DNS), en lugar de instalarse en cada dispositivo. Así protege a la vez celulares, consolas, televisores y aparatos IoT que no admiten aplicaciones de control. Existen soluciones abiertas y maduras (AdGuard Home, Pi-hole, OpenWrt), pero ninguna resuelve bien los **límites diarios de tiempo por dispositivo**. La evidencia científica es mixta: poner límites de tiempo se asocia con **menos horas de pantalla y más sueño** (Gentile et al., 2014; Nagata et al., 2025), pero el filtrado de contenido por sí solo **no reduce de forma significativa** la exposición de los adolescentes a material sexual (Przybylski y Nash, 2018), y los filtros comerciales dejan pasar hasta el **96 %** de los dominios sensibles en algunos casos (Liberato et al., 2025). La conclusión de la literatura es que la herramienta técnica funciona **solo como parte** de una mediación parental activa (Stoilova et al., 2024).

## 1. Introducción y relación con la Casa Inteligente

El control parental es uno de los ejes de la tesis (ver [[Puntos abarcar]]). En una casa inteligente, la red doméstica ya es el centro que conecta todos los dispositivos, así que es el lugar natural para aplicar reglas familiares: qué contenido se puede ver, en qué horario y durante cuánto tiempo.

Esta nota reúne:

1. Cómo funciona técnicamente el control parental en la red.
2. Qué proyectos existen y qué pueden limitar.
3. Qué dice la investigación sobre sus beneficios y sus límites.
4. Qué implica todo esto para el diseño del prototipo.

## 2. Contexto: los menores en internet

### 2.1 México

Según la ENDUTIH 2024 del INEGI, en México hay **100.2 millones** de usuarios de internet, el **83.1 %** de la población de 6 años o más (INEGI, 2025). En el grupo de **6 a 11 años**, el porcentaje de usuarios subió a cerca del **79.7 %** en 2024, después de rondar el 71-75 % entre 2021 y 2023 (INEGI, 2025).

> [!warning] Por verificar
> La cifra del grupo de 6 a 11 años se obtuvo de un resumen de búsqueda de la presentación de la ENDUTIH 2024. Confírmala directamente en el PDF del INEGI antes de citarla en el documento final.

Es decir: cuatro de cada cinco niños en edad de primaria ya usan internet, y gran parte de ese uso ocurre en la red del hogar.

### 2.2 Qué riesgos se buscan reducir: las "4 C"

La clasificación más usada en la investigación es la de las **4 C** de Livingstone y Stoilova (2021):

| Riesgo | Qué es | ¿Lo puede limitar la red? |
|---|---|---|
| **Contenido** | Ver material dañino: violencia, pornografía, autolesiones | **Sí**, parcialmente, con filtrado DNS por categorías |
| **Contacto** | Interacción con adultos o desconocidos peligrosos (*grooming*) | **Poco**: se puede bloquear una aplicación entera, pero no una conversación |
| **Conducta** | Lo que hace el propio menor: ciberacoso, compartir imágenes | **Casi nada** |
| **Contrato** | Abusos comerciales: apuestas, compras, recolección de datos | **Sí**, en parte (bloquear sitios de apuestas o rastreadores) |

Esta tabla ya anticipa la idea central: la red protege bien contra los riesgos de **contenido** y **contrato**, pero mucho menos contra los de **contacto** y **conducta** (Phippen, 2019).

## 3. Cómo funciona el control parental en la red

```mermaid
flowchart LR
    D1[Celular del menor] --> R
    D2[Consola / TV] --> R
    D3[Laptop de un adulto] --> R
    R[Router<br/>firewall + horarios] --> DNS[Servidor DNS filtrante<br/>AdGuard Home / Pi-hole]
    DNS -->|dominio permitido| I((Internet))
    DNS -.->|dominio bloqueado| X[Página de bloqueo]
    R -.->|fuera de horario| C[Sin conexión]
```

Las técnicas principales son:

1. **Filtrado DNS.** Cada vez que un dispositivo busca un dominio (por ejemplo, `ejemplo.com`), la consulta pasa por un servidor DNS propio. Si el dominio está en una lista negra o en una categoría prohibida, el servidor no lo resuelve. Es la base de AdGuard Home y Pi-hole (AdGuard, s. f.; Pi-hole, s. f.).
2. **Perfiles por dispositivo.** El sistema identifica cada equipo por su dirección IP o MAC y le aplica reglas distintas: más estrictas para la tableta de un niño y ninguna para la laptop de trabajo (AdGuard, s. f.).
3. **Búsqueda segura forzada (*SafeSearch*).** Se obliga a Google, Bing o YouTube a usar su modo restringido.
4. **Bloqueo de servicios completos.** Se bloquean todas las direcciones de una aplicación (TikTok, Twitch, Roblox) con un solo interruptor (AdGuard, s. f.).
5. **Horarios por firewall.** El router corta el acceso de un dispositivo en ciertas horas, por ejemplo de 22:00 a 7:00 (OpenWrt Project, s. f.).
6. **Cuotas.** Con *nftables* se puede limitar la cantidad de datos por dispositivo. Un límite de **tiempo** diario ("2 horas al día") no está resuelto en ninguna herramienta abierta y requiere programarlo.

> [!important] Cómo se evade y cómo se evita
> Un menor con algo de conocimiento puede saltarse el filtro usando su propio DNS cifrado (*DNS over HTTPS*), una VPN o los datos móviles. Para reducir esto, el router debe **redirigir todo el tráfico DNS** al servidor propio, **bloquear los servidores DoH y VPN conocidos** y, en lo posible, apoyarse en el control parental del propio sistema operativo. Phippen (2019) encontró que los jóvenes se sienten **cada vez más capaces de saltarse las reglas técnicas** a medida que crecen.

## 4. Proyectos existentes

| Proyecto | Tipo | Qué limita | Limitaciones |
|---|---|---|---|
| **AdGuard Home** | Servidor DNS, código abierto | Contenido para adultos, *SafeSearch* forzado, bloqueo de servicios, reglas por dispositivo | No maneja horarios por tiempo de uso |
| **Pi-hole** | Servidor DNS, código abierto (Raspberry Pi) | Dominios por listas; anuncios y rastreadores | El control parental depende de listas extra y configuración manual |
| **OpenWrt** | Firmware libre para routers | Acceso por dispositivo y por horario, cuotas de datos con *nftables* | La configuración es técnica; los horarios tienen detalles con la zona horaria |
| **GL.iNet parental-control** | Módulo para routers GL.iNet | Grupos de dispositivos, horarios, identificación de aplicaciones | Solo para el firmware de GL.iNet |
| **Lantern Watch** | Capa familiar sobre GL.iNet + AdGuard Home | Filtrado familiar sin nube ni suscripción | Proyecto comunitario reciente, poco probado |
| **Oppressor** | Panel en Raspberry Pi | Horarios por dispositivo | Solo para routers Fritz!Box |
| **OpenWrt + Pi-hole** | Combinación | Filtrado más DNS forzado desde el router | Dos sistemas que mantener |

*Fuentes: AdGuard (s. f.), Pi-hole (s. f.), OpenWrt Project (s. f.), GL.iNet (s. f.), Haggish (s. f.).*

> [!tip] Oportunidad para la tesis
> No se encontró ninguna herramienta abierta que combine **filtrado de contenido + horarios + límite diario de tiempo por dispositivo** en una interfaz pensada para familias. Un módulo de la Casa Inteligente que una AdGuard Home (contenido) con reglas de firewall programadas (tiempo) cubriría ese hueco.

### 4.1 ¿Qué tan bien filtran los productos comerciales?

Liberato et al. (2025), de la Universidad de Twente, midieron siete soluciones: los filtros integrados en tres routers (TP-Link, Netgear y ASUS), dos DNS filtrantes (OpenDNS y DNS0.eu) y un software (Norton Family). Visitaron sistemáticamente una gran lista de dominios y registraron cuáles se bloqueaban. Resultados:

- Algunos sistemas **no bloquearon hasta el 96 %** de los dominios sensibles.
- El router ASUS dejó pasar **más del 95 % de los sitios de apuestas**.
- Netgear fue incoherente: **un tercio** de los dominios bloqueados en su modo "Adulto" seguía accesible en su modo "Niño", que en teoría es más estricto.
- Otros sistemas bloquearon contenido apropiado (**sobrebloqueo**).

Los autores concluyen que estos sistemas funcionan como "cajas negras": las familias no saben qué se filtra ni con qué criterio. Esto es un argumento a favor de una solución **abierta y transparente**, donde los padres puedan ver y ajustar las listas.

## 5. Evidencia sobre los beneficios

### 5.1 Lo que sí funciona: límites de tiempo y de horario

- **Más sueño y mejores resultados.** Gentile et al. (2014) siguieron durante un ciclo escolar a **1,323 niños** de 3.º a 5.º de primaria en Iowa y Minnesota. Cuando los padres limitaban el tiempo y el contenido de los medios y hablaban con sus hijos sobre ellos, los niños dormían más, y eso se relacionó con menor índice de masa corporal, mejor rendimiento escolar, más conductas prosociales y menos agresividad. El efecto fue pequeño pero se acumuló con el tiempo.
- **Menos tiempo de pantalla.** Nagata et al. (2025) analizaron a **10,048 adolescentes** de 12 a 13 años del estudio ABCD (EE. UU.). Que los padres pusieran límites se asoció con **menos tiempo de pantalla** y menos uso problemático de redes sociales, videojuegos y celular. En cambio, las pantallas en la recámara y a la hora de comer se asociaron con más uso. El estudio es transversal: muestra asociación, no causa.
- **Restringir el contacto reduce el riesgo.** Livingstone y Helsper (2008) encuestaron a jóvenes británicos de 9 a 19 años. Restringir las interacciones en línea con otras personas (chat, mensajería, compartir archivos) **se asoció con menor riesgo**, mientras que otras estrategias, como acompañar el uso, no mostraron ese efecto.
- **Menos control, más riesgo.** En la comparación europea de EU Kids Online, los países donde la mediación parental es débil tienden a tener niveles más altos de riesgo en línea para los niños (Lobe et al., 2009).

**Para la Casa Inteligente:** los horarios automáticos desde el router (cortar el Wi-Fi de los dispositivos de los niños a la hora de dormir) aplican directamente la práctica que más respaldo tiene: limitar el uso nocturno.

### 5.2 Lo que funciona poco: el filtrado de contenido por sí solo

- **El filtro casi no explica la exposición.** Przybylski y Nash (2018) analizaron los datos de EU Kids Online y luego hicieron un segundo estudio preregistrado con adolescentes británicos. El uso de filtros en casa tuvo relaciones **incoherentes y prácticamente insignificantes** con que los jóvenes hubieran visto material sexual. Según el comunicado del Oxford Internet Institute, **más del 99.5 %** de la diferencia se debía a otros factores, y harían falta entre **17 y 77 hogares** con filtro para evitar que un solo adolescente viera ese contenido (Oxford Internet Institute, 2018).
- **Las herramientas no bastan solas.** La revisión de Stoilova et al. (2024) revisó **1,656** artículos y analizó a fondo **40** estudios. Los resultados fueron mixtos: beneficios en algunos, efectos adversos en otros y sin efecto en otros más. Los padres valoran el control parental cuando forma parte de una **mediación más amplia** y de una buena relación con sus hijos, no como estrategia aislada.
- **La restricción puede frenar el aprendizaje.** Sánchez-Valle et al. (2017) estudiaron a **765 familias** de la Comunidad de Madrid. Cuanto **menos restrictivo** era el estilo de control parental de internet, mejor adquirían los hijos habilidades críticas, independientemente de su edad.
- **Las reglas técnicas pierden fuerza con la edad.** Phippen (2019) encuestó a **9,154** estudiantes del Reino Unido. Hasta la adolescencia, los niños acuden a sus padres cuando tienen un problema; después creen saber más que ellos y se sienten capaces de saltarse los controles. El autor concluye que las herramientas y las reglas ayudan con el contenido dañino, pero **no sustituyen el diálogo abierto**.

### 5.3 Síntesis

| Objetivo | ¿La red ayuda? | Evidencia |
|---|---|---|
| Proteger el sueño (horarios nocturnos) | **Sí** | Gentile et al. (2014); Nagata et al. (2025) |
| Reducir el tiempo de pantalla | **Sí**, combinado con reglas familiares | Nagata et al. (2025) |
| Bloquear apuestas, anuncios y rastreadores | **Sí**, si las listas están bien mantenidas | Liberato et al. (2025) |
| Evitar contenido sexual en adolescentes | **Poco** | Przybylski y Nash (2018) |
| Prevenir *grooming* y ciberacoso | **Muy poco** | Phippen (2019); Livingstone y Stoilova (2021) |
| Formar criterio propio | **No**, el exceso de restricción puede frenarlo | Sánchez-Valle et al. (2017) |

## 6. Riesgos y consideraciones éticas

- **Privacidad del menor.** Un servidor DNS registra cada sitio que visita cada dispositivo. Ese historial es información sensible y no debería convertirse en vigilancia permanente. Bravo (2022) advierte que normalizar la vigilancia de los niños tiene un costo.
- **Sobrebloqueo.** Los filtros no entienden el contexto y pueden bloquear contenido útil, como información de salud o educación sexual (Bravo, 2022; Liberato et al., 2025).
- **Falsa sensación de seguridad.** Si los padres creen que el router "ya protege", pueden descuidar el acompañamiento, que es lo que más pesa (Stoilova et al., 2024).
- **Solo funciona en casa.** Con datos móviles o en otra red, el control de la casa desaparece.

## 7. Implicaciones para el diseño del prototipo

1. **Priorizar horarios y descanso.** Que el corte nocturno por dispositivo sea la función principal, porque es la de mayor respaldo.
2. **Filtrado DNS abierto y transparente.** Usar AdGuard Home (o similar) con listas que los padres puedan revisar, para evitar las "cajas negras" de los routers comerciales.
3. **Perfiles por edad que se aflojan con el tiempo.** Configurar niveles que se relajen por etapas, siguiendo la [[Autonomía digital progresiva, Guía para la crianza]], y con fecha de revisión.
4. **Evitar la evasión.** Forzar el DNS en el router y bloquear DoH y VPN conocidos.
5. **Mínimo registro.** Guardar estadísticas agregadas (tiempo por dispositivo) en lugar de historiales detallados, y explicarle al menor qué se mide.
6. **Apoyar el diálogo, no reemplazarlo.** Por ejemplo, un resumen semanal para conversar en familia en lugar de alertas de vigilancia.

## 8. Conclusión

El control parental en la red es una herramienta útil y barata para una casa inteligente: un solo punto protege todos los dispositivos, y los proyectos abiertos permiten construirlo sin depender de servicios comerciales opacos. Sus beneficios más sólidos están en **limitar horarios y tiempo de uso**, lo que se asocia con más sueño y menos uso problemático. Su punto débil es el **filtrado de contenido como única defensa**: no reduce de forma significativa la exposición de los adolescentes y se evade con facilidad. Por eso el módulo de control parental de la tesis debe diseñarse como apoyo a la mediación de los padres y a la autonomía progresiva del menor, no como un sistema de vigilancia.

## Referencias

### Artículos científicos y reportes de investigación

- Gentile, D. A., Reimer, R. A., Nathanson, A. I., Walsh, D. A., y Eisenmann, J. C. (2014). Protective effects of parental monitoring of children's media use: A prospective study. *JAMA Pediatrics, 168*(5), 479-484. https://doi.org/10.1001/jamapediatrics.2014.146
- Liberato, M., Affinito, A., Meijerink, B., Jonker, M., Botta, A., y Sperotto, A. (2025). To block or not to block? Evaluating parental controls across routers, DNS services, and software. En *Proceedings of the Network Traffic Measurement and Analysis Conference (TMA 2025)*. IFIP. https://tma.ifip.org/2025/wp-content/uploads/sites/14/2025/06/tma2025_paper51.pdf
- Livingstone, S., y Helsper, E. J. (2008). Parental mediation of children's internet use. *Journal of Broadcasting & Electronic Media, 52*(4), 581-599. https://doi.org/10.1080/08838150802437396
- Livingstone, S., y Stoilova, M. (2021). *The 4Cs: Classifying online risk to children* (CO:RE Short Report Series on Key Topics). Leibniz-Institut für Medienforschung | Hans-Bredow-Institut (HBI); CO:RE – Children Online: Research and Evidence. https://doi.org/10.21241/ssoar.71817
- Lobe, B., Segers, K., y Tsaliki, L. (2009). The role of parental mediation in explaining cross-national experiences of risk. En S. Livingstone y L. Haddon (Eds.), *Kids online: Opportunities and risks for children* (pp. 173-183). Policy Press.
- Nagata, J. M., Paul, A., Yen, F., Smith-Russack, Z., Shao, I. Y., Al-Shoaibi, A. A. A., Ganson, K. T., Testa, A., Kiss, O., He, J., y Baker, F. C. (2025). Associations between media parenting practices and early adolescent screen use. *Pediatric Research, 97*(1), 403-410. https://doi.org/10.1038/s41390-024-03243-y
- Phippen, A. (2019). *Technology in the home* [Reporte]. SWGfL. https://swgfl.org.uk/assets/documents/technology-in-the-home-1.pdf
- Przybylski, A. K., y Nash, V. (2018). Internet filtering and adolescent exposure to online sexual material. *Cyberpsychology, Behavior, and Social Networking, 21*(7), 405-410. https://doi.org/10.1089/cyber.2017.0466
- Sánchez-Valle, M., de-Frutos-Torres, B., y Vázquez-Barrio, T. (2017). La influencia de los padres en la adquisición de habilidades críticas en Internet. *Comunicar, 25*(53), 103-111. https://doi.org/10.3916/C53-2017-10
- Stoilova, M., Bulger, M., y Livingstone, S. (2024). Do parental control tools fulfil family expectations for child protection? A rapid evidence review of the contexts and outcomes of use. *Journal of Children and Media, 18*(1), 29-49. https://doi.org/10.1080/17482798.2023.2265512

### Estadísticas oficiales

- INEGI. (2025). *Encuesta Nacional sobre Disponibilidad y Uso de Tecnologías de la Información en los Hogares (ENDUTIH) 2024* [Presentación de resultados]. https://inegi.org.mx/contenidos/programas/endutih/2024/doc/presentacion_endutih2024.pdf

### Divulgación y comunicados

- Bravo, K. (2022, 27 de julio). *Parents want to keep their kids safe online. But are parental controls the answer?* The Mozilla Blog. https://blog.mozilla.org/en/internet-culture/deep-dives/parental-controls-internet-safety-for-kids/
- Oxford Internet Institute. (2018, 12 de julio). *Parental controls ineffective at preventing teens from seeing pornography, new research finds*. https://www.oii.ox.ac.uk/parental-controls-ineffective-at-preventing-teens-from-seeing-pornography-new-research-finds/

### Software y documentación técnica

- AdGuard. (s. f.). *AdGuard Home* [Software]. GitHub. https://github.com/AdguardTeam/AdGuardHome
- GL.iNet. (s. f.). *parental-control* [Software]. GitHub. https://github.com/gl-inet/parental-control
- Haggish. (s. f.). *oppressor* [Software]. GitHub. https://github.com/haggish/oppressor
- OpenWrt Project. (s. f.). *Parental controls*. OpenWrt Wiki. https://openwrt.org/docs/guide-user/firewall/fw3_configurations/fw3_parent_controls
- Pi-hole. (s. f.). *Pi-hole* [Software]. https://pi-hole.net/

> [!info] Estado de verificación de las referencias
> - **Verificadas en el texto original** (título, autores, páginas y DOI): Liberato et al. (2025), Phippen (2019) y Sánchez-Valle et al. (2017).
> - **Verificadas en el repositorio o índice** (PubMed, LSE, Oxford, SSOAR): Przybylski y Nash (2018), Stoilova et al. (2024), Nagata et al. (2025), Livingstone y Helsper (2008), Livingstone y Stoilova (2021), Gentile et al. (2014). Las cifras de Gentile et al. vienen de resúmenes de prensa; revisa el artículo para los tamaños de efecto exactos.
> - **Por verificar:** Lobe et al. (2009). Los datos del capítulo (páginas y título) se citaron de memoria a partir de una fuente secundaria; confírmalos en el libro antes de usarlos. La cifra de 6 a 11 años de la ENDUTIH 2024 también debe confirmarse en el PDF.
>
> Nagata et al. se publicó en línea en 2024, pero el número impreso es de 2025; en APA 7 se usa el año del número (2025).

*Consultado el 24 de noviembre de 2026.*
