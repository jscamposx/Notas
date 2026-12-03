---
tags: [tesis, planteamiento-del-problema, casa-inteligente, empresa, durango]
fecha: 2026-11-24
actualizado: 2026-11-24
relacionado: "[[De la casa a la empresa]]"
---

# Planteamiento del problema

> [!info] Enfoque
> El proyecto empieza por el **hogar**: el sistema se construye y se demuestra en una **maqueta de una casa**. El argumento, en cambio, va dirigido a las **empresas**, porque es ahí donde el gasto en agua, electricidad y gas LP resulta crítico. Esta nota contiene el planteamiento del problema: descripción, formulación, justificación y delimitación.

## 1. Descripción del problema

### 1.1 Situación actual

En la ciudad de Durango, hogares y negocios dependen de tres servicios que no pueden dejar de usar: agua, electricidad y gas LP. Los pagan en recibos con periodos distintos y en unidades diferentes (m³, kWh y kg), y solo conocen su consumo cuando llega el recibo o cuando se acaba el gas. Mientras tanto no ven las fugas, los equipos encendidos sin necesidad ni el momento en que su consumo los lleva a pagar un precio más alto.

En una casa, el gasto es moderado y en parte está subsidiado. El bloque básico de la tarifa eléctrica doméstica cuesta $1.144 por kWh (CFE, 2026), y un subsidio mantiene ese precio en términos reales (SENER, 2025). Con los consumos de referencia oficiales, un hogar de 3.53 personas paga alrededor de **$1,077 al mes** por los tres servicios. Esos consumos son 151 kWh de luz al mes (SENER, 2025), 195 litros de agua por persona al día (CONAGUA, 2007) y un cilindro de gas de 20 kg.

En una empresa, los mismos servicios cuestan más y pesan más:

- **Electricidad.** Un negocio pequeño en tarifa PDBT paga **$3.558 por kWh desde el primero**, más $111.37 fijos al mes: 3.1 veces el bloque básico doméstico (CFE, 2026). En promedio nacional, un usuario comercial paga $4.004 por kWh, contra $1.544 de un hogar. Una empresa mediana consume 16,086 kWh al mes, **106 veces** lo que consume un hogar (SENER, 2025). A partir de 25 kW, CFE cobra además la **demanda máxima** registrada en cualquier intervalo de 15 minutos (CFE, 2026).
- **Agua.** Con saneamiento, el metro cúbico cuesta $18.19 a un hogar, entre **$35.02 y $39.19** a un comercio y entre **$68.79 y $76.99** a una industria. El saneamiento no doméstico es de 17.9 %, contra 9.9 % del doméstico (Congreso del Estado de Durango, 2025).
- **Gas LP.** El precio por kilogramo es el mismo para todos ($21.99 en el municipio de Durango a finales de noviembre de 2026, según la CNE en Milenio, 2026). Pero los sectores servicios e industrial consumen el **26.4 %** del gas LP del país (SENER, 2017), y en una cocina comercial una fuga pone en riesgo al negocio y a las personas.

El problema alcanza a la mayor parte de la economía local. En Durango operan **64,760 unidades económicas** privadas. El 95 % son microempresas, que dan empleo al 42 % del personal ocupado. Solo el 35.8 % usó internet en su actividad, y cerca del **14.5 %** usó dispositivos que se pueden controlar a distancia (INEGI, 2025).

### 1.2 Causas

- **Tarifas sin subsidio y con más cargos.** El apoyo que mantiene las tarifas eléctricas en términos reales es para los usuarios domésticos y agrícolas (SENER, 2025). Las empresas pagan sin ese apoyo y, en las tarifas de mayor demanda, también pagan cargos por kW. En el agua, la tarifa comercial e industrial es progresiva y su saneamiento es casi del doble que el doméstico.
- **Falta de información en tiempo real.** El usuario solo conoce el total del periodo en su recibo. Sin mediciones continuas no puede saber qué equipo consume, cuándo se forma un pico de demanda ni si hay una fuga.
- **Operación por horarios.** Los negocios cierran de noche y los fines de semana. En esas horas, la iluminación, la climatización, los equipos en espera y las fugas siguen consumiendo si nadie los controla. Programar los equipos según la ocupación es una de las funciones básicas de un sistema de gestión de energía (Srivastava, 2025).
- **Herramientas pensadas para edificios grandes.** Los sistemas comerciales de gestión de energía se diseñaron para edificios grandes, y su costo inicial es una barrera para adoptarlos (Srivastava, 2025). Las microempresas de Durango no cuentan con una opción de bajo costo.

