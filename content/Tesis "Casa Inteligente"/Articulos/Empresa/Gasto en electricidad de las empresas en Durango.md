---
tags: [tesis, investigacion, empresa, electricidad, cfe, durango]
fecha: 2026-11-24
relacionado: "[[Gastos en servicios de las empresas en Durango]]"
---

# Gasto en electricidad de las empresas en Durango

> [!abstract] Resumen
> - **Precio por kWh:** un negocio pequeño de la ciudad de Durango (tarifa PDBT) paga **$3.558 por kWh desde el primero**, más **$111.37 fijos al mes**. Un hogar en tarifa 1 paga **$1.144** por sus primeros 75 kWh del mes (CFE, noviembre de 2026).
> - **Subsidio:** las tarifas domésticas están subsidiadas; las de negocio, no (SENER, 2025).
> - **Precio medio nacional:** un usuario comercial paga **$4.004 por kWh**, 2.6 veces lo que paga un hogar ($1.544).
> - **Consumo:** una empresa mediana consume en promedio **16,086 kWh al mes**, 106 veces lo que consume un hogar.
> - **Demanda:** en los negocios de más de 25 kW, CFE cobra también la **demanda en kW**, es decir, cuántos equipos funcionan al mismo tiempo. En un negocio de ejemplo, ese cargo es **la mitad del recibo**. Eso solo se controla midiendo y automatizando.

## 1. Tarifas para negocio en Durango

CFE asigna la tarifa según la tensión de suministro y la demanda del negocio. El municipio de Durango pertenece a la **división tarifaria Norte**. Estas son las cuotas oficiales de noviembre de 2026, sin IVA:

| Tarifa | Para quién | Cargo fijo | Energía | Distribución | Capacidad |
|---|---|---:|---:|---:|---:|
| **PDBT** | Baja tensión, hasta 25 kW: la mayoría de los comercios y oficinas pequeñas | $111.37/mes | **$3.558/kWh** | No aplica | No aplica |
| **GDBT** | Baja tensión, más de 25 kW: restaurantes, supermercados, talleres | $1,113.73/mes | $1.537/kWh | **$342.87/kW** | **$292.37/kW** |
| **GDMTO** | Media tensión, menos de 100 kW: industria pequeña y mediana | $1,113.73/mes | $1.202/kWh | **$72.92/kW** | **$299.58/kW** |
| *Tarifa 1 (hogar, para comparar)* | Uso doméstico | Mínimo de 25 kWh | $1.144 / $1.389 / $4.067 por bloque | No aplica | No aplica |

*Fuente: CFE, tarifas PDBT, GDBT, GDMTO y 1, división Norte, municipio de Durango, cuotas de noviembre de 2026 (app.cfe.mx).*

> [!important] La diferencia de fondo
> El kWh doméstico del bloque básico ($1.144) está **subsidiado**. Desde 2018, el gobierno aplica un factor de ajuste para mantener en términos reales las tarifas domésticas y agrícolas, que corresponden al 89.2 % de los usuarios. Entre diciembre de 2018 y diciembre de 2024, el consumo básico de la tarifa 1 subió **33.5 %**, prácticamente igual que la inflación (33.9 %) (SENER, 2025). Las tarifas de negocio no reciben ese apoyo.
>
> Solo el bloque excedente doméstico ($4.067, después de 280 kWh al bimestre) cuesta más que el PDBT. Un negocio, en cambio, paga $3.558 desde el primer kWh.

## 2. Precio y consumo medio por sector (datos nacionales)

| Sector | Usuarios | Precio medio (sin IVA) | Consumo medio | Recibo medio mensual (cálculo) |
|---|---:|---:|---:|---:|
| Doméstico | 43,729,099 | $1.544/kWh | 151 kWh/mes | $233 |
| **Comercial** | 4,532,876 | **$4.004/kWh** | 300 kWh/mes | **$1,201** |
| **Servicios** | 169,583 | **$4.242/kWh** | 1,780 kWh/mes | **$7,551** |
| **Empresa mediana** | 452,910 | $2.668/kWh | **16,086 kWh/mes** | **$42,917** |
| Gran industria | 873 | $2.069/kWh | 2,381,666 kWh/mes | $4.93 millones |

