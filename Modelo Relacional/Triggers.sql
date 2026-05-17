-- Trigger 1:
DELIMITER $$
CREATE TRIGGER trg_auditoria_transacciones
AFTER INSERT
ON transacciones
FOR EACH ROW
BEGIN
    INSERT INTO auditoria_transacciones (
        id_transaccion,
        accion,
        usuario_responsable,
        detalle,
        fecha_evento,
        ip_origen
    )
    VALUES (
        NEW.id_transaccion,
        'INSERT',
        CURRENT_USER(),
        CONCAT(
            'Nueva transacción registrada por valor de ',
            NEW.monto
        ),
        NOW(),
        '127.0.0.1'
    );
END $$
DELIMITER ;

INSERT INTO transacciones (id_cuenta,id_categoria,id_canal,id_beneficiario,tipo_transaccion,monto,descripcion,fecha_transaccion,estado)
VALUES (1,1,1,1,'Transferencia',250000,'Prueba trigger auditoría',NOW(),'completada'); 
SELECT *
FROM auditoria_transacciones
ORDER BY id_auditoria DESC
LIMIT 1;

-- Trigger 2:
DELIMITER $$

CREATE TRIGGER trg_update_clientes
BEFORE UPDATE
ON clientes
FOR EACH ROW
BEGIN
    SET NEW.updated_at = NOW();
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_update_cuentas
BEFORE UPDATE
ON cuentas
FOR EACH ROW
BEGIN
    SET NEW.updated_at = NOW();
END $$

DELIMITER ;

SELECT
id_cliente,
nombres,
telefono,
updated_at
FROM clientes
WHERE id_cliente = 1;

UPDATE clientes
SET telefono = '536363222'
WHERE id_cliente = 1;

SELECT
id_cliente,
nombres,
telefono,
updated_at
FROM clientes
WHERE id_cliente = 1;

-- Trigger 3:
DELIMITER $$

CREATE TRIGGER trg_prevenir_saldo_negativo
BEFORE UPDATE
ON cuentas
FOR EACH ROW
BEGIN
    IF NEW.saldo < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'No se permite saldo negativo en la cuenta';
    END IF;
END $$
DELIMITER ;


UPDATE cuentas

SET saldo = -50000

WHERE id_cuenta = 1;