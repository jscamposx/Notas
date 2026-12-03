---
tags: [tarjetas]
fuente: "[[Planteamiento del problema]]"
---
#flashcards/tesis/planteamiento

# Tarjetas: Planteamiento del problema y hoja de ruta

Fuentes: [[Planteamiento del problema]] · [[Hoja de ruta InnovaTec]] · [[Puntos abarcar]]

## Planteamiento

Pregunta general de la tesis::¿De qué manera un sistema de monitoreo y automatización de bajo costo para agua, electricidad y gas LP, demostrado en una maqueta de vivienda, puede reducir el consumo y el gasto de estos servicios en las micro y pequeñas empresas de la ciudad de Durango?

Las tres preguntas específicas de la tesis
?
1. ¿Cuánto pagan las micro y pequeñas empresas por agua, luz y gas, y en qué difiere del hogar?
2. ¿Qué funciones se pueden demostrar en la maqueta (fugas, horario, demanda máxima, alerta de gas)?
3. ¿Qué reducción de consumo y gasto representarían esas funciones con las tarifas de una empresa?

Las cuatro causas del problema
?
1. Tarifas de empresa sin subsidio y con más cargos.
2. Falta de información en tiempo real.
3. Operación por horarios (consumo cuando nadie vigila).
4. Herramientas de gestión pensadas para edificios grandes.

Tres consecuencias del problema::Se paga consumo evitable, cada unidad desperdiciada cuesta más en la empresa y hay fugas y riesgos que nadie detecta.

¿Cuál es la alternativa que propone la tesis?::Un sistema de bajo costo que mida en tiempo real agua, luz y gas, y automatice respuestas: cerrar el agua, apagar equipos fuera de horario, avisar de picos y alertar de gas.

Las dos variables de la tesis::El sistema de monitoreo y automatización, y el consumo y gasto en servicios.

Unidades observables y medibles de la tesis::m³, kWh, kW, kg y pesos.

Tres aportes de la tesis::Práctico (opción de bajo costo), de información (tarifas por tipo de usuario en Durango) y ambiental y de seguridad.

## Delimitación

Delimitación espacial::Ciudad de Victoria de Durango; tarifas de la división Norte de CFE, de AMD y precio máximo de gas LP del municipio.

Definición de microempresa (Secretaría de Economía, 2009)::Hasta 10 trabajadores y ventas anuales de hasta 4 millones de pesos.

Definición de pequeña empresa::De 11 a 30 trabajadores en comercio (11 a 50 en industria y servicios), con ventas de 4.01 a 100 millones de pesos.

¿Qué queda fuera del alcance de la tesis?::Medianas y grandes empresas (solo referencia), media y alta tensión, gas natural y los demás módulos de la casa.

¿Por qué el sistema no se instala en un negocio real?::Se demuestra en una maqueta; el efecto en la empresa se estima con tarifas y consumos oficiales.

Marco teórico de la delimitación::Estructura tarifaria de CFE y AMD, gestión de energía en edificios (Lee y Cheng; Srivastava) y retroalimentación del consumo (Darby).

## InnovaTecNM

¿Qué se evalúa en InnovaTecNM?::Memoria técnica, modelo de negocio y funcionamiento del prototipo.

¿Cómo fue la defensa en la etapa local de 2025?::Exposición de 6 minutos a cargo de dos integrantes, más preguntas.

Las 7 fases de la hoja de ruta
?
1. Esqueleto funcional (hub, panel, maqueta virtual).
2. Base de datos SQLite en el hub.
3. Maqueta física (ESP32 + MQTT).
4. Módulos de software.
5. Inteligencia (consumos raros, predecir el recibo).
6. Seguridad del sistema.
7. Entregables (memoria, Canvas, guion, video).

¿Cómo se comunica la maqueta física con el hub?::ESP32 con sensores, por MQTT.

Componentes sugeridos de la maqueta
?
- Luz y consumo: LEDs con PWM, INA219
- Temperatura y humedad: DHT22
- Flujo de agua: YF-S201
- Movimiento: HC-SR501
- Gas: MQ-2
- Calidad del aire: MQ-135
- Refrigerador: DS18B20

Pasos del guion de la demo::Luces desde el celular, modo Fuera de casa, alarma por movimiento con botón de falso positivo, fuga con cierre de válvula, tinaco con bomba automática y reglas como datos.

¿Por qué se puede agregar una regla sin programar?::Porque cada regla es un dato (`maqueta.json` ↔ tabla `automatizaciones`).

Ejes de la casa inteligente (Puntos abarcar)::Energía, agua, comida, dinero, control parental, seguridad, transporte, educación, comunicación, limpieza, actualizaciones, factor humano, mascotas, inventario y documentos.