*Fuente: SENER (2025), Informe pormenorizado sobre el desempeño y las tendencias de la industria eléctrica nacional 2024, tabla 30, con datos de CFE. La última columna es un cálculo propio: precio medio × consumo medio.*

![[comparativo_precio_kwh.svg]]

![[comparativo_consumo_kwh.svg]]

![[comparativo_recibo_kwh.svg]]

> [!note] Lectura
> - El sector industrial tiene apenas el **0.91 %** de los usuarios, pero consume el **49.66 %** de la electricidad del país y genera el **56.95 %** del valor de las ventas de CFE (SENER, 2025).
> - Los hogares son el 89.14 % de los usuarios y consumen el 34.77 % de la electricidad.
>
> El dinero y la energía se concentran en las empresas.

## 3. Recibos de ejemplo en tarifa PDBT

**Método:** cargo fijo + kWh × $3.558, más 16 % de IVA. El consumo de 300 kWh es el promedio nacional del sector comercial (SENER, 2025). Con su factor de carga de 0.58 (CRE, 2024), un negocio en PDBT puede llegar a unos **10,440 kWh al mes** antes de rebasar los 25 kW.

| Usuario | Consumo mensual | Recibo mensual con IVA |
|---|---:|---:|
| Hogar promedio, tarifa 1 | 151 kWh | $256.15 |
| **Comercio promedio, PDBT** | 300 kWh | **$1,367.37** |
| Negocio con refrigeración, PDBT | 1,000 kWh | $4,256.47 |
| Negocio de mayor consumo, PDBT | 2,000 kWh | $8,383.75 |

![[empresa_recibo_pdbt.svg]]

## 4. La demanda: lo que el hogar no paga y la empresa sí

En GDBT, GDMTO y GDMTH, CFE cobra por kWh y también por **kW de demanda**:

- **Cómo se mide la demanda:** es el promedio de potencia en el **intervalo de 15 minutos** de mayor consumo del periodo. Cualquier fracción se cobra como kW completo (CFE, tarifa GDBT, numeral 5.3).
- **Distribución:** se cobra sobre la **menor** de dos cantidades: la demanda máxima medida en el mes, o un valor calculado con el consumo, que es kWh del mes ÷ (24 h × días × factor de carga). En GDBT, el factor de carga es **0.49** (CRE, 2024, tabla 2).
- **Capacidad:** se cobra con la demanda en horario de punta, o con el valor calculado a partir del consumo cuando no aplica.

En la práctica, encender al mismo tiempo el aire acondicionado, el compresor del refrigerador y el horno eleva el pico de 15 minutos, y ese pico se paga todo el mes.

### Ejemplo: negocio en GDBT con 9,000 kWh al mes y un pico de 24 kW

| Concepto | Cálculo | Importe |
|---|---|---:|
| Cargo fijo | | $1,113.73 |
| Energía | 9,000 kWh × $1.537 | $13,833.00 |
| Distribución | 24 kW × $342.87 | $8,228.88 |
| Capacidad | 25.5 kW × $292.37 (valor calculado con el consumo) | $7,458.42 |
| **Subtotal** | | **$30,634.03** |
| **Total con IVA** | | **$35,535.47** |

*Cálculo propio con las cuotas de CFE de noviembre de 2026. El valor calculado es 9,000 ÷ (24 × 30 × 0.49) = 25.5 kW.*

![[empresa_gdbt_desglose.svg]]

