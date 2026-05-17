
El análisis fue realizado utilizando EXPLAIN, herramienta de MySQL que permite visualizar el plan de ejecución de una consulta y comprender:

1. cómo accede MySQL a los datos,
2. qué índices utiliza,
3. cuántas filas analiza,
4. qué tan costosa puede ser una operación.

**EXPLAIN 1 – Búsqueda de clientes por documento**
Consulta analizada
EXPLAIN

SELECT *
FROM clientes
WHERE numero_documento = '1025478963';
Problema detectado antes del índice

Inicialmente, MySQL realizaba un recorrido completo de la tabla clientes (FULL TABLE SCAN) para localizar un cliente específico.

Esto implica que:

1. cada fila debía ser evaluada,
2. el costo crece proporcionalmente al tamaño de la tabla,
3. el rendimiento empeora conforme aumentan los registros.

En sistemas financieros reales esto es crítico, ya que:

* Búsquedas por documento son extremadamente frecuentes,
* especialmente en autenticación,
* consultas operativas,
* validaciones KYC,
* y procesos antifraude.

Índice que se implementao

CREATE INDEX idx_clientes_numero_documento
ON clientes(numero_documento);
Cambios observados en el plan de ejecución

Después del índice:

MySQL cambia de ALL a ref o const, el motor utiliza acceso indexado.Poe lo que
disminuye drásticamente el número de filas inspeccionada y reduce operaciones de lectura en disco.

Además:

el índice mejora tanto búsquedas exactas, como validaciones de existencia.

*Conclusión*

El índice sobre numero_documento es altamente eficiente porque:

la columna posee alta selectividad, los valores son prácticamente únicos,
y las búsquedas son exactas.

Es uno de los índices más importantes dentro del sistema financiero.

**EXPLAIN 2 – Consultas cronológicas sobre transacciones**

Consulta analizada
EXPLAIN

SELECT *
FROM transacciones
WHERE fecha_transaccion >= '2026-01-01';
Problema detectado antes del índice

Sin índice sobre fechas:

MySQL analizaba todas las transacciones registradas.
El filtro temporal se aplicaba después del escaneo completo.
El costo aumenta considerablemente con millones de movimientos.

Esto afecta:

1. reportes mensuales,
2. auditorías,
3. análisis históricos,
4. dashboards financieros,
5.  monitoreo operacional.

Índice implementado
CREATE INDEX idx_transacciones_fecha
ON transacciones(fecha_transaccion);
Cambios observados en el plan de ejecución

Después del índice:

MySQL utiliza range scan.
El motor accede únicamente al rango de fechas solicitado.
Se reducen lecturas innecesarias.
Mejora significativamente el tiempo de respuesta.

El índice también favorece:

* ordenamientos cronológicos,
* análisis temporales,
* y agregaciones mensuales.

*Conclusión* 

Los índices sobre fechas son fundamentales en sistemas transaccionales debido a que:

gran parte de los reportes financieros se construyen por periodos, las consultas históricas son frecuentes, y el crecimiento continuo de transacciones vuelve inviable el escaneo completo.


**EXPLAIN 3 – Consultas por estado y fecha**
Consulta analizada

EXPLAIN

SELECT *
FROM transacciones
WHERE estado = 'completada'
AND fecha_transaccion >= '2026-01-01';
Problema detectado antes del índice

Antes de optimizar:

MySQL realizaba múltiples filtros secuenciales. Primero analizaba registros completos. Luego aplicaba filtros sobre estado y fecha.

Esto generaba:

* mayor costo de CPU,
* mayor lectura de disco,
* tiempos más altos en reportes financieros.

Índice implementado

CREATE INDEX idx_transacciones_estado_fecha
ON transacciones(estado, fecha_transaccion);
Justificación del índice compuesto

El orden del índice fue diseñado de la siguiente manera:

(estado, fecha_transaccion)

porque MySQL aprovecha índices compuestos de izquierda a derecha.

Primero filtra: estado, y luego fecha.


Después del índice:

disminuye el número de filas inspeccionadas, mejorando el filtrado combinado, y MySQL evita escaneos innecesarios.

La consulta pasa a utilizar:

* acceso indexado compuesto,
* búsquedas más selectivas,
* menor costo estimado.

*Conclusión*

Los índices compuestos son especialmente útiles cuando:

1. múltiples columnas participan constantemente en filtros,
2. existe alta frecuencia de consultas combinadas,
3. el orden del índice coincide con el patrón de búsqueda.

En sistemas financieros esto es esencial para: monitoreo operacional, análisis de fraude,
conciliaciones, y reportes regulatorios.


**EXPLAIN 4 – Consultas por cuenta y fecha**

Consulta analizada
EXPLAIN

SELECT *
FROM transacciones
WHERE id_cuenta = 5
AND fecha_transaccion >= '2026-01-01';
Índice implementado
CREATE INDEX idx_transacciones_cuenta_fecha
ON transacciones(id_cuenta, fecha_transaccion);
Análisis técnico

Este índice optimiza consultas relacionadas con:

1. historial de movimientos por cuenta,
2. extractos bancarios,
3. seguimiento transaccional individual.

El índice compuesto permite:

localizar primero la cuenta, y posteriormente filtrar por rango temporal. Esto evita búsquedas masivas sobre toda la tabla transacciones.

*Conclusión*

Este tipo de índice es clave en aplicaciones bancarias donde:

* los usuarios consultan movimientos constantemente,
* el historial financiero crece rápidamente.

**Conclusión**

El uso de EXPLAIN permitió validar técnicamente el impacto de los índices implementados.

Las principales mejoras observadas fueron:

* reducción de escaneos completos (FULL TABLE SCAN),
* disminución de filas analizadas,
* uso eficiente de índices simples y compuestos,
* menor costo estimado de ejecución,
* mejor rendimiento en consultas críticas.

Además, el análisis demuestra que al crear índices sin estrategia puede ser inútil,
el orden de columnas en índices compuestos es determinante, y los índices deben responder a patrones reales de consulta.

La optimización realizada fortalece el rendimiento general del sistema financiero y mejora la escalabilidad ante grandes volúmenes de información.