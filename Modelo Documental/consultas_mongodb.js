// Consultas avanzadas MongoDB - FinanSocial Analytics
// Ejecutar despues de inserciones_mongodb.js

db = db.getSiblingDB("finansocial_digital");

function mostrarTitulo(titulo) {
  print("\n============================================================");
  print(titulo);
  print("============================================================");
}

// Consulta 1 - Usuarios digitales activos en los ultimos 30 dias
const fechaReferencia = new Date("2026-05-17T00:00:00Z");
const hace30Dias = new Date(fechaReferencia);
hace30Dias.setUTCDate(hace30Dias.getUTCDate() - 30);

mostrarTitulo("Consulta 1 - Usuarios digitales activos en los ultimos 30 dias");
db.usuarios_digitales.find(
  {
    $or: [
      { ultimaConexion: { $gte: hace30Dias } },
      { "dispositivos.ultimaConexion": { $gte: hace30Dias } }
    ]
  },
  {
    _id: 0,
    clienteIdMysql: 1,
    nombreUsuario: 1,
    email: 1,
    estadoDigital: 1,
    ultimaConexion: 1,
    "perfilDigital.canalPreferido": 1
  }
).sort({ ultimaConexion: -1 }).forEach(printjson);

// Consulta 2 - Usuarios que acceden desde mobile con navegadores especificos
mostrarTitulo("Consulta 2 - Usuarios por dispositivo mobile y navegador");
db.usuarios_digitales.find(
  {
    dispositivos: {
      $elemMatch: {
        tipo: "mobile",
        navegador: { $in: ["Chrome", "Safari"] }
      }
    }
  },
  {
    _id: 0,
    clienteIdMysql: 1,
    nombreUsuario: 1,
    email: 1,
    dispositivos: 1
  }
).sort({ clienteIdMysql: 1 }).forEach(printjson);

// Consulta 3 - Comentarios con palabras clave de experiencia o riesgo
mostrarTitulo("Consulta 3 - Comentarios con palabras clave");
db.comentarios.find(
  {
    texto: {
      $regex: /(problema|error|demora|excelente|recomendacion)/i
    }
  },
  {
    _id: 0,
    clienteIdMysql: 1,
    nombreUsuario: 1,
    fechaComentario: 1,
    sentimiento: 1,
    texto: 1,
    etiquetas: 1
  }
).sort({ fechaComentario: -1 }).forEach(printjson);

// Alternativa usando indice de texto, si ya se ejecuto indices_mongodb.js.
// Esta validacion evita error si primero se prueban las consultas y luego los indices.
if (db.comentarios.getIndexes().some(indice => indice.name === "idx_comentarios_texto")) {
  mostrarTitulo("Consulta 3 alternativa - Busqueda textual con indice");
  db.comentarios.find(
    { $text: { $search: "problema error demora excelente recomendacion" } },
    {
      _id: 0,
      clienteIdMysql: 1,
      nombreUsuario: 1,
      texto: 1,
      score: { $meta: "textScore" }
    }
  ).sort({ score: { $meta: "textScore" } }).forEach(printjson);
}

// Consulta 4 - Usuarios con mas de tres accesos fallidos en una ventana de 24 horas
mostrarTitulo("Consulta 4 - Usuarios con mas de tres accesos fallidos en 24 horas");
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
      _id: {
        clienteIdMysql: "$clienteIdMysql",
        nombreUsuario: "$nombreUsuario"
      },
      intentosFallidos: { $sum: 1 },
      primeraFalla: { $min: "$fechaAcceso" },
      ultimaFalla: { $max: "$fechaAcceso" },
      ips: { $addToSet: "$ip" },
      motivos: { $addToSet: "$motivoFallo" }
    }
  },
  {
    $match: {
      intentosFallidos: { $gt: 3 }
    }
  },
  {
    $project: {
      _id: 0,
      clienteIdMysql: "$_id.clienteIdMysql",
      nombreUsuario: "$_id.nombreUsuario",
      intentosFallidos: 1,
      primeraFalla: 1,
      ultimaFalla: 1,
      ips: 1,
      motivos: 1,
      alertaSugerida: {
        $literal: "Validar identidad y bloquear temporalmente el canal digital."
      }
    }
  },
  { $sort: { intentosFallidos: -1 } }
]).forEach(printjson);

// Consulta 5 - Preferencias por categoria
mostrarTitulo("Consulta 5 - Preferencias por categoria");
db.preferencias_usuario.find(
  {
    categoriasInteres: {
      $in: ["inversiones", "creditos", "ahorro", "pagos_digitales", "seguridad"]
    }
  },
  {
    _id: 0,
    clienteIdMysql: 1,
    nombreUsuario: 1,
    categoriasInteres: 1,
    notificaciones: 1,
    productosFavoritos: 1,
    actualizadoEn: 1
  }
).sort({ clienteIdMysql: 1 }).forEach(printjson);

// Ejemplo mas especifico: usuarios interesados en inversiones y seguridad
mostrarTitulo("Consulta 5 adicional - Usuarios interesados en inversiones y seguridad");
db.preferencias_usuario.find(
  {
    categoriasInteres: { $all: ["inversiones", "seguridad"] }
  },
  {
    _id: 0,
    clienteIdMysql: 1,
    nombreUsuario: 1,
    categoriasInteres: 1,
    limitesDigitales: 1
  }
).forEach(printjson);
