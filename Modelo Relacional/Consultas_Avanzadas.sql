-- CONSULTA 1
SELECT 
    CONCAT(c.nombres, ' ', c.apellidos) AS nombre_completo,
    td.nombre AS tipo_documento,
    c.numero_documento,
    cu.numero_cuenta,
    tc.nombre AS tipo_cuenta,
    ct.nombre AS categoria_transaccion,
    canal.nombre AS canal_usado,
    t.monto AS valor_transaccion,
    t.fecha_transaccion,
    t.estado AS estado_transaccion
FROM clientes c
INNER JOIN tipos_documento td
    ON c.id_tipo_documento = td.id_tipo_documento

INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente

INNER JOIN tipos_cuenta tc
    ON cu.id_tipo_cuenta = tc.id_tipo_cuenta

INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta

INNER JOIN categorias_transaccion ct
    ON t.id_categoria = ct.id_categoria

INNER JOIN canales_transaccion canal
    ON t.id_canal = canal.id_canal

ORDER BY t.fecha_transaccion DESC;

-- CONSULTA 2
SELECT *
FROM (

    SELECT
        CONCAT(c.nombres, ' ', c.apellidos) AS cliente,

        COUNT(t.id_transaccion) AS cantidad_transacciones,

        SUM(t.monto) AS valor_total_movido,

        ROUND(AVG(t.monto), 2) AS promedio_por_transaccion,

        RANK() OVER (
            ORDER BY SUM(t.monto) DESC
        ) AS posicion_ranking

    FROM clientes c

    INNER JOIN cuentas cu
        ON c.id_cliente = cu.id_cliente

    INNER JOIN transacciones t
        ON cu.id_cuenta = t.id_cuenta

    WHERE t.estado = 'completada'

    GROUP BY
        c.id_cliente,
        c.nombres,
        c.apellidos

) AS ranking_clientes

WHERE posicion_ranking <= 10;

-- CONSULTA 3
WITH promedio_cliente AS (

    SELECT
        c.id_cliente,
        CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
        AVG(t.monto) AS promedio_transacciones

    FROM clientes c

    INNER JOIN cuentas cu
        ON c.id_cliente = cu.id_cliente

    INNER JOIN transacciones t
        ON cu.id_cuenta = t.id_cuenta

    WHERE t.estado = 'completada'

    GROUP BY c.id_cliente

)

SELECT
    pc.cliente,
    t.id_transaccion,
    t.monto AS valor_transaccion,
    ROUND(pc.promedio_transacciones,2) AS promedio_cliente,
    
    ROUND(
        ((t.monto - pc.promedio_transacciones)
        / pc.promedio_transacciones) * 100,
    2) AS porcentaje_superior

FROM promedio_cliente pc

INNER JOIN cuentas cu
    ON pc.id_cliente = cu.id_cliente

INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta

WHERE
    t.estado = 'completada'
    AND t.monto > (pc.promedio_transacciones * 1.5)

ORDER BY porcentaje_superior DESC;

-- CONSULTA 4
WITH resumen_mensual AS (

    SELECT

        YEAR(fecha_transaccion) AS anio,
        MONTH(fecha_transaccion) AS mes,

        COUNT(*) AS total_transacciones,

        SUM(
            CASE
                WHEN estado = 'completada'
                THEN 1
                ELSE 0
            END
        ) AS total_aprobado,

        SUM(
            CASE
                WHEN estado = 'anulada'
                THEN 1
                ELSE 0
            END
        ) AS total_rechazado,

        SUM(
            CASE
                WHEN estado = 'completada'
                THEN monto
                ELSE 0
            END
        ) AS valor_total_aprobado

    FROM transacciones

    GROUP BY
        YEAR(fecha_transaccion),
        MONTH(fecha_transaccion)

)

SELECT

    anio,
    mes,
    total_transacciones,
    total_aprobado,
    total_rechazado,
    valor_total_aprobado,

    ROUND(
        (
            (valor_total_aprobado -
            LAG(valor_total_aprobado)
            OVER (ORDER BY anio, mes))
            /
            LAG(valor_total_aprobado)
            OVER (ORDER BY anio, mes)
        ) * 100,
    2) AS variacion_porcentual

FROM resumen_mensual;

-- CONSULTA 5
SELECT
    cu.id_cuenta,
    cu.numero_cuenta,
    cu.saldo,
    cu.estado,

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente

FROM cuentas cu

INNER JOIN clientes c
    ON cu.id_cliente = c.id_cliente

LEFT JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
    AND t.fecha_transaccion >= NOW() - INTERVAL 60 DAY

WHERE
    cu.estado = 'activa'
    AND t.id_transaccion IS NULL;
    
-- CONSULTA 6

SELECT

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,

    COUNT(t.id_transaccion) AS cantidad_transacciones,

    IFNULL(SUM(t.monto),0) AS valor_total,

    CASE

        WHEN COUNT(t.id_transaccion) > 10
            AND SUM(t.monto) > 10000000
        THEN 'Alto valor'

        WHEN COUNT(t.id_transaccion) BETWEEN 5 AND 10
        THEN 'Medio valor'

        WHEN COUNT(t.id_transaccion) < 5
            AND COUNT(t.id_transaccion) > 0
        THEN 'Bajo valor'

        ELSE 'Sin actividad'

    END AS segmento_cliente

FROM clientes c

LEFT JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente

LEFT JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
    AND t.estado = 'completada'

GROUP BY
    c.id_cliente,
    c.nombres,
    c.apellidos

ORDER BY valor_total DESC;

-- CONSULTA 7
SELECT

    b.nombre AS beneficiario,

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente_registrador,

    COUNT(t.id_transaccion) AS cantidad_operaciones

FROM beneficiarios b

INNER JOIN clientes c
    ON b.id_cliente = c.id_cliente

INNER JOIN transacciones t
    ON b.id_beneficiario = t.id_beneficiario

WHERE
    t.tipo_transaccion IN ('Transferencia', 'Pago Servicios')

GROUP BY
    b.id_beneficiario,
    b.nombre,
    cliente_registrador

ORDER BY cantidad_operaciones DESC;

-- CONSULTA 8
SELECT

    numero_documento,
    correo,
    telefono,

    COUNT(*) AS cantidad_coincidencias

FROM clientes

GROUP BY
    numero_documento,
    correo,
    telefono

HAVING COUNT(*) > 1;