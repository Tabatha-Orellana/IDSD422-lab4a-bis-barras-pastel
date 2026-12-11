
<style>
@page {
  size: A4;
  margin: 10mm 12mm;
}

body {
  font-family: Arial, Helvetica, sans-serif;
  font-size: 9pt;
  line-height: 1.2;
  color: #222;
}

h1 {
  font-size: 15pt;
  color: #183153;
  margin: 0 0 7px;
  text-align: center;
}

h2 {
  font-size: 11pt;
  color: #183153;
  border-bottom: 1px solid #cbd5e1;
  padding-bottom: 3px;
  margin: 9px 0 5px;
  page-break-after: avoid;
  break-after: avoid;
}

h3 {
  font-size: 9.5pt;
  margin: 6px 0 3px;
  page-break-after: avoid;
  break-after: avoid;
}

p {
  margin: 4px 0;
  text-align: justify;
}

table {
  border-collapse: collapse;
  width: 100%;
  margin: 5px 0;
  font-size: 8.2pt;
}

th, td {
  padding: 3px 6px;
  border: 1px solid #cbd5e1;
}

th {
  background: #edf2f7;
}

.tabla-graficos {
  width: 100%;
  table-layout: fixed;
  border: none;
  margin: 5px 0;
  page-break-inside: avoid;
  break-inside: avoid;
}

.tabla-graficos tr {
  page-break-inside: avoid;
  break-inside: avoid;
}

.tabla-graficos td {
  width: 50%;
  vertical-align: top;
  border: none;
  padding: 3px 7px;
}

.tabla-graficos img {
  display: block;
  width: 245px;
  max-width: 100%;
  height: 145px;
  object-fit: contain;
  margin: 0 auto 4px;
}

.tabla-graficos p {
  font-size: 8pt;
  line-height: 1.18;
  text-align: justify;
  margin: 3px 0;
}

.datos {
  text-align: center;
  font-size: 8.5pt;
  line-height: 1.3;
  margin-bottom: 8px;
}

.salto {
  page-break-after: always;
  break-after: page;
}

.analisis {
  page-break-inside: avoid;
  break-inside: avoid;
}

.nota {
  font-size: 8.3pt;
  color: #444;
}
</style>

# Informe — Barras y pastel: reporte para gerencia

<div class="datos">

**Práctica guiada 4a-bis | RetailAndina S.A.**

**Asignatura:** Estadística y Programación para Ciencia de Datos I  
**Para:** Gerencia de RetailAndina S.A.  
**De:** Tabatha Peñaloza — Equipo de Business Intelligence  
**Fecha:** 10/12/2026  
**Repositorio:** https://github.com/Tabatha-Orellana/IDSD422-lab4a-bis-barras-pastel

</div>

## Resumen ejecutivo

Se analizaron 280 registros de ventas de cinco sucursales mediante Python y R. Se comparó la frecuencia de días registrados con el volumen de ventas en dólares. Sierra concentró el 60 % de los registros y el 51,85 % de las ventas totales; sin embargo, Costa presentó la mayor venta media por registro, con USD 2.212,36. Este análisis permite evaluar el desempeño considerando tanto la cantidad de registros como los ingresos obtenidos.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0,60 |
| Costa | 112 | 0,40 |
| **Total** | **280** | **1,00** |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Cuenca | 56 | 0,20 |
| Guayaquil Centro | 56 | 0,20 |
| Guayaquil Norte | 56 | 0,20 |
| Quito Norte | 56 | 0,20 |
| Quito Sur | 56 | 0,20 |
| **Total** | **280** | **1,00** |

Se comprobó que las frecuencias absolutas suman 280 y las relativas 1,00. Cada registro representa las ventas de una sucursal en una fecha. Por tanto, la frecuencia indica cuántos registros diarios existen, pero no cuánto dinero se vendió ni el rendimiento comercial.

## 2. Barras de días

<table class="tabla-graficos">
<tr>
<td>
<img src="figuras/barras_dias_region.png" width="245" height="145">
<p><strong>Figura 1. Días registrados por región.</strong> Sierra registró 168 observaciones (60 %) y Costa 112 (40 %). La diferencia se relaciona con la cantidad de sucursales. Se utilizaron título descriptivo, eje con unidades y escala desde cero.</p>
</td>
<td>
<img src="figuras/barras_dias_sucursal.png" width="245" height="145">
<p><strong>Figura 2. Días registrados por sucursal.</strong> Las cinco sucursales tuvieron 56 observaciones cada una (20 % del total). Las barras horizontales permiten leer los nombres completos y comparar las frecuencias desde cero.</p>
</td>
</tr>
</table>

