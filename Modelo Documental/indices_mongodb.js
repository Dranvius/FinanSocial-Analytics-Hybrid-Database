// Indices MongoDB - FinanSocial Analytics
// Ejecutar con mongosh despues de crear las colecciones.

db = db.getSiblingDB("finansocial_digital");

// 1. Indice sobre clienteIdMysql para integrar usuarios digitales con clientes de MySQL.
db.usuarios_digitales.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_usuarios_cliente_mysql", unique: true }
);

db.eventos_navegacion.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_eventos_cliente_mysql" }
);

db.comentarios.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_comentarios_cliente_mysql" }
);

db.calificaciones.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_calificaciones_cliente_mysql" }
);

db.logs_acceso.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_logs_cliente_mysql" }
);

// 2. Indice sobre email para busquedas de usuario e inicio de sesion.
db.usuarios_digitales.createIndex(
  { email: 1 },
  { name: "idx_usuarios_email", unique: true }
);

// 3. Indice sobre fecha de evento para consultas por actividad reciente.
db.eventos_navegacion.createIndex(
  { fechaEvento: -1 },
  { name: "idx_eventos_fecha" }
);

// 4. Indice compuesto sobre clienteIdMysql y fechaEvento para historial digital por cliente.
db.eventos_navegacion.createIndex(
  { clienteIdMysql: 1, fechaEvento: -1 },
  { name: "idx_eventos_cliente_fecha" }
);

// 5. Indice sobre tipo de evento para analisis por accion digital.
db.eventos_navegacion.createIndex(
  { tipoEvento: 1 },
  { name: "idx_eventos_tipo" }
);

// 6. Indice sobre resultado de acceso para detectar fallos.
db.logs_acceso.createIndex(
  { resultado: 1 },
  { name: "idx_logs_resultado" }
);

// Indice compuesto adicional para la agregacion de accesos fallidos en ventanas de tiempo.
db.logs_acceso.createIndex(
  { resultado: 1, fechaAcceso: 1, clienteIdMysql: 1 },
  { name: "idx_logs_resultado_fecha_cliente" }
);

// 7. Indice de texto para comentarios y palabras clave.
db.comentarios.createIndex(
  {
    texto: "text",
    etiquetas: "text"
  },
  {
    name: "idx_comentarios_texto",
    default_language: "spanish"
  }
);

// Indices de apoyo para consultas e integracion por productos.
db.calificaciones.createIndex(
  { productoIdMysql: 1, fechaCalificacion: -1 },
  { name: "idx_calificaciones_producto_fecha" }
);

db.preferencias_usuario.createIndex(
  { clienteIdMysql: 1 },
  { name: "idx_preferencias_cliente", unique: true }
);

db.preferencias_usuario.createIndex(
  { categoriasInteres: 1 },
  { name: "idx_preferencias_categorias" }
);

db.alertas_digitales.createIndex(
  { clienteIdMysql: 1, fechaAlerta: -1 },
  { name: "idx_alertas_cliente_fecha" }
);

print("Indices MongoDB creados correctamente.");
