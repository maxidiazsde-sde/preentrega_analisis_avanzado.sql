# Análisis Avanzado de Ventas con SQL - Window Functions

## Descripción del proyecto

Este proyecto consiste en la creación de una consulta SQL avanzada para analizar el comportamiento de ventas de una empresa retail.

El objetivo es aplicar técnicas de análisis de datos utilizando **CTEs (Common Table Expressions)**, **Window Functions** y lógica condicional para obtener información estratégica sobre el rendimiento de ventas por mes y categoría de producto.

---

## Objetivo

Construir un reporte de análisis que permita:

* Identificar las ventas totales por mes y categoría.
* Obtener el ranking de categorías más vendidas dentro de cada período.
* Calcular la evolución acumulada de ventas por categoría.
* Comparar el rendimiento mensual contra el promedio histórico.
* Clasificar cada período como "Exitoso" o "Bajo el promedio".

---

## Tecnologías utilizadas

* PostgreSQL
* pgAdmin 4 / DBeaver
* SQL
* GitHub

---

## Estructura del análisis

La consulta fue desarrollada utilizando dos CTEs principales:

### 1. ventas_mensuales

Esta primera etapa realiza la preparación de los datos:

* Normaliza las fechas agrupándolas por mes mediante `DATE_TRUNC('month')`.
* Une las tablas de ventas, productos y categorías.
* Calcula la venta total mensual por categoría.

Resultado obtenido:

* Mes de venta.
* Categoría del producto.
* Total de ventas del período.

---

### 2. metricas_ventana

En esta etapa se aplican funciones de ventana para generar métricas avanzadas:

### Ranking de categorías

Se utiliza:

```sql
RANK() OVER(PARTITION BY mes ORDER BY venta_total_mes DESC)
```

Permite conocer qué categorías tuvieron mayor rendimiento dentro de cada mes.

---

### Venta acumulada

Se utiliza:

```sql
SUM(venta_total_mes) OVER(PARTITION BY categoria ORDER BY mes)
```

Permite observar cómo evolucionan las ventas acumuladas de cada categoría a través del tiempo.

---

### Promedio histórico

Se utiliza:

```sql
AVG(venta_total_mes) OVER(PARTITION BY categoria)
```

Calcula el promedio histórico de ventas para cada categoría.

---

## Clasificación del rendimiento

Mediante una condición `CASE WHEN` se compara la venta mensual contra el promedio histórico:

* **Exitoso:** cuando la venta del mes supera el promedio histórico.
* **Bajo el promedio:** cuando la venta del mes queda por debajo del promedio.

---

## Resultado final

El reporte generado contiene las siguientes columnas:

| Campo               | Descripción                             |
| ------------------- | --------------------------------------- |
| Mes                 | Período analizado                       |
| Categoría           | Categoría del producto vendido          |
| Venta total del mes | Facturación mensual de la categoría     |
| Ranking categoría   | Posición de la categoría dentro del mes |
| Venta acumulada     | Crecimiento histórico de ventas         |
| Resultado mes       | Comparación contra promedio histórico   |

---

## Archivo incluido

`preentrega_analisis_avanzado.sql`

Este archivo contiene la consulta completa con comentarios explicativos sobre cada sección del código.

---

## Autor

Maxi Diaz

Proyecto realizado como parte de la práctica de análisis avanzado de datos utilizando SQL.