### 1.3 Consecuencias

- **Se paga consumo que se podría evitar.** Los edificios que incorporan un sistema de gestión de energía reducen su consumo entre 10 % y 25 % (Srivastava, 2025). Ese margen da una idea del consumo evitable en los inmuebles que no lo tienen.
- **Cada unidad desperdiciada cuesta más en la empresa.** Reducir 10 % el consumo eléctrico ahorra unos $702 al año en un hogar promedio, $1,486 en un comercio promedio y **$59,741** en una empresa mediana (cálculo propio con datos de CFE, 2026, y SENER, 2025).
- **Pérdidas y riesgos que nadie detecta.** Una fuga de agua en un negocio cerrado puede correr durante horas, y cada m³ cuesta al menos $35. Una fuga de gas en una cocina comercial puede pasar inadvertida.

Si la situación no cambia, las microempresas, que son 95 de cada 100 unidades económicas del estado, seguirán pagando servicios sin subsidio y sin la información necesaria para controlar su consumo.

### 1.4 Alternativa

Un sistema de bajo costo que mida en tiempo real el consumo de agua, electricidad y gas LP permitiría a una empresa ver y controlar su gasto. Además, podría automatizar respuestas como cerrar el agua ante una fuga, apagar equipos fuera de horario, avisar antes de un pico de demanda o alertar de una fuga de gas.

Por costo y por riesgo, el sistema se desarrolla primero a escala de hogar y se demuestra en una **maqueta de una casa**. Una vivienda tiene los mismos tres servicios y permite mostrar cada función de forma controlada. Después, cada función se traduce a las tarifas y los volúmenes de una empresa, que es a quien se dirige el proyecto.

## 2. Formulación del problema

### 2.1 Pregunta general

**¿De qué manera un sistema de monitoreo y automatización de bajo costo para agua, electricidad y gas LP, desarrollado y demostrado en una maqueta de vivienda, puede reducir el consumo y el gasto de estos servicios en las micro y pequeñas empresas de la ciudad de Durango?**

### 2.2 Preguntas específicas

1. ¿Cuánto pagan las micro y pequeñas empresas de Durango por agua, electricidad y gas LP, y en qué se diferencia de lo que paga un hogar?
2. ¿Qué funciones de monitoreo y automatización se pueden demostrar en una maqueta de vivienda, como la detección de fugas, el control por horario, el aviso de demanda máxima y la alerta de gas?
3. ¿Qué reducción de consumo y de gasto representarían esas funciones al aplicarlas con las tarifas y los volúmenes de una micro o pequeña empresa de Durango?

## 3. Justificación

Estudiar este problema se justifica por las razones siguientes. Todas se limitan a las micro y pequeñas empresas de la ciudad de Durango y a la maqueta de vivienda con la que se demuestra el sistema.

### 3.1 Por qué el argumento se dirige a la empresa

En el hogar, el agua, la luz y el gas cuestan alrededor de $1,077 al mes, y la tarifa eléctrica doméstica está subsidiada. En la empresa, en cambio, cada unidad cuesta más: el kWh hasta 3.1 veces y el m³ de agua de 1.9 a 4.2 veces (CFE, 2026; Congreso del Estado de Durango, 2025). En las tarifas de más de 25 kW se cobra además la demanda máxima, que el hogar no paga.

Por eso el mismo esfuerzo de ahorro rinde más en la empresa. Reducir 10 % el consumo eléctrico ahorra unos $702 al año en un hogar promedio y **$9,905** en un negocio de 2,000 kWh al mes (cálculo propio con datos de CFE, 2026).

### 3.2 Por qué las micro y pequeñas empresas de Durango

Son la mayor parte de la economía local: el 95 % de las 64,760 unidades económicas privadas son microempresas, y dan empleo al 42 % del personal ocupado (INEGI, 2025). Pagan la tarifa eléctrica de baja tensión y la tarifa comercial de agua, y solo cerca del 14.5 % usa dispositivos que se controlan a distancia. Las herramientas de gestión de energía que existen se diseñaron para edificios grandes y tienen un costo inicial alto (Srivastava, 2025), así que este grupo no cuenta con una opción a su medida.

