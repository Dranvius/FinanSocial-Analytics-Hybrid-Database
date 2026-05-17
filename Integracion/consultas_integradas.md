# Consultas integradas MySQL + MongoDB

La integracion entre las dos bases no se automatiza con una conexion directa. Se
realiza de forma conceptual y analitica usando campos equivalentes:

- MySQL: `clientes.id_cliente`
- MongoDB: `clienteIdMysql`
- MySQL: `productos_financieros.id_producto`
- MongoDB: `productoIdMysql`

## Pregunta integrada 1

### Cuales son los clientes con mayor valor transaccional en MySQL y mayor actividad digital en MongoDB?

Consulta MySQL para obtener movimiento financiero:

```sql
SELECT
    c.id_cliente,
    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
    COUNT(t.id_transaccion) AS cantidad_transacciones,
    SUM(t.monto) AS valor_total_movido
FROM clientes c
INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
WHERE t.estado = 'completada'
GROUP BY c.id_cliente, c.nombres, c.apellidos
ORDER BY valor_total_movido DESC
LIMIT 10;
```

Consulta MongoDB para obtener actividad digital:

```javascript
db.eventos_navegacion.aggregate([
  {
    $group: {
      _id: "$clienteIdMysql",
      nombreUsuario: { $first: "$nombreUsuario" },
      totalEventos: { $sum: 1 },
      ultimaActividad: { $max: "$fechaEvento" }
    }
  },
  { $sort: { totalEventos: -1 } },
  { $limit: 10 }
]);
```

Campo de relacion: `clientes.id_cliente = eventos_navegacion.clienteIdMysql`.

Resultado esperado: identificar clientes que aparecen en ambos rankings. Por
ejemplo, clientes con muchas transacciones completadas y muchos eventos digitales
son usuarios de alto valor y alta adopcion digital. Estos clientes pueden recibir
beneficios, productos premium o campanas de fidelizacion.

## Pregunta integrada 2

### Que clientes tienen muchas transacciones rechazadas y tambien multiples accesos fallidos?

Consulta MySQL para transacciones no exitosas:

```sql
SELECT
    c.id_cliente,
    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
    COUNT(t.id_transaccion) AS transacciones_rechazadas,
    SUM(t.monto) AS valor_rechazado
FROM clientes c
INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
WHERE t.estado IN ('anulada', 'pendiente')
GROUP BY c.id_cliente, c.nombres, c.apellidos
HAVING COUNT(t.id_transaccion) >= 2
ORDER BY transacciones_rechazadas DESC, valor_rechazado DESC;
```

Consulta MongoDB para accesos fallidos:

```javascript
db.logs_acceso.aggregate([
  {
    $match: {
      resultado: "fallido",
      fechaAcceso: {
        $gte: new Date("2026-05-12T00:00:00Z"),
        $lt: new Date("2026-05-13T00:00:00Z")
      }
    }
  },
  {
    $group: {
      _id: "$clienteIdMysql",
      nombreUsuario: { $first: "$nombreUsuario" },
      intentosFallidos: { $sum: 1 },
      ips: { $addToSet: "$ip" }
    }
  },
  { $match: { intentosFallidos: { $gt: 3 } } },
  { $sort: { intentosFallidos: -1 } }
]);
```

Campo de relacion: `clientes.id_cliente = logs_acceso.clienteIdMysql`.

Analisis de riesgo: si un cliente tiene movimientos anulados o pendientes en MySQL
y, al mismo tiempo, multiples accesos fallidos en MongoDB, puede existir riesgo de
fraude, intento de toma de cuenta o uso no autorizado. La alerta recomendada es
bloqueo preventivo del canal digital, verificacion de identidad y revision manual
de las transacciones recientes.

## Pregunta integrada 3

### Que productos financieros tienen mas uso transaccional y mejores calificaciones digitales?

Consulta MySQL para uso transaccional por producto:

```sql
SELECT
    pf.id_producto,
    pf.nombre_producto,
    COUNT(t.id_transaccion) AS total_transacciones,
    SUM(t.monto) AS valor_total
FROM productos_financieros pf
INNER JOIN cliente_producto cp
    ON pf.id_producto = cp.id_producto
INNER JOIN clientes c
    ON cp.id_cliente = c.id_cliente
INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
WHERE t.estado = 'completada'
GROUP BY pf.id_producto, pf.nombre_producto
ORDER BY total_transacciones DESC, valor_total DESC;
```

