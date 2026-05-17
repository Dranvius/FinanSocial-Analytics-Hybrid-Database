# FinanSocial Analytics - Taller Final de Bases de Datos Avanzadas

Proyecto academico aplicado que modela una plataforma financiera hibrida usando
MySQL y MongoDB. La solucion combina informacion transaccional estructurada con
actividad digital semiestructurada para generar consultas analiticas, alertas de
riesgo, segmentacion de clientes y recomendaciones personalizadas.

## Resumen ejecutivo

FinanSocial Analytics es una empresa ficticia que necesita entender tanto el
comportamiento financiero como la actividad digital de sus usuarios. Para resolver
este caso se construyo una arquitectura de datos hibrida:

- MySQL para clientes, cuentas, productos financieros, transacciones, pagos,
  beneficiarios y auditoria.
- MongoDB para usuarios digitales, eventos de navegacion, comentarios,
  calificaciones, logs de acceso, preferencias y alertas digitales.
- Integracion logica entre ambos motores usando `clienteIdMysql` y
  `productoIdMysql`.

El proyecto demuestra diseno relacional, modelado documental, consultas
avanzadas, procedimientos almacenados, triggers, indices, optimizacion y analisis
integrado de datos.

## Valor profesional del proyecto

Este repositorio evidencia habilidades relevantes para roles de analisis de datos,
ingenieria de datos, desarrollo backend y bases de datos:

- Modelamiento de datos relacionales normalizados.
- Diseno documental para datos flexibles y eventos digitales.
- SQL avanzado con joins, CTE, agregaciones, funciones de ventana y segmentacion.
- Automatizacion de reglas de negocio con procedimientos almacenados y triggers.
- Optimizacion mediante indices y analisis con `EXPLAIN`.
- Consultas MongoDB con filtros, arreglos, objetos anidados, busqueda textual y
  agregaciones.
- Integracion conceptual entre motores SQL y NoSQL.
- Documentacion tecnica organizada y reproducible.

## Tecnologias utilizadas

- MySQL 8 o superior.
- MongoDB 6 o superior.
- mongosh.
- SQL.
- JavaScript para scripts de MongoDB.
- Markdown para documentacion tecnica.

## Estructura del repositorio

```text
Taller_Final_BasesDatosAvanzadas_DavidMartinez/
|
|-- README.md
|-- Modelo Relacional/
|   |-- Diagrama_Relacional.pdf
|   |-- creacion_tablas.sql
|   |-- Insercion_tablas.sql
|   |-- Consultas_Avanzadas.sql
|   |-- Vistas.sql
|   |-- Proceso_Almacenado.sql
|   |-- Triggers.sql
|   `-- Indices.sql
|
|-- Modelo Documental/
|   |-- modelo_mongodb.md
|   |-- inserciones_mongodb.js
|   |-- consultas_mongodb.js
|   `-- indices_mongodb.js
|
|-- Integracion/
|   |-- consultas_integradas.md
|   `-- analisis_integracion.md
|
`-- Optimizacion/
    |-- explain.md
    `-- analisis_indices.md