### 3.3 Por qué agua, electricidad y gas LP juntos

Son los tres servicios que paga cualquier negocio, y comparten el mismo problema: el usuario solo conoce su consumo cuando llega el recibo. Atenderlos con un solo sistema permite, además, detectar fugas de agua y de gas, que significan pérdidas económicas y riesgos para las personas.

### 3.4 Por qué una maqueta de casa

Una vivienda tiene los mismos tres servicios que una empresa. En una maqueta se puede provocar una fuga o un consumo alto y mostrar cómo responde el sistema, con un costo mucho menor y sin poner en riesgo un negocio en operación. Después, con las tarifas y los consumos oficiales, lo que demuestra la maqueta se traduce a pesos para una empresa.

### 3.5 Aportes

- **Práctico:** una opción de bajo costo para que una micro o pequeña empresa vea y controle su consumo. En los edificios que usan sistemas de gestión de energía, el ahorro reportado va de 10 % a 25 % (Srivastava, 2025).
- **De información:** reúne, a partir de fuentes oficiales, lo que paga cada tipo de usuario de Durango por agua, luz y gas, y traduce las funciones de la maqueta a las tarifas de una empresa.
- **Ambiental y de seguridad:** menor consumo de energía y agua, y detección de fugas de gas. La digitalización puede reducir hasta 10 % el consumo de energía de los edificios residenciales y comerciales (IEA, 2017).

## 4. Delimitación

| Dimensión | Delimitación |
|---|---|
| **Espacial** | Ciudad de Victoria de Durango, Dgo. Tarifas de la división Norte de CFE, de Aguas del Municipio de Durango (AMD) y precio máximo de gas LP del municipio |
| **Población** | Micro y pequeñas empresas según la estratificación oficial (Secretaría de Economía, 2009). **Micro:** hasta 10 trabajadores y ventas anuales de hasta 4 millones de pesos. **Pequeña:** de 11 a 30 trabajadores en comercio, o de 11 a 50 en industria y servicios, con ventas de 4.01 a 100 millones de pesos |
| **Temporal** | Tarifas y precios vigentes en noviembre de 2026. Estadísticas más recientes disponibles: Censos Económicos 2024 (datos de 2023) y SENER (datos de 2024). La maqueta se desarrolla de noviembre de 2026 a la evaluación de InnovaTecNM |
| **Temática** | Consumo y gasto en agua, electricidad y gas LP. Monitoreo en tiempo real y automatización de respuestas: fugas, horario de operación, demanda máxima y alerta de gas |
| **Teórica** | Estructura tarifaria de CFE y AMD; gestión de energía en edificios (Lee y Cheng, 2016; Srivastava, 2025); retroalimentación del consumo (Darby, 2006) |
| **Demostración** | El sistema se demuestra en una maqueta de una casa. No se instala en un negocio en operación: su efecto en la empresa se estima con tarifas y consumos oficiales |
| **Fuera del alcance** | Medianas y grandes empresas, cuyos datos se usan solo como referencia de escala; tarifas eléctricas de media y alta tensión; gas natural entubado; y los demás módulos de la casa inteligente, como comida, dinero, control parental o transporte |

> [!note]- Criterios del planteamiento (Moreno Galindo, 2020)
> - **Relación entre variables (Kerlinger, 2002):** el sistema de monitoreo y automatización, por un lado, y el consumo y el gasto en servicios, por otro.
> - **Claridad y forma de pregunta (Kerlinger, 2002; Carrasco, 2009):** la sección 2 define sujeto, lugar y variables.
> - **Datos observables y medibles (Kerlinger, 2002):** m³, kWh, kW, kg y pesos.
> - **Conocimiento del tema (Carrasco, 2009):** la sección 1 usa datos oficiales de INEGI, SENER, CFE, CONAGUA y la Ley de Ingresos de Durango.
> - **Justificación (Carrasco, 2009):** la sección 3 explica por qué se estudia el problema, sin salir de las micro y pequeñas empresas de Durango.
> - **Delimitación (Carrasco, 2009):** la sección 4 lo acota en espacio, población, tiempo, tema y marco teórico.
> - **Coherencia (Carrasco, 2009):** las causas (1.2), la alternativa (1.4), las preguntas (2), la justificación (3) y la delimitación (4) tratan las mismas variables y el mismo grupo de empresas.
> - **Pendiente:** el blog cita a Kerlinger con el año 2002 (edición con Lee), pero un comentario lo fecha en 1975. Antes de entregar, hay que revisar qué edición se consultó.

