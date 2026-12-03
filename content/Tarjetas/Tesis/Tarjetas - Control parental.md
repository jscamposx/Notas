---
tags: [tarjetas]
fuente: "[[Control parental a nivel de red en el hogar]]"
---
#flashcards/tesis/control-parental

# Tarjetas: Control parental y autonomía digital

Fuentes: [[Control parental a nivel de red en el hogar]] · [[Autonomía digital progresiva, Guía para la crianza]]

## Autonomía digital progresiva

¿Qué es la autonomía digital progresiva?::Ampliar poco a poco la libertad del menor frente a internet a medida que demuestra capacidad, en lugar de control total o libertad total.

¿Por qué ni la vigilancia total ni la libertad total funcionan?::La vigilancia retrasa el aprendizaje (decide el adulto); la libertad total expone a riesgos antes de tener criterio.

Etapas de autonomía digital por edad
?
- 3–6: siempre acompañado, elige entre apps aprobadas.
- 7–9: dispositivo compartido, revisión diaria.
- 10–12: primer dispositivo propio con controles, revisión semanal.
- 13–15: controles livianos, redes con privacidad configurada junto a un adulto.
- 16–18: sin supervisión directa, solo conversaciones periódicas.

¿Por qué los controles parentales deben tener fecha de revisión?::Si no se revisan, se vuelven vigilancia permanente y no un paso hacia la autonomía.

¿Cómo se retiran las restricciones al pasar de etapa?::Una a la vez, observando cómo la maneja antes de quitar la siguiente.

Señales de que es momento de dar más autonomía::Cumple acuerdos sin recordatorios, reporta riesgos por sí mismo, pide libertad con razones, entiende el porqué de las reglas y sabe desconectarse solo.

Errores comunes en autonomía digital::Dar todo de golpe, vigilar de más, reglas sin explicación, no dar el ejemplo y tratarla como un evento único.

## Técnica

¿Qué ventaja tiene el control parental a nivel de red?::Protege desde un punto central (router o DNS) a todos los dispositivos, incluso consolas, TV e IoT sin apps de control.

¿Cómo funciona el filtrado DNS?::Las consultas de dominio pasan por un DNS propio; si el dominio está prohibido, no se resuelve.

¿Cómo identifica la red cada dispositivo para aplicarle reglas?::Por su dirección IP o MAC (perfiles por dispositivo).

¿Qué función no resuelve ninguna herramienta abierta?::El límite diario de tiempo por dispositivo ("2 horas al día").

¿Cómo evade un menor el filtro de red?::Con DNS cifrado (DoH), VPN o datos móviles.

¿Cómo se reduce la evasión del filtro?::Redirigir todo el DNS al servidor propio y bloquear servidores DoH y VPN conocidos.

AdGuard Home vs. Pi-hole vs. OpenWrt
?
- AdGuard Home: DNS con contenido adulto, SafeSearch, bloqueo de servicios y reglas por dispositivo.
- Pi-hole: DNS por listas, anuncios y rastreadores.
- OpenWrt: firmware de router con horarios y cuotas por dispositivo.

Oportunidad para la tesis en control parental::Unir filtrado de contenido + horarios + límite diario por dispositivo en una interfaz para familias (AdGuard Home + firewall programado).

## Riesgos: las 4 C

¿Cuáles son las "4 C" del riesgo en línea (Livingstone y Stoilova, 2021)?::Contenido, Contacto, Conducta y Contrato.

¿Contra qué riesgos protege bien la red y contra cuáles no?::Bien: contenido y contrato. Poco: contacto y conducta.

## Evidencia

¿Qué encontraron Gentile et al. (2014) con 1,323 niños?::Limitar tiempo y contenido, y hablar de medios, se asoció con más sueño, mejor rendimiento, menos agresividad y menor IMC.

¿Qué mostró Nagata et al. (2025) con 10,048 adolescentes?::Los límites parentales se asocian con menos tiempo de pantalla; pantallas en la recámara y en la comida, con más uso.

¿Qué concluyeron Przybylski y Nash (2018) sobre los filtros?::Tuvieron relación insignificante con ver material sexual; harían falta 17–77 hogares filtrados para evitar un caso.

¿Qué encontraron Liberato et al. (2025) en filtros comerciales?::Algunos no bloquearon hasta 96 % de dominios sensibles; ASUS dejó pasar más del 95 % de sitios de apuestas.

¿Por qué Liberato et al. llaman "cajas negras" a los filtros comerciales?::Las familias no saben qué se filtra ni con qué criterio; argumento a favor de una solución abierta.

Conclusión de la revisión de Stoilova et al. (2024)::El control parental funciona solo como parte de una mediación parental activa, no como estrategia aislada.

¿Qué encontraron Sánchez-Valle et al. (2017) en 765 familias?::Cuanto menos restrictivo el control, mejor adquirían los hijos habilidades críticas.

¿Qué observó Phippen (2019) con 9,154 estudiantes?::Con la edad, los jóvenes se sienten capaces de saltarse los controles; las reglas no sustituyen el diálogo.

¿Qué porcentaje de niños de 6 a 11 años usa internet en México (ENDUTIH 2024)?::≈ 79.7 % (cifra por verificar en el PDF del INEGI).

## Diseño del prototipo

Función principal recomendada para el módulo de control parental::El corte nocturno de internet por dispositivo, por ser la práctica con mayor respaldo.

Riesgos éticos del control parental en red::Privacidad del menor, sobrebloqueo, falsa sensación de seguridad y que solo funciona en casa.

¿Qué registrar para respetar la privacidad del menor?::Estadísticas agregadas (tiempo por dispositivo), no historiales detallados, y explicarle qué se mide.
