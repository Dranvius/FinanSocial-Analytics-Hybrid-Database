-- Vista 1

CREATE VIEW vw_detalle_transacciones AS

SELECT

    t.id_transaccion,

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,

    td.nombre AS tipo_documento,
    c.numero_documento,

    cu.numero_cuenta,

    tc.nombre AS tipo_cuenta,

    ct.nombre AS categoria_transaccion,

    canal.nombre AS canal_transaccion,

    t.tipo_transaccion,
    t.monto,
    t.descripcion,
    t.fecha_transaccion,
    t.estado

FROM transacciones t

INNER JOIN cuentas cu
    ON t.id_cuenta = cu.id_cuenta

INNER JOIN clientes c
    ON cu.id_cliente = c.id_cliente

INNER JOIN tipos_documento td
    ON c.id_tipo_documento = td.id_tipo_documento

INNER JOIN tipos_cuenta tc
    ON cu.id_tipo_cuenta = tc.id_tipo_cuenta

INNER JOIN categorias_transaccion ct
    ON t.id_categoria = ct.id_categoria

INNER JOIN canales_transaccion canal
    ON t.id_canal = canal.id_canal;

select * from vw_detalle_transacciones;

-- vista 2
CREATE VIEW vw_resumen_cliente AS

SELECT

    c.id_cliente,

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,

    COUNT(DISTINCT cu.id_cuenta) AS total_cuentas,

    COUNT(DISTINCT cp.id_producto) AS total_productos_financieros,

    COUNT(DISTINCT t.id_transaccion) AS total_transacciones_aprobadas,

    IFNULL(SUM(t.monto),0) AS valor_total_movido,

    MAX(t.fecha_transaccion) AS ultima_transaccion

FROM clientes c

LEFT JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente

LEFT JOIN cliente_producto cp
    ON c.id_cliente = cp.id_cliente

LEFT JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
    AND t.estado = 'completada'

GROUP BY
    c.id_cliente,
    c.nombres,
    c.apellidos;
    
select * from vw_resumen_cliente;

-- vista 3

CREATE VIEW vw_alertas_financieras AS

SELECT

    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,

    cu.numero_cuenta,

    t.id_transaccion,

    t.tipo_transaccion,

    t.monto,

    t.fecha_transaccion,

    t.estado,

    CASE

        WHEN t.monto > 1000000
        THEN 'Transacción de alto valor'

        WHEN t.estado = 'anulada'
        THEN 'Transacción rechazada o anulada'

        WHEN (
            SELECT COUNT(*)
            FROM transacciones t2
            WHERE t2.id_cuenta = t.id_cuenta
            AND DATE(t2.fecha_transaccion) = DATE(t.fecha_transaccion)
        ) >= 3
        THEN 'Múltiples transacciones en un día'

        ELSE 'Actividad normal'

    END AS tipo_alerta

FROM transacciones t

INNER JOIN cuentas cu
    ON t.id_cuenta = cu.id_cuenta

INNER JOIN clientes c
    ON cu.id_cliente = c.id_cliente

WHERE
    t.monto > 1000000
    OR t.estado = 'anulada'
    OR (
        SELECT COUNT(*)
        FROM transacciones t2
        WHERE t2.id_cuenta = t.id_cuenta
        AND DATE(t2.fecha_transaccion) = DATE(t.fecha_transaccion)
    ) >= 3;
select * from vw_alertas_financieras;
