-- =====================================================
-- PRE-ENTREGA ANALISIS AVANZADO
-- Window Functions + CTEs
-- Proyecto Retail
-- =====================================================


-- CTE 1:
-- Agrupa las ventas por mes y categoría

WITH ventas_mensuales AS (

    SELECT

        DATE_TRUNC('month', v.fecha) AS mes,

        c.nombre_categoria AS categoria,

        SUM(v.monto_total) AS venta_total_mes


    FROM ventas v

    INNER JOIN productos p
        ON v.id_producto = p.id_producto

    INNER JOIN categorias c
        ON p.id_categoria = c.id_categoria


    GROUP BY
        DATE_TRUNC('month', v.fecha),
        c.nombre_categoria

),


-- CTE 2:
-- Calcula ranking, acumulado y promedio histórico

metricas_ventana AS (

    SELECT

        mes,

        categoria,

        venta_total_mes,


        -- Ranking de categorías más vendidas por mes

        RANK() OVER(
            PARTITION BY mes
            ORDER BY venta_total_mes DESC
        ) AS ranking_categoria,


        -- Acumulado de ventas de cada categoría

        SUM(venta_total_mes) OVER(
            PARTITION BY categoria
            ORDER BY mes
        ) AS venta_acumulada,


        -- Promedio histórico de ventas por categoría

        AVG(venta_total_mes) OVER(
            PARTITION BY categoria
        ) AS promedio_categoria


    FROM ventas_mensuales

)


-- Consulta final:
-- Clasifica el rendimiento del mes

SELECT

    mes,

    categoria,

    venta_total_mes,

    ranking_categoria,

    venta_acumulada,


    CASE

        WHEN venta_total_mes > promedio_categoria
            THEN 'Exitoso'

        ELSE 'Bajo el promedio'

    END AS resultado_mes


FROM metricas_ventana


ORDER BY
    mes,
    ranking_categoria;