Consulta MongoDB para calificacion por producto:

```javascript
db.calificaciones.aggregate([
  {
    $group: {
      _id: "$productoIdMysql",
      nombreProducto: { $first: "$nombreProducto" },
      promedioCalificacion: { $avg: "$puntaje" },
      totalCalificaciones: { $sum: 1 }
    }
  },
  {
    $match: {
      promedioCalificacion: { $gte: 4 }
    }
  },
  { $sort: { promedioCalificacion: -1, totalCalificaciones: -1 } }
]);
```

Campo de relacion: `productos_financieros.id_producto =
calificaciones.productoIdMysql`.

Resultado esperado: productos con alto uso financiero y buena valoracion digital.
Estos productos son candidatos para campanas comerciales o para priorizar mejoras
de experiencia, porque combinan adopcion transaccional y satisfaccion digital.

## Pregunta integrada 4

### Que clientes deberian recibir una recomendacion personalizada?

Regla 1: cliente con muchas transferencias y preferencia por pagos digitales.

MySQL:

```sql
SELECT
    c.id_cliente,
    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
    COUNT(t.id_transaccion) AS total_transferencias
FROM clientes c
INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
INNER JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
WHERE t.tipo_transaccion = 'Transferencia'
  AND t.estado = 'completada'
GROUP BY c.id_cliente, c.nombres, c.apellidos
HAVING COUNT(t.id_transaccion) >= 2;
```

MongoDB:

```javascript
db.preferencias_usuario.find(
  { categoriasInteres: "pagos_digitales" },
  { _id: 0, clienteIdMysql: 1, nombreUsuario: 1, categoriasInteres: 1 }
);
```

Recomendacion: ofrecer pagos automaticos, paquetes de transferencias o aumento de
limites digitales.

Regla 2: cliente con alto saldo y preferencia de inversion.

MySQL:

```sql
SELECT
    c.id_cliente,
    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
    SUM(cu.saldo) AS saldo_total
FROM clientes c
INNER JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
WHERE cu.estado = 'activa'
GROUP BY c.id_cliente, c.nombres, c.apellidos
HAVING SUM(cu.saldo) >= 5000000;
```

MongoDB:

```javascript
db.preferencias_usuario.find(
  { categoriasInteres: "inversiones" },
  { _id: 0, clienteIdMysql: 1, nombreUsuario: 1, productosFavoritos: 1 }
);
```

Recomendacion: ofrecer CDT, fondo de inversion digital o asesoria de portafolio.

Regla 3: cliente con baja actividad y comentarios negativos.

MySQL:

```sql
SELECT
    c.id_cliente,
    CONCAT(c.nombres, ' ', c.apellidos) AS cliente,
    COUNT(t.id_transaccion) AS transacciones_completadas
FROM clientes c
LEFT JOIN cuentas cu
    ON c.id_cliente = cu.id_cliente
LEFT JOIN transacciones t
    ON cu.id_cuenta = t.id_cuenta
   AND t.estado = 'completada'
GROUP BY c.id_cliente, c.nombres, c.apellidos
HAVING COUNT(t.id_transaccion) < 3;
```

MongoDB:

```javascript
db.comentarios.find(
  { sentimiento: "negativo" },
  { _id: 0, clienteIdMysql: 1, nombreUsuario: 1, texto: 1, fechaComentario: 1 }
);
```

Recomendacion: contactar al cliente con soporte preventivo, revisar la causa de la
insatisfaccion y ofrecer educacion digital o beneficios de reactivacion.

## Conclusiones de integracion

La integracion permite unir datos financieros confiables de MySQL con senales de
comportamiento digital de MongoDB. El campo `clienteIdMysql` mantiene la trazabilidad
entre motores sin duplicar todo el modelo relacional. El campo `productoIdMysql`
habilita analisis de productos financieros combinando uso real y percepcion del
usuario. Esta estrategia es suficiente para reportes analiticos, alertas de riesgo
y recomendaciones personalizadas.
