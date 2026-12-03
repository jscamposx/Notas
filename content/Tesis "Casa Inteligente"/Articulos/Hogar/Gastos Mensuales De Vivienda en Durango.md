---
tags: [tesis, investigacion, indice, durango, gastos-hogar]
fecha: 2026-11-24
---

# Gastos mensuales de vivienda en Durango

Esta nota reúne la investigación sobre lo que le cuesta a un hogar de Durango vivir cada mes. El proyecto **empieza por el hogar**: el sistema se construye y se demuestra en una **maqueta de una casa**. El argumento, en cambio, va dirigido a la **empresa**, donde el problema es crítico. Estas notas dan las cifras de la escala de la maqueta. Ver [[De la casa a la empresa]], [[Gastos en servicios de las empresas en Durango]] y el [[Planteamiento del problema]].

## Notas

| Nota | Dato clave |
|---|---|
| [[Gasto promedio en consumo de agua en Durango]] | Consumo doméstico de 195 L por persona al día (CONAGUA) y $16.55/m³ (tarifa oficial): al menos $381 al mes por hogar |
| [[Gasto promedio en consumo de luz en Durango]] | Tarifa 1: el kWh pasa de $1.144 a $4.067 después de 280 kWh al bimestre |
| [[Gasto promedio en consumo de gas en Durango]] | $21.99/kg: un cilindro de 20 kg cuesta $439.80 |
| [[Salario mínimo y canasta básica en Durango]] | Salario de $9,582.47 frente a una canasta alimentaria de $9,158.20 por hogar |
| [[Gasto promedio en alimentos en Durango]] | $4,641 al mes en comida; 28 % es comida preparada y el refresco de cola es el 4.º gasto en alimentos ($292 al mes) |
| [[Planteamiento del problema]] | Descripción, formulación, justificación y delimitación del problema: maqueta de casa, argumento dirigido a las micro y pequeñas empresas |

## Servicios del hogar en un mes

Hogar de 3.53 personas en la ciudad de Durango, con los consumos de referencia oficiales y precios de noviembre de 2026:

| Servicio | Supuesto | Gasto mensual |
|---|---|---:|
| Gas LP | 1 cilindro de 20 kg | $439.80 |
| Agua | 195 L/hab/día (CONAGUA, clase media), más saneamiento | $380.75 |
| Luz | 151 kWh al mes, consumo medio doméstico (SENER, 2025), tarifa 1, con IVA | $256.15 |
| **Total** | | **$1,076.71** |

![[servicios_mensuales.svg]]

En una vivienda de clase residencial (250 L de agua por persona al día) con 350 kWh de luz al bimestre, el total sube a unos **$1,297 al mes**: $440 de gas, $488 de agua y $369 de luz.

## Qué dice la ENIGH 2024 de Durango

- **Gasto corriente monetario** promedio por hogar: **$42,456 por trimestre**.
- **Vivienda y servicios de conservación, energía eléctrica y combustibles:** **$2,978 por trimestre**, el 7.0 % del gasto. Incluye renta, predial, agua, luz y gas.
- El mismo rubro a nivel nacional es de $4,346 por trimestre ($5,006 en zonas urbanas y $1,781 en rurales).

![[enigh_vivienda_comparacion.svg]]

![[enigh_durango_rubros.svg]]

*Fuentes: INEGI (2025), ENIGH 2024, presentación de resultados de Durango y reporte de resultados nacional. Las demás fuentes están en cada nota.*

## Gráficas

Las gráficas están en `Articulos/Graficas/` en formato SVG y se ven en Obsidian con fondo blanco, en tema claro u oscuro. Las genera `Graficas/generar_graficas.py`, que no necesita librerías externas. Si cambian los precios, se editan las cifras al inicio de cada sección del script y se vuelven a generar con:

```bash
python3 Graficas/generar_graficas.py Graficas
```
