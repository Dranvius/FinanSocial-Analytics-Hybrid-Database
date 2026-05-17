 -- PROCEDIMIENTO ALMACENADO 1

DELIMITER $$

CREATE PROCEDURE sp_registrar_transaccion(

    IN p_id_cuenta INT,
    IN p_id_beneficiario INT,
    IN p_monto DECIMAL(15,2),
    IN p_id_categoria INT,
    IN p_id_canal INT,
    IN p_tipo_transaccion VARCHAR(50),
    IN p_descripcion VARCHAR(255)

)

BEGIN

    DECLARE v_saldo DECIMAL(15,2);
    DECLARE v_estado VARCHAR(20);
    DECLARE v_existe INT;
    DECLARE v_id_transaccion INT;

    START TRANSACTION;

    -- Validar existencia de cuenta

    SELECT COUNT(*)
    INTO v_existe
    FROM cuentas
    WHERE id_cuenta = p_id_cuenta;

    IF v_existe = 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La cuenta no existe';

    END IF;

    -- Obtener estado y saldo

    SELECT saldo, estado
    INTO v_saldo, v_estado
    FROM cuentas
    WHERE id_cuenta = p_id_cuenta;

    -- Validar cuenta activa

    IF v_estado <> 'activa' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La cuenta no está activa';

    END IF;

    -- Validar saldo suficiente

    IF p_tipo_transaccion IN ('Transferencia','Retiro','Pago Tarjeta')
        AND v_saldo < p_monto THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Saldo insuficiente';

    END IF;

    -- Insertar transacción

    INSERT INTO transacciones (

        id_cuenta,
        id_categoria,
        id_canal,
        id_beneficiario,
        tipo_transaccion,
        monto,
        descripcion,
        fecha_transaccion,
        estado

    )

    VALUES (

        p_id_cuenta,
        p_id_categoria,
        p_id_canal,
        p_id_beneficiario,
        p_tipo_transaccion,
        p_monto,
        p_descripcion,
        NOW(),
        'completada'

    );

    SET v_id_transaccion = LAST_INSERT_ID();

    -- Actualizar saldo

    UPDATE cuentas

    SET saldo = saldo - p_monto

    WHERE id_cuenta = p_id_cuenta;

    -- Registrar auditoría

    INSERT INTO auditoria_transacciones (

        id_transaccion,
        accion,
        usuario_responsable,
        detalle,
        fecha_evento,
        ip_origen

    )

    VALUES (

        v_id_transaccion,
        'CREACIÓN',
        'sp_registrar_transaccion',
        'Transacción registrada automáticamente',
        NOW(),
        '127.0.0.1'

    );

    COMMIT;

END $$

DELIMITER ;

SELECT * 
FROM transacciones
ORDER BY id_transaccion DESC
LIMIT 1;

-- PROCESO ALMACENADO 2:
DELIMITER $$
CREATE PROCEDURE sp_resumen_cliente(
    IN p_id_cliente INT
)
BEGIN
    SELECT
        c.id_cliente,
        CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
        c.correo,
        c.telefono,
        COUNT(DISTINCT cu.id_cuenta) AS total_cuentas,
        IFNULL(SUM(cu.saldo),0) AS saldo_total,
        COUNT(t.id_transaccion) AS total_transacciones_aprobadas,
        IFNULL(SUM(t.monto),0) AS valor_total_movido,
        MAX(t.fecha_transaccion) AS ultima_transaccion
    FROM clientes c
    LEFT JOIN cuentas cu
        ON c.id_cliente = cu.id_cliente
    LEFT JOIN transacciones t
        ON cu.id_cuenta = t.id_cuenta
        AND t.estado = 'completada'
    WHERE c.id_cliente = p_id_cliente
    GROUP BY
        c.id_cliente,
        c.nombres,
        c.apellidos,
        c.correo,
        c.telefono;
END $$
DELIMITER ;

-- PROCEDIMIENTO ALMACENADO 3:
DELIMITER $$
CREATE PROCEDURE sp_cambiar_estado_cuenta(
    IN p_id_cuenta INT,
    IN p_nuevo_estado VARCHAR(20)
)
BEGIN
    DECLARE v_existe INT;
    -- Validar cuenta existente
    SELECT COUNT(*)
    INTO v_existe
    FROM cuentas
    WHERE id_cuenta = p_id_cuenta;
    IF v_existe = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La cuenta no existe';
    END IF;
    -- Validar estados permitidos
    IF p_nuevo_estado NOT IN ('activa','bloqueada','cancelada') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Estado no permitido';
    END IF;
    -- Actualizar estado
    UPDATE cuentas
    SET estado = p_nuevo_estado
    WHERE id_cuenta = p_id_cuenta;
    -- Registrar auditoría
    INSERT INTO auditoria_transacciones (
        id_transaccion,
        accion,
        usuario_responsable,
        detalle,
        fecha_evento,
        ip_origen
    )
    VALUES (
        NULL,
        'ACTUALIZACIÓN',
        'sp_cambiar_estado_cuenta',
        CONCAT(
            'Cambio de estado de cuenta a: ',
            p_nuevo_estado
        ),
        NOW(),
        '127.0.0.1'
    );
END $$
DELIMITER ;

-- CORRECCION TABLA AUDITORIA 
ALTER TABLE auditoria_transacciones
MODIFY id_transaccion INT NULL;

SELECT
id_cuenta,
estado
FROM cuentas;

SELECT
id_cuenta,
estado
FROM cuentas
WHERE id_cuenta = 5;