## Referencias

- Agencia Internacional de Energía [IEA]. (2017). *Digitalisation and energy*. https://www.iea.org/reports/digitalisation-and-energy
- Carrasco Díaz, S. (2009). *Metodología de la investigación científica*. Editorial San Marcos.
- CFE. (2026). *Tarifas 1, PDBT, GDBT y GDMTO. Cuotas aplicables en noviembre de 2026, división Norte* [Consulta en línea]. https://app.cfe.mx/Aplicaciones/CCFE/Tarifas/TarifasCRENegocio/Negocio.aspx
- Comisión Nacional del Agua. (2007). *Manual de agua potable, alcantarillado y saneamiento: Datos básicos*. CONAGUA. https://www.conagua.gob.mx/conagua07/publicaciones/publicaciones/libros/05datosbasicos.pdf
- Congreso del Estado de Durango. (2025). *Anexo B de la Ley de Ingresos del Municipio de Durango, Dgo., para el ejercicio fiscal 2026: Aguas del Municipio de Durango (AMD)*. https://congresodurango.gob.mx/Archivos/LXX/LEYES-INGRESOS/2026/ANEXO%20B%20LEY%20DE%20INGRESOS%20MUNICIPIO%20DE%20DURANGO%202026.pdf
- Darby, S. (2006). *The effectiveness of feedback on energy consumption: A review for DEFRA of the literature on metering, billing and direct displays*. Environmental Change Institute, University of Oxford.
- INEGI. (2025, 24 de julio). *Censos Económicos (CE) 2024. Resultados definitivos: Durango* (Comunicado de prensa 89/25). https://www.inegi.org.mx/contenidos/saladeprensa/boletines/2025/ce/CE_2024_Def_Dgo.pdf
- Kerlinger, F. N. y Lee, H. B. (2002). *Investigación del comportamiento: métodos de investigación en ciencias sociales* (4.ª ed.). McGraw-Hill.
- Lee, D. y Cheng, C. (2016). Energy savings by energy management systems: A review. *Renewable and Sustainable Energy Reviews, 56*, 760-777. https://www.sciencedirect.com/science/article/abs/pii/S1364032115013349
- Milenio. (2026). *Precio del gas LP Coahuila: cuánto costará del 22 al 28 de noviembre* [Precios máximos de la CNE]. https://www.milenio.com/estados/precio-gas-lp-coahuila-cuanto-costara-22-al-28-noviembre
- Moreno Galindo, E. (2020, 1 de diciembre). Criterios para el planteamiento del problema en una investigación. *Metodología de investigación, pautas para hacer tesis*. https://tesis-investigacion-cientifica.blogspot.com/2013/08/criterios-para-plantear-el-problema.html
- Secretaría de Economía. (2009, 30 de junio). *Acuerdo por el que se establece la estratificación de las micro, pequeñas y medianas empresas*. Diario Oficial de la Federación. https://sidof.segob.gob.mx/notas/docFuente/5096849
- Secretaría de Energía. (2017). *Prospectiva de gas LP 2017-2031*. SENER. https://www.gob.mx/cms/uploads/attachment/file/325638/Prospectiva_de_Gas_LP_2017-2031.pdf
- Secretaría de Energía. (2025). *Informe pormenorizado sobre el desempeño y las tendencias de la industria eléctrica nacional 2024*. SENER. https://www.gob.mx/cms/uploads/attachment/file/1072207/Informe_Pormenorizado_sobre_el_Desempe_o_y_las_Tendencias_de_la_Industria_El_ctrica_Nacional_2024.pdf
- Srivastava, R. (2025). *Unlocking energy savings using building energy management control systems* (Topic Brief). American Council for an Energy-Efficient Economy. https://www.aceee.org/wp-content/uploads/2026/05/unlocking_energy_savings_using_building_energy_management_control_systems.pdf

> [!info]- Notas de respaldo
> Los cálculos y las fuentes completas están en [[De la casa a la empresa]], [[Gastos Mensuales De Vivienda en Durango]] y [[Gastos en servicios de las empresas en Durango]].
