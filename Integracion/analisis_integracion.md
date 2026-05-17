# Analisis de integracion MySQL + MongoDB

## Enfoque general

La solucion usa MySQL para la informacion financiera estructurada y MongoDB para
actividad digital flexible. La integracion no requiere una conexion automatica
entre motores; se logra mediante identificadores compartidos que permiten cruzar
resultados en reportes, tableros o procesos analiticos.

## Campos de integracion

| Concepto | MySQL | MongoDB | Uso |
| --- | --- | --- | --- |
| Cliente | `clientes.id_cliente` | `clienteIdMysql` | Relacionar datos financieros con actividad digital. |
| Producto financiero | `productos_financieros.id_producto` | `productoIdMysql` | Comparar uso transaccional con calificaciones digitales. |
| Correo | `clientes.correo` | `usuarios_digitales.email` | Validacion secundaria de identidad digital. |

El campo principal debe ser `clienteIdMysql`, porque es estable, numerico y no
depende de cambios en correo, telefono o nombre del cliente.

## Flujo analitico recomendado

1. Ejecutar consultas agregadas en MySQL para obtener comportamiento financiero:
   transacciones completadas, anuladas, valor acumulado, saldos y productos.
2. Ejecutar agregaciones en MongoDB para obtener comportamiento digital:
   eventos, accesos fallidos, comentarios, preferencias y calificaciones.
3. Cruzar ambos resultados por `id_cliente = clienteIdMysql`.
4. Clasificar clientes o productos segun reglas de negocio.
5. Generar alertas, recomendaciones o segmentos comerciales.

## Casos de uso integrados

### Riesgo

Un cliente con transacciones anuladas o pendientes en MySQL y multiples accesos
fallidos en MongoDB puede representar intento de fraude, toma de cuenta o error
operativo. La accion recomendada es crear una alerta de severidad alta, pedir
verificacion de identidad y revisar las ultimas transacciones.

### Fidelizacion

Un cliente con alto valor movido en MySQL y alta frecuencia de eventos digitales
en MongoDB es un usuario rentable y digitalmente activo. Puede recibir beneficios
premium, limites mayores o productos de inversion.

### Recomendaciones

Las preferencias guardadas en MongoDB permiten personalizar ofertas segun el
comportamiento financiero de MySQL. Por ejemplo, un cliente con saldo alto y
preferencia por inversiones puede recibir recomendacion de CDT o fondo digital.

### Calidad de producto

Las transacciones por producto en MySQL muestran uso real. Las calificaciones en
MongoDB muestran percepcion del usuario. Si un producto tiene alto uso y baja
calificacion, se debe priorizar mejora de experiencia. Si tiene alto uso y alta
calificacion, es candidato a campanas comerciales.

## Ventajas del diseno

- Mantiene integridad financiera en MySQL.
- Evita forzar datos digitales flexibles dentro de tablas relacionales.
- Permite documentos embebidos para dispositivos, preferencias y evidencias.
- Facilita indices especializados para busqueda por fecha, texto y usuario.
- Conserva trazabilidad entre motores usando identificadores comunes.

## Riesgos y controles

- Riesgo: datos duplicados entre motores.
  Control: usar `clienteIdMysql` como identificador maestro y `email` solo como
  validacion secundaria.

- Riesgo: cambios de correo del cliente.
  Control: actualizar `usuarios_digitales.email`, pero mantener estable
  `clienteIdMysql`.

- Riesgo: consultas lentas por grandes volumenes de eventos.
  Control: indices sobre `fechaEvento`, `clienteIdMysql`, `tipoEvento` y
  combinaciones de fecha con cliente.

- Riesgo: busqueda lenta en comentarios.
  Control: indice de texto sobre `texto` y `etiquetas`.

## Conclusion

La integracion propuesta permite analizar comportamiento financiero y digital sin
mezclar responsabilidades entre motores. MySQL conserva la consistencia
transaccional; MongoDB aporta flexibilidad para eventos, logs, comentarios y
preferencias. En conjunto, ambos modelos permiten alertas de riesgo,
segmentacion, recomendaciones personalizadas y analisis de productos.