<div class="salto"></div>

## 3. Días vs. volumen

| Región | Días | % días | Ventas (USD) | % volumen | Media (USD/registro) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60,00 | 266.792 | 51,85 | 1.588,05 |
| Costa | 112 | 40,00 | 247.784 | 48,15 | 2.212,36 |
| **Total** | **280** | **100,00** | **514.576** | **100,00** | **1.837,77** |

Sierra acumuló más registros y mayor volumen de ventas, con USD 266.792. En cambio, Costa obtuvo una media superior de USD 2.212,36 por registro, frente a USD 1.588,05 de Sierra. La diferencia fue aproximadamente de USD 624,31. Esto ocurre porque la frecuencia utiliza como base los registros diarios, mientras que el volumen considera los dólares vendidos.

## 4. Barras de volumen

<table class="tabla-graficos">
<tr>
<td>
<img src="figuras/barras_volumen_region.png" width="245" height="145">
<p><strong>Figura 3. Ventas totales por región.</strong> Sierra alcanzó USD 266.792 y Costa USD 247.784, con una diferencia de USD 19.008. Las barras están ordenadas por magnitud, expresadas en dólares y parten de cero.</p>
</td>
<td>
<img src="figuras/barras_volumen_sucursal.png" width="245" height="145">
<p><strong>Figura 4. Ventas totales por sucursal.</strong> Guayaquil Centro lideró con USD 130.917, seguido de Guayaquil Norte con USD 116.867. Cuenca obtuvo USD 72.471. Las barras horizontales ordenadas facilitan las comparaciones.</p>
</td>
</tr>
</table>

<div class="analisis">

**Análisis comparativo.** Aunque Sierra registró más días y mayores ventas totales, Costa obtuvo un promedio superior por registro diario. Esto demuestra que la cantidad de registros y el volumen de ventas son indicadores diferentes que deben interpretarse conjuntamente.

</div>

<div class="salto"></div>

## 5. Pasteles

<table class="tabla-graficos">
<tr>
<td>
<img src="figuras/pastel_dias_region.png" width="245" height="145">
<p><strong>Figura 5. Proporción de días por región.</strong> Sierra representa el 60 % de los 280 registros y Costa el 40 %. El pastel permite observar la composición del total, pero no aporta información distinta a las barras de frecuencia.</p>
</td>
<td>
<img src="figuras/pastel_volumen_sucursal.png" width="245" height="145">
<p><strong>Figura 6. Participación de ventas por sucursal.</strong> Guayaquil Centro aportó el 25,4 % de los USD 514.576 y Cuenca el 14,1 %. Las cinco porciones dificultan comparar valores cercanos; son preferibles las barras horizontales ordenadas.</p>
</td>
</tr>
</table>

Los gráficos circulares permiten observar la participación porcentual de cada categoría en un total, pero no siempre facilitan las comparaciones precisas. Por esta razón, las barras son más adecuadas cuando se necesita identificar diferencias de magnitud entre establecimientos.

## 6. Interpretación para gerencia

Costa presentó una venta media de USD 2.212,36 por registro diario, superior a los USD 1.588,05 de Sierra. Aunque Sierra registró más observaciones (168 frente a 112) y mayores ventas totales, Costa obtuvo un promedio superior porque sus ingresos se distribuyeron entre menos registros. Se recomienda evaluar conjuntamente las ventas totales y la media por sucursal-día para comparar el desempeño comercial.

**Conclusión.** Los resultados muestran que disponer de más registros no significa necesariamente vender más por registro. El análisis conjunto de frecuencias, porcentajes y ventas permite interpretar mejor las diferencias regionales durante el período estudiado.

<p class="nota"><strong>Implementación y bonus:</strong> El análisis se desarrolló y verificó tanto en Python (pandas y matplotlib) como en R (ggplot2, dplyr y scales), obteniendo resultados consistentes en ambos lenguajes. Los seis gráficos se generaron a partir de data/ventas_diarias.csv y se encuentran disponibles en figuras/.</p>
