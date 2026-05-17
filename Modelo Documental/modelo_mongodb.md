# Modelo documental MongoDB - FinanSocial Analytics

Base de datos propuesta: `finansocial_digital`

Este modelo almacena la actividad digital y semiestructurada de los clientes. La
integracion con MySQL se realiza por medio del campo `clienteIdMysql`, que
corresponde a `clientes.id_cliente` en la base relacional. Cuando el documento se
relaciona con productos financieros, se usa `productoIdMysql`, equivalente a
`productos_financieros.id_producto`.

## Criterio de diseno

MongoDB se usa para informacion flexible: dispositivos, sesiones, eventos de
navegacion, comentarios, calificaciones, preferencias y alertas. No se replica el
modelo relacional; se desnormalizan datos utiles para analisis digital, pero se
mantienen referencias logicas a MySQL para combinar resultados.

## Colecciones obligatorias

### 1. `usuarios_digitales`

Contiene el perfil digital principal de cada cliente.

Campos principales:

- `_id`: ObjectId generado por MongoDB.
- `clienteIdMysql`: identificador del cliente en MySQL.
- `nombreUsuario`: alias digital.
- `email`: correo del cliente.
- `estadoDigital`: activo, inactivo, bloqueado o en_revision.
- `fechaRegistro`: fecha de alta digital.
- `ultimaConexion`: ultima actividad conocida.
- `dispositivos`: arreglo embebido con dispositivos usados.
- `perfilDigital`: objeto anidado con ciudad, segmento, nivel de riesgo y canal preferido.
- `metodosAutenticacion`: arreglo con metodos como password, biometria u otp.

Se embeben los dispositivos porque pertenecen directamente al usuario digital y se
consultan junto al perfil.

### 2. `eventos_navegacion`

Registra acciones realizadas en canales digitales.

Campos principales:

- `clienteIdMysql`: referencia logica al cliente en MySQL.
- `nombreUsuario`: alias digital para lectura rapida.
- `fechaEvento`: fecha y hora del evento.
- `tipoEvento`: login, consulta_saldo, transferencia, pago_servicio, simulacion_credito, etc.
- `canal`: app_movil, web o web_movil.
- `dispositivo`: objeto embebido con tipo, sistema operativo y navegador.
- `metadata`: objeto flexible con datos como ruta, montoSimulado, productoIdMysql o beneficiario.
- `resultado`: exitoso, fallido, abandonado o pendiente.

Se separa de `usuarios_digitales` porque puede crecer rapidamente y requiere
indices por fecha, tipo y usuario.

### 3. `comentarios`

Almacena opiniones escritas por usuarios sobre la experiencia digital o productos.

Campos principales:

- `clienteIdMysql`
- `nombreUsuario`
- `productoIdMysql`: opcional cuando el comentario aplica a un producto financiero.
- `fechaComentario`
- `canal`
- `texto`
- `sentimiento`: positivo, neutro o negativo.
- `etiquetas`: arreglo de categorias como soporte, app, pagos, inversion.
- `moderacion`: objeto anidado con estado y revisor.

Esta coleccion permite busqueda textual y analisis de satisfaccion.

### 4. `calificaciones`

Guarda calificaciones numericas de productos o servicios digitales.

Campos principales:

- `clienteIdMysql`
- `productoIdMysql`
- `nombreProducto`
- `fechaCalificacion`
- `puntaje`: entero de 1 a 5.
- `criterios`: objeto embebido con facilidadUso, confianza, rapidez y soporte.
- `comentarioCorto`
- `origen`: app_movil, web o encuesta_email.

La referencia `productoIdMysql` permite comparar calificaciones digitales con uso
transaccional en MySQL.

### 5. `logs_acceso`

Registra accesos exitosos y fallidos.

Campos principales:

- `clienteIdMysql`
- `nombreUsuario`
- `fechaAcceso`
- `resultado`: exitoso, fallido o bloqueado.
- `motivoFallo`: campo opcional para accesos no exitosos.
- `ip`
- `ubicacion`: objeto con ciudad y pais.
- `dispositivo`: objeto con tipo, sistema operativo y navegador.
- `riesgo`: bajo, medio o alto.

Se usa para detectar patrones de riesgo, como varios intentos fallidos en 24 horas.

### 6. `preferencias_usuario`

Contiene preferencias digitales y comerciales.

Campos principales:

- `clienteIdMysql`
- `nombreUsuario`
- `categoriasInteres`: arreglo con inversiones, creditos, ahorro, pagos_digitales o seguridad.
- `notificaciones`: objeto con preferencias por canal.
- `limitesDigitales`: objeto con limites personalizados.
- `productosFavoritos`: arreglo con referencias a productos de MySQL.
- `actualizadoEn`

Se modela como documento por usuario porque normalmente se consulta y actualiza
como un bloque.

### 7. `alertas_digitales`

Registra alertas derivadas del comportamiento digital.

Campos principales:

- `clienteIdMysql`
- `nombreUsuario`
- `fechaAlerta`
- `tipoAlerta`: accesos_fallidos, cambio_dispositivo, comentario_negativo, actividad_inusual, etc.
- `severidad`: baja, media, alta o critica.
- `estado`: abierta, en_revision, cerrada o descartada.
- `evidencias`: arreglo embebido con eventos, logs o comentarios relacionados.
- `recomendacion`

Las evidencias se embeben porque hacen parte del contexto de la alerta y facilitan
la revision sin joins.

## Integracion con MySQL

Campo principal de integracion:

- MongoDB: `clienteIdMysql`
- MySQL: `clientes.id_cliente`

Campos secundarios de integracion:

- MongoDB: `productoIdMysql`
- MySQL: `productos_financieros.id_producto`

Ejemplo:

```javascript
{
  clienteIdMysql: 1,
  nombreUsuario: "laura.gomez",
  email: "laura.gomez@gmail.com",
  dispositivos: [
    {
      tipo: "mobile",
      sistemaOperativo: "Android",
      navegador: "Chrome",
      ultimaConexion: ISODate("2026-05-10T10:30:00Z")
    }
  ]
}
```

Con este diseno se pueden comparar clientes con mayor movimiento financiero en
MySQL contra usuarios con mayor actividad digital en MongoDB.
