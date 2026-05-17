// Inserciones MongoDB - FinanSocial Analytics
// Ejecutar con mongosh: load("Modelo Documental/inserciones_mongodb.js")

db = db.getSiblingDB("finansocial_digital");

db.usuarios_digitales.drop();
db.eventos_navegacion.drop();
db.comentarios.drop();
db.calificaciones.drop();
db.logs_acceso.drop();
db.preferencias_usuario.drop();
db.alertas_digitales.drop();

const usuarios = [
  { clienteIdMysql: 1, nombreUsuario: "laura.gomez", email: "laura.gomez@gmail.com", ciudad: "Bogota", segmento: "alto_valor", riesgo: "bajo", canal: "app_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 2, nombreUsuario: "carlos.ramirez", email: "carlos.ramirez@gmail.com", ciudad: "Medellin", segmento: "medio_valor", riesgo: "bajo", canal: "web", so: "Windows", navegador: "Edge" },
  { clienteIdMysql: 3, nombreUsuario: "andres.torres", email: "andres.torres@gmail.com", ciudad: "Cali", segmento: "riesgo", riesgo: "alto", canal: "app_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 4, nombreUsuario: "mariana.castro", email: "mariana.castro@gmail.com", ciudad: "Bogota", segmento: "medio_valor", riesgo: "medio", canal: "web_movil", so: "iOS", navegador: "Safari" },
  { clienteIdMysql: 5, nombreUsuario: "felipe.rojas", email: "felipe.rojas@gmail.com", ciudad: "Pereira", segmento: "bajo_valor", riesgo: "medio", canal: "web", so: "Windows", navegador: "Chrome" },
  { clienteIdMysql: 6, nombreUsuario: "valentina.moreno", email: "valentina.moreno@gmail.com", ciudad: "Bucaramanga", segmento: "alto_valor", riesgo: "bajo", canal: "app_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 7, nombreUsuario: "juan.martinez", email: "juan.martinez@gmail.com", ciudad: "Bogota", segmento: "bajo_valor", riesgo: "medio", canal: "app_movil", so: "Android", navegador: "Samsung Internet" },
  { clienteIdMysql: 8, nombreUsuario: "natalia.vargas", email: "natalia.vargas@gmail.com", ciudad: "Cartagena", segmento: "alto_valor", riesgo: "bajo", canal: "web", so: "macOS", navegador: "Safari" },
  { clienteIdMysql: 9, nombreUsuario: "david.hernandez", email: "david.hernandez@gmail.com", ciudad: "Cucuta", segmento: "riesgo", riesgo: "alto", canal: "web", so: "Windows", navegador: "Chrome" },
  { clienteIdMysql: 10, nombreUsuario: "camila.suarez", email: "camila.suarez@gmail.com", ciudad: "Bogota", segmento: "medio_valor", riesgo: "bajo", canal: "app_movil", so: "iOS", navegador: "Safari" },
  { clienteIdMysql: 11, nombreUsuario: "sebastian.lopez", email: "sebastian.lopez@gmail.com", ciudad: "Tunja", segmento: "bajo_valor", riesgo: "medio", canal: "web", so: "Linux", navegador: "Firefox" },
  { clienteIdMysql: 12, nombreUsuario: "paula.mendoza", email: "paula.mendoza@gmail.com", ciudad: "Bogota", segmento: "medio_valor", riesgo: "bajo", canal: "app_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 13, nombreUsuario: "julian.perez", email: "julian.perez@gmail.com", ciudad: "Barranquilla", segmento: "inactivo", riesgo: "medio", canal: "web", so: "Windows", navegador: "Edge" },
  { clienteIdMysql: 14, nombreUsuario: "daniela.ortiz", email: "daniela.ortiz@gmail.com", ciudad: "Manizales", segmento: "medio_valor", riesgo: "bajo", canal: "app_movil", so: "iOS", navegador: "Safari" },
  { clienteIdMysql: 15, nombreUsuario: "mateo.silva", email: "mateo.silva@gmail.com", ciudad: "Bogota", segmento: "alto_valor", riesgo: "bajo", canal: "app_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 16, nombreUsuario: "sara.navarro", email: "sara.navarro@gmail.com", ciudad: "Ibague", segmento: "medio_valor", riesgo: "bajo", canal: "web_movil", so: "Android", navegador: "Chrome" },
  { clienteIdMysql: 17, nombreUsuario: "kevin.ruiz", email: "kevin.ruiz@gmail.com", ciudad: "Villavicencio", segmento: "riesgo", riesgo: "alto", canal: "web", so: "Windows", navegador: "Chrome" },
  { clienteIdMysql: 18, nombreUsuario: "lucia.herrera", email: "lucia.herrera@gmail.com", ciudad: "Bogota", segmento: "medio_valor", riesgo: "bajo", canal: "app_movil", so: "iOS", navegador: "Safari" },
  { clienteIdMysql: 19, nombreUsuario: "esteban.mejia", email: "esteban.mejia@gmail.com", ciudad: "Neiva", segmento: "riesgo", riesgo: "alto", canal: "web", so: "Windows", navegador: "Firefox" },
  { clienteIdMysql: 20, nombreUsuario: "tatiana.acosta", email: "tatiana.acosta@gmail.com", ciudad: "Bogota", segmento: "alto_valor", riesgo: "bajo", canal: "app_movil", so: "Android", navegador: "Chrome" }
];

db.usuarios_digitales.insertMany(
  usuarios.map((u, i) => ({
    clienteIdMysql: u.clienteIdMysql,
    nombreUsuario: u.nombreUsuario,
    email: u.email,
    estadoDigital: [3, 9, 17].includes(u.clienteIdMysql) ? "bloqueado" : (u.clienteIdMysql === 13 ? "inactivo" : "activo"),
    fechaRegistro: new Date(Date.UTC(2025, i % 12, 5 + (i % 20), 8, 30)),
    ultimaConexion: new Date(Date.UTC(2026, 4, 1 + (i % 15), 9 + (i % 8), 20)),
    dispositivos: [
      {
        tipo: u.canal === "web" ? "desktop" : "mobile",
        sistemaOperativo: u.so,
        navegador: u.navegador,
        ultimaConexion: new Date(Date.UTC(2026, 4, 1 + (i % 15), 10, 10)),
        confianzaDispositivo: u.riesgo === "alto" ? "baja" : "alta"
      },
      {
        tipo: "mobile",
        sistemaOperativo: i % 2 === 0 ? "Android" : "iOS",
        navegador: i % 2 === 0 ? "Chrome" : "Safari",
        ultimaConexion: new Date(Date.UTC(2026, 3, 10 + (i % 10), 12, 0)),
        confianzaDispositivo: i % 5 === 0 ? "media" : "alta"
      }
    ],
    perfilDigital: {
      ciudad: u.ciudad,
      segmento: u.segmento,
      nivelRiesgo: u.riesgo,
      canalPreferido: u.canal,
      aceptaAnalitica: i % 4 !== 0
    },
    metodosAutenticacion: i % 3 === 0 ? ["password", "otp", "biometria"] : ["password", "otp"]
  }))
);

const tiposEvento = ["login", "consulta_saldo", "transferencia", "pago_servicio", "simulacion_credito", "consulta_producto", "actualizacion_perfil", "cierre_sesion"];
const canales = ["app_movil", "web", "web_movil"];
const eventos = [];

for (let i = 0; i < 100; i++) {
  const usuario = usuarios[i % usuarios.length];
  const tipoEvento = tiposEvento[i % tiposEvento.length];
  eventos.push({
    clienteIdMysql: usuario.clienteIdMysql,
    nombreUsuario: usuario.nombreUsuario,
    fechaEvento: new Date(Date.UTC(2026, 4, 1 + (i % 15), 7 + (i % 12), (i * 7) % 60)),
    tipoEvento,
    canal: canales[i % canales.length],
    dispositivo: {
      tipo: canales[i % canales.length] === "web" ? "desktop" : "mobile",
      sistemaOperativo: usuario.so,
      navegador: usuario.navegador
    },
    metadata: {
      ruta: `/digital/${tipoEvento}`,
      productoIdMysql: (i % 8) + 1,
      montoSimulado: ["transferencia", "pago_servicio", "simulacion_credito"].includes(tipoEvento) ? 50000 + (i * 35000) : null,
      beneficiarioFrecuente: i % 6 === 0
    },
    resultado: i % 11 === 0 ? "fallido" : (i % 9 === 0 ? "abandonado" : "exitoso"),
    duracionSegundos: 20 + (i * 13) % 420
  });
}

db.eventos_navegacion.insertMany(eventos);

const textosComentario = [
  "Excelente experiencia pagando servicios desde la app.",
  "Tuve un problema al confirmar una transferencia.",
  "La consulta de saldo fue rapida y clara.",
  "El sistema mostro un error al cargar mi tarjeta.",
  "Hay demora en la validacion del pago de servicios.",
  "Recomendacion: mejorar las alertas de seguridad.",
  "Excelente atencion en el soporte digital.",
  "La app se siente estable para pagos digitales.",
  "Problema con el inicio de sesion en la noche.",
  "Me gustaria mas informacion sobre inversiones.",
  "La simulacion de credito fue facil de entender.",
  "Error intermitente al abrir el extracto.",
  "Demora al generar comprobante de transferencia.",
  "Excelente diseno del portal web.",
  "Recomendacion para habilitar mas controles de seguridad.",
  "El pago de tarjeta fue exitoso y rapido.",
  "Problema al registrar un dispositivo nuevo.",
  "La informacion del CDT es clara.",
  "Demora en actualizar el estado de un pago.",
  "Excelente servicio para consultas frecuentes."
];

const comentarios = [];
for (let i = 0; i < 40; i++) {
  const usuario = usuarios[i % usuarios.length];
  const texto = textosComentario[i % textosComentario.length];
  comentarios.push({
    clienteIdMysql: usuario.clienteIdMysql,
    nombreUsuario: usuario.nombreUsuario,
    productoIdMysql: i % 3 === 0 ? ((i % 8) + 1) : null,
    fechaComentario: new Date(Date.UTC(2026, 4, 2 + (i % 14), 8 + (i % 10), 15)),
    canal: canales[i % canales.length],
    texto,
    sentimiento: /problema|error|demora/i.test(texto) ? "negativo" : (/excelente/i.test(texto) ? "positivo" : "neutro"),
    etiquetas: i % 4 === 0 ? ["seguridad", "app"] : (i % 4 === 1 ? ["pagos_digitales", "soporte"] : ["productos", "experiencia"]),
    moderacion: {
      estado: i % 7 === 0 ? "requiere_revision" : "aprobado",
      revisor: i % 7 === 0 ? "analista_calidad" : "sistema"
    }
  });
}

db.comentarios.insertMany(comentarios);

const productos = [
  "Credito Libre Inversion",
  "Tarjeta Gold",
  "CDT 180 Dias",
  "Seguro Vida Plus",
  "Microcredito",
  "Fondo Inversion Digital",
  "Leasing Vehicular",
  "Cuenta Premium"
];

const calificaciones = [];
for (let i = 0; i < 40; i++) {
  const usuario = usuarios[(i * 3) % usuarios.length];
  const productoIdMysql = (i % productos.length) + 1;
  const base = 3 + (i % 3);
  calificaciones.push({
    clienteIdMysql: usuario.clienteIdMysql,
    nombreUsuario: usuario.nombreUsuario,
    productoIdMysql,
    nombreProducto: productos[productoIdMysql - 1],
    fechaCalificacion: new Date(Date.UTC(2026, 4, 1 + (i % 16), 10, (i * 5) % 60)),
    puntaje: Math.min(base, 5),
    criterios: {
      facilidadUso: Math.min(base + (i % 2), 5),
      confianza: Math.min(base, 5),
      rapidez: Math.max(base - 1, 1),
      soporte: Math.min(base + 1, 5)
    },
    comentarioCorto: base >= 4 ? "Buena experiencia digital" : "Debe mejorar el soporte",
    origen: i % 2 === 0 ? "app_movil" : "encuesta_email"
  });
}

db.calificaciones.insertMany(calificaciones);

const logs = [];
for (let i = 0; i < 50; i++) {
  const usuario = usuarios[i % usuarios.length];
  const riesgoEspecial = [3, 9, 17].includes(usuario.clienteIdMysql);
  logs.push({
    clienteIdMysql: usuario.clienteIdMysql,
    nombreUsuario: usuario.nombreUsuario,
    fechaAcceso: new Date(Date.UTC(2026, 4, 10 + (i % 5), 6 + (i % 14), (i * 11) % 60)),
    resultado: riesgoEspecial && i % 2 === 0 ? "fallido" : (i % 13 === 0 ? "fallido" : "exitoso"),
    motivoFallo: riesgoEspecial && i % 2 === 0 ? "password_incorrecto" : (i % 13 === 0 ? "otp_vencido" : null),
    ip: `190.24.${10 + (i % 40)}.${20 + i}`,
    ubicacion: {
      ciudad: usuario.ciudad,
      pais: "Colombia"
    },
    dispositivo: {
      tipo: usuario.canal === "web" ? "desktop" : "mobile",
      sistemaOperativo: usuario.so,
      navegador: usuario.navegador
    },
    riesgo: riesgoEspecial ? "alto" : (i % 9 === 0 ? "medio" : "bajo")
  });
}

logs.push(
  { clienteIdMysql: 3, nombreUsuario: "andres.torres", fechaAcceso: new Date("2026-05-12T01:10:00Z"), resultado: "fallido", motivoFallo: "password_incorrecto", ip: "181.60.10.45", ubicacion: { ciudad: "Cali", pais: "Colombia" }, dispositivo: { tipo: "mobile", sistemaOperativo: "Android", navegador: "Chrome" }, riesgo: "alto" },
  { clienteIdMysql: 3, nombreUsuario: "andres.torres", fechaAcceso: new Date("2026-05-12T02:20:00Z"), resultado: "fallido", motivoFallo: "password_incorrecto", ip: "181.60.10.46", ubicacion: { ciudad: "Cali", pais: "Colombia" }, dispositivo: { tipo: "mobile", sistemaOperativo: "Android", navegador: "Chrome" }, riesgo: "alto" },
  { clienteIdMysql: 3, nombreUsuario: "andres.torres", fechaAcceso: new Date("2026-05-12T03:30:00Z"), resultado: "fallido", motivoFallo: "otp_vencido", ip: "181.60.10.47", ubicacion: { ciudad: "Cali", pais: "Colombia" }, dispositivo: { tipo: "mobile", sistemaOperativo: "Android", navegador: "Chrome" }, riesgo: "alto" },
  { clienteIdMysql: 3, nombreUsuario: "andres.torres", fechaAcceso: new Date("2026-05-12T04:40:00Z"), resultado: "fallido", motivoFallo: "password_incorrecto", ip: "181.60.10.48", ubicacion: { ciudad: "Cali", pais: "Colombia" }, dispositivo: { tipo: "mobile", sistemaOperativo: "Android", navegador: "Chrome" }, riesgo: "alto" }
);

db.logs_acceso.insertMany(logs);

const preferencias = usuarios.map((u, i) => ({
  clienteIdMysql: u.clienteIdMysql,
  nombreUsuario: u.nombreUsuario,
  categoriasInteres: i % 5 === 0 ? ["inversiones", "seguridad"] :
    (i % 5 === 1 ? ["creditos", "pagos_digitales"] :
    (i % 5 === 2 ? ["ahorro", "seguridad"] :
    (i % 5 === 3 ? ["pagos_digitales", "ahorro"] : ["inversiones", "creditos"]))),
  notificaciones: {
    email: true,
    sms: i % 3 === 0,
    push: i % 4 !== 0,
    frecuencia: i % 2 === 0 ? "inmediata" : "diaria"
  },
  limitesDigitales: {
    transferenciaDiaria: 1000000 + (i * 250000),
    pagoServicios: 500000 + (i * 100000)
  },
  productosFavoritos: [
    { productoIdMysql: (i % 8) + 1, nombreProducto: productos[i % 8] },
    { productoIdMysql: ((i + 2) % 8) + 1, nombreProducto: productos[(i + 2) % 8] }
  ],
  actualizadoEn: new Date(Date.UTC(2026, 4, 5 + (i % 10), 11, 30))
}));

db.preferencias_usuario.insertMany(preferencias);

const alertas = [];
const tiposAlerta = ["accesos_fallidos", "cambio_dispositivo", "comentario_negativo", "actividad_inusual", "preferencia_riesgo"];
for (let i = 0; i < 15; i++) {
  const usuario = usuarios[(i * 2) % usuarios.length];
  alertas.push({
    clienteIdMysql: usuario.clienteIdMysql,
    nombreUsuario: usuario.nombreUsuario,
    fechaAlerta: new Date(Date.UTC(2026, 4, 10 + (i % 6), 13, (i * 4) % 60)),
    tipoAlerta: tiposAlerta[i % tiposAlerta.length],
    severidad: i % 5 === 0 ? "critica" : (i % 3 === 0 ? "alta" : "media"),
    estado: i % 4 === 0 ? "en_revision" : "abierta",
    evidencias: [
      { fuente: "logs_acceso", descripcion: "Patron digital detectado", fecha: new Date(Date.UTC(2026, 4, 10 + (i % 6), 12, 0)) },
      { fuente: "eventos_navegacion", descripcion: "Actividad fuera del patron habitual", fecha: new Date(Date.UTC(2026, 4, 10 + (i % 6), 12, 15)) }
    ],
    recomendacion: i % 2 === 0 ? "Solicitar verificacion adicional de identidad." : "Monitorear actividad y notificar al usuario."
  });
}

db.alertas_digitales.insertMany(alertas);

print("Insercion finalizada en finansocial_digital");
printjson({
  usuarios_digitales: db.usuarios_digitales.countDocuments(),
  eventos_navegacion: db.eventos_navegacion.countDocuments(),
  comentarios: db.comentarios.countDocuments(),
  calificaciones: db.calificaciones.countDocuments(),
  logs_acceso: db.logs_acceso.countDocuments(),
  preferencias_usuario: db.preferencias_usuario.countDocuments(),
  alertas_digitales: db.alertas_digitales.countDocuments()
});