```

## Modelo relacional en MySQL

El modelo relacional representa la operacion financiera principal. Incluye:

- Clientes y tipos de documento.
- Cuentas y tipos de cuenta.
- Productos financieros.
- Relacion cliente-producto.
- Transacciones, categorias y canales.
- Pagos.
- Beneficiarios.
- Auditoria de transacciones.

El diseno usa claves primarias, claves foraneas, restricciones `NOT NULL`,
`UNIQUE`, `CHECK`, estados controlados y campos de auditoria como `created_at` y
`updated_at`.

## Modelo documental en MongoDB

El modelo documental representa la actividad digital de los clientes. Incluye:

- `usuarios_digitales`
- `eventos_navegacion`
- `comentarios`
- `calificaciones`
- `logs_acceso`
- `preferencias_usuario`
- `alertas_digitales`

Los documentos incluyen arreglos, objetos anidados, campos opcionales, fechas,
dispositivos embebidos, preferencias y referencias logicas hacia MySQL mediante
`clienteIdMysql`.

## Datos incluidos

MySQL:

- 20 clientes.
- 30 cuentas.
- 8 productos financieros.
- 80 transacciones.
- 20 pagos.
- 15 beneficiarios.
- 30 registros de auditoria.

MongoDB:

- 20 usuarios digitales.
- 100 eventos de navegacion.
- 40 comentarios.
- 40 calificaciones.
- 54 logs de acceso.
- 20 documentos de preferencias.
- 15 alertas digitales.

## Como ejecutar MySQL

1. Crear la base de datos:

```sql
CREATE DATABASE gestion_financiera;
USE gestion_financiera;
```

2. Ejecutar los scripts en este orden:

```sql
SOURCE "Modelo Relacional/creacion_tablas.sql";
SOURCE "Modelo Relacional/Insercion_tablas.sql";
SOURCE "Modelo Relacional/Vistas.sql";
SOURCE "Modelo Relacional/Proceso_Almacenado.sql";
SOURCE "Modelo Relacional/Triggers.sql";
SOURCE "Modelo Relacional/Indices.sql";
SOURCE "Modelo Relacional/Consultas_Avanzadas.sql";
```

Nota: si el cliente MySQL no acepta rutas con espacios, ejecutar los archivos desde
la interfaz grafica o renombrar temporalmente las carpetas siguiendo el estandar
`modelo_relacional`.

## Como ejecutar MongoDB

Desde `mongosh`, ubicandose en la raiz del proyecto:

```javascript
load("Modelo Documental/inserciones_mongodb.js")
load("Modelo Documental/indices_mongodb.js")
load("Modelo Documental/consultas_mongodb.js")
```

Base de datos usada:

```javascript
finansocial_digital
```

## Consultas y analisis incluidos

MySQL:

- Detalle financiero completo.
- Ranking de clientes por movimiento financiero.
- Deteccion de comportamiento financiero inusual.
- Analisis mensual de transacciones.
- Cuentas sin movimiento reciente.
- Segmentacion de clientes.
- Beneficiarios mas frecuentes.
- Deteccion de posibles duplicados.

MongoDB:

- Usuarios activos en los ultimos 30 dias.
- Usuarios por dispositivo y navegador.
- Comentarios con palabras clave.
- Usuarios con multiples intentos fallidos.
- Preferencias por categoria.

Integracion:

- Clientes con mayor valor transaccional y mayor actividad digital.
- Clientes con transacciones rechazadas y accesos fallidos.
- Productos con mayor uso financiero y mejores calificaciones digitales.
- Recomendaciones personalizadas por comportamiento financiero y digital.

## Optimizacion

El proyecto incluye indices para mejorar consultas frecuentes:

- Documento y correo de clientes.
- Fecha de transaccion.
- Cuenta y fecha de transaccion.
- Estado y fecha de transaccion.
- Categoria y canal de transaccion.
- Cliente, email, fecha de evento, tipo de evento, resultado de acceso y texto en
  MongoDB.

La carpeta `Optimizacion` contiene el analisis de indices y planes de ejecucion.

## Integracion entre MySQL y MongoDB

La integracion se realiza mediante campos equivalentes:

```text
MySQL clientes.id_cliente                 = MongoDB clienteIdMysql
MySQL productos_financieros.id_producto   = MongoDB productoIdMysql
```

Esta estrategia permite cruzar datos financieros y digitales sin acoplar
fisicamente ambos motores. Es util para reportes analiticos, deteccion de riesgo,
segmentacion comercial y recomendaciones personalizadas.

## Posibles mejoras futuras

- Crear un dashboard con metricas financieras y digitales.
- Automatizar la integracion con un proceso ETL.
- Exponer consultas clave mediante una API REST.
- Agregar pruebas automatizadas de ejecucion de scripts.
- Normalizar nombres de carpetas al formato exacto solicitado por el enunciado.

## Autor

David Martinez  
Taller Final - Bases de Datos Avanzadas

## Estado del proyecto

Proyecto listo para revision academica y presentacion en portafolio. Los scripts
estan separados por responsabilidad y la documentacion explica el diseno,
ejecucion, optimizacion e integracion entre MySQL y MongoDB.