> [!tip] Lectura para el proyecto
> - **Demanda:** los cargos por demanda suman el **51 %** del subtotal. Si el sistema escalona los equipos y el pico baja de 24 a 20 kW, el negocio ahorra **$1,371 al mes** solo en distribución ($1,591 con IVA), **sin consumir un kWh menos**.
> - **Precio efectivo:** el kWh le cuesta en promedio **$3.40** antes de IVA, casi tres veces el bloque básico doméstico.
> - **Lo nuevo en la empresa:** cuándo se consume la energía importa tanto como cuánto se consume. Esto no existe en la tarifa doméstica, y solo se puede gestionar con medición en tiempo real y automatización.

## 5. Dónde se desperdicia la energía en un negocio

La literatura sobre sistemas de gestión de energía en edificios (BEMS) identifica las fuentes de ahorro que un sistema como el del proyecto puede atacar:

- **Equipos encendidos fuera de horario:** el sistema programa la climatización e iluminación para que funcionen solo cuando el local está ocupado (Srivastava, 2025).
- **Iluminación:** apagar o atenuar las luces en zonas desocupadas y aprovechar la luz natural ahorra **hasta 39 %** de la energía de iluminación (Lee y Cheng, 2016, citado en Srivastava, 2025).
- **Climatización:** ajustar los puntos de temperatura según la ocupación y escalonar los equipos ahorra **hasta 16 %** (Lee y Cheng, 2016).
- **Fallas no detectadas:** la detección automática de fallas logra una mediana de **8 % a 9 %** de ahorro anual (Kramer et al., 2020; Lin et al., 2020, citados en Srivastava, 2025).
- **Rango total:** con un sistema completo, los edificios reducen su consumo entre **10 % y 25 %** (Srivastava, 2025). En Estados Unidos, el promedio estimado es de 18 % en oficinas y 14 % en comercios (Perry, 2017).

Ver la comparación completa en [[De la casa a la empresa]].

## Referencias

- CFE. (2026). *Tarifas para negocio: PDBT, GDBT y GDMTO. Cuotas aplicables en noviembre de 2026, división Norte* [Consulta en línea]. https://app.cfe.mx/Aplicaciones/CCFE/Tarifas/TarifasCRENegocio/Negocio.aspx
- CFE. (2026). *Tarifa 1: servicio doméstico. Cuotas aplicables en noviembre de 2026* [Consulta en línea]. https://app.cfe.mx/Aplicaciones/CCFE/Tarifas/TarifasCRECasa/Tarifas/Tarifa1.aspx
- Comisión Reguladora de Energía. (2024). *Acuerdo A/158/2024 por el que se autoriza el cálculo y ajuste de tarifas finales que aplicará CFE Suministrador de Servicios Básicos* (Anexo Único, numeral 3.1.2, tabla 2: factores de carga). Diario Oficial de la Federación. https://dof.gob.mx/nota_detalle_popup.php?codigo=5747760
- Lee, D. y Cheng, C. (2016). Energy savings by energy management systems: A review. *Renewable and Sustainable Energy Reviews, 56*, 760-777. https://www.sciencedirect.com/science/article/abs/pii/S1364032115013349
- Perry, C. (2017). *Smart buildings: A deeper dive into market segments* (Informe A1703). American Council for an Energy-Efficient Economy. https://aceee.org/research-report/a1703
- Secretaría de Energía. (2025). *Informe pormenorizado sobre el desempeño y las tendencias de la industria eléctrica nacional 2024*. SENER. https://www.gob.mx/cms/uploads/attachment/file/1072207/Informe_Pormenorizado_sobre_el_Desempe_o_y_las_Tendencias_de_la_Industria_El_ctrica_Nacional_2024.pdf
- Srivastava, R. (2025). *Unlocking energy savings using building energy management control systems* (Topic Brief). American Council for an Energy-Efficient Economy. https://www.aceee.org/wp-content/uploads/2026/05/unlocking_energy_savings_using_building_energy_management_control_systems.pdf

*Consultado el 24 de noviembre de 2026. Las cuotas de CFE se leyeron directamente en su sitio oficial.*
