-- 1. ÍNDICE SOBRE NÚMERO DE DOCUMENTO
CREATE INDEX idx_clientes_numero_documento
ON clientes(numero_documento);

EXPLAIN
SELECT
*
FROM clientes
WHERE numero_documento = '1025478963';


-- 2. ÍNDICE SOBRE CORREO ELECTRÓNICO
CREATE INDEX idx_clientes_correo
ON clientes(correo);

EXPLAIN
SELECT
*
FROM transacciones
WHERE fecha_transaccion >= '2026-01-01';

-- 3. ÍNDICE SOBRE FECHA DE TRANSACCIÓN

CREATE INDEX idx_transacciones_fecha
ON transacciones(fecha_transaccion);

EXPLAIN
SELECT
*
FROM transacciones
WHERE estado = 'completada'
AND fecha_transaccion >= '2026-01-01';

-- 4. ÍNDICE COMPUESTO SOBRE CUENTA Y FECHA
CREATE INDEX idx_transacciones_cuenta_fecha
ON transacciones(id_cuenta, fecha_transaccion);

EXPLAIN
SELECT
*
FROM transacciones
WHERE id_cuenta = 5
AND fecha_transaccion >= '2026-01-01';

-- 5. ÍNDICE COMPUESTO SOBRE ESTADO Y FECHA

CREATE INDEX idx_transacciones_estado_fecha
ON transacciones(estado, fecha_transaccion);

EXPLAIN
SELECT
*
FROM transacciones
WHERE id_categoria = 1;

-- 6. ÍNDICE SOBRE CATEGORÍA DE TRANSACCIÓN
CREATE INDEX idx_transacciones_categoria
ON transacciones(id_categoria);

EXPLAIN

SELECT
*
FROM transacciones
WHERE id_canal = 2;

-- 7. ÍNDICE SOBRE CANAL DE TRANSACCIÓN
CREATE INDEX idx_transacciones_canal
ON transacciones(id_canal);

EXPLAIN
SELECT * FROM  canales_transaccion WHERE id_canal= 2;
