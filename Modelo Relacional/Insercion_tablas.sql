INSERT INTO tipos_documento (nombre, abreviatura) VALUES
('Cédula de Ciudadanía', 'CC'),
('Tarjeta de Identidad', 'TI'),
('Cédula de Extranjería', 'CE'),
('Pasaporte', 'PAS');

INSERT INTO tipos_cuenta (nombre, descripcion) VALUES
('Ahorros', 'Cuenta de ahorro tradicional'),
('Corriente', 'Cuenta corriente bancaria'),
('Empresarial', 'Cuenta para empresas'),
('Nómina', 'Cuenta para pagos salariales');

INSERT INTO categorias_transaccion (nombre, descripcion) VALUES
('Transferencia', 'Movimiento entre cuentas'),
('Pago Servicios', 'Pago de servicios públicos'),
('Retiro', 'Retiro desde ATM'),
('Compra', 'Compras físicas o digitales'),
('Consignación', 'Ingreso de dinero'),
('Pago Tarjeta', 'Pago de tarjeta crédito');

INSERT INTO canales_transaccion (nombre, descripcion) VALUES
('App Móvil', 'Aplicación móvil'),
('Web', 'Portal web'),
('Cajero', 'ATM'),
('Oficina', 'Sucursal física'),
('POS', 'Datáfono');

INSERT INTO clientes (
id_tipo_documento,
numero_documento,
nombres,
apellidos,
correo,
telefono,
direccion,
fecha_nacimiento,
estado
)
VALUES
(1,'101000001','Laura','Gómez','laura.gomez@gmail.com','3101111111','Bogotá','1998-05-10','activo'),
(1,'101000002','Carlos','Ramírez','carlos.ramirez@gmail.com','3101111112','Medellín','1995-03-22','activo'),
(1,'101000003','Andrés','Torres','andres.torres@gmail.com','3101111113','Cali','1992-07-18','bloqueado'),
(1,'101000004','Mariana','Castro','mariana.castro@gmail.com','3101111114','Bogotá','2000-11-12','activo'),
(1,'101000005','Felipe','Rojas','felipe.rojas@gmail.com','3101111115','Pereira','1997-04-01','inactivo'),
(1,'101000006','Valentina','Moreno','valentina.moreno@gmail.com','3101111116','Bucaramanga','1999-09-13','activo'),
(1,'101000007','Juan','Martínez','juan.martinez@gmail.com','3101111117','Bogotá','1994-01-08','activo'),
(1,'101000008','Natalia','Vargas','natalia.vargas@gmail.com','3101111118','Cartagena','1996-12-05','activo'),
(1,'101000009','David','Hernández','david.hernandez@gmail.com','3101111119','Cúcuta','1993-08-30','bloqueado'),
(1,'101000010','Camila','Suárez','camila.suarez@gmail.com','3101111120','Bogotá','1998-02-17','activo'),
(1,'101000011','Sebastián','López','sebastian.lopez@gmail.com','3101111121','Tunja','1991-10-27','activo'),
(1,'101000012','Paula','Mendoza','paula.mendoza@gmail.com','3101111122','Bogotá','1997-06-20','activo'),
(1,'101000013','Julián','Pérez','julian.perez@gmail.com','3101111123','Barranquilla','1990-05-09','inactivo'),
(1,'101000014','Daniela','Ortiz','daniela.ortiz@gmail.com','3101111124','Manizales','1995-03-02','activo'),
(1,'101000015','Mateo','Silva','mateo.silva@gmail.com','3101111125','Bogotá','2001-07-25','activo'),
(1,'101000016','Sara','Navarro','sara.navarro@gmail.com','3101111126','Ibagué','1996-11-11','activo'),
(1,'101000017','Kevin','Ruiz','kevin.ruiz@gmail.com','3101111127','Villavicencio','1998-01-19','bloqueado'),
(1,'101000018','Lucía','Herrera','lucia.herrera@gmail.com','3101111128','Bogotá','1994-09-21','activo'),
(1,'101000019','Esteban','Mejía','esteban.mejia@gmail.com','3101111129','Neiva','1992-04-16','activo'),
(1,'101000020','Tatiana','Acosta','tatiana.acosta@gmail.com','3101111130','Bogotá','1999-12-07','activo');

INSERT INTO productos_financieros (
nombre_producto,
tipo_producto,
descripcion,
tasa_interes,
estado
)
VALUES
('Crédito Libre Inversión','Crédito','Préstamo libre inversión',18.50,'activo'),
('Tarjeta Gold','Tarjeta Crédito','Tarjeta premium internacional',24.00,'activo'),
('CDT 180 Días','Inversión','Certificado depósito término',9.20,'activo'),
('Seguro Vida Plus','Seguro','Cobertura familiar',5.00,'activo'),
('Microcrédito','Crédito','Financiación pequeños negocios',19.30,'inactivo'),
('Fondo Inversión Digital','Inversión','Fondo tecnológico',11.00,'activo'),
('Leasing Vehicular','Leasing','Financiación automóviles',13.40,'activo'),
('Cuenta Premium','Cuenta Especial','Beneficios exclusivos',0.00,'activo');

INSERT INTO cliente_producto (
id_cliente,
id_producto,
fecha_adquisicion,
estado
)
VALUES
(1,1,'2025-01-10','activo'),
(2,2,'2025-01-15','activo'),
(3,3,'2025-01-18','cancelado'),
(4,4,'2025-01-22','activo'),
(5,5,'2025-01-25','pendiente'),
(6,6,'2025-02-01','activo'),
(7,7,'2025-02-03','activo'),
(8,8,'2025-02-04','activo'),
(9,1,'2025-02-08','cancelado'),
(10,2,'2025-02-10','activo'),
(11,3,'2025-02-12','activo'),
(12,4,'2025-02-14','activo');

INSERT INTO beneficiarios (
id_cliente,
nombre,
banco,
numero_cuenta,
tipo_cuenta,
estado
)
VALUES
(1,'Empresa Energía Bogotá','Bancolombia','80010001','Corriente','activo'),
(2,'Acueducto Medellín','Davivienda','80010002','Ahorros','activo'),
(3,'Universidad Nacional','BBVA','80010003','Corriente','activo'),
(4,'Movistar Colombia','Banco de Bogotá','80010004','Corriente','activo'),
(5,'Claro Hogar','Bancolombia','80010005','Ahorros','inactivo'),
(6,'Netflix Colombia','Nu Bank','80010006','Ahorros','activo'),
(7,'Spotify Premium','Daviplata','80010007','Ahorros','activo'),
(8,'Éxito Supermercados','Banco Falabella','80010008','Corriente','activo'),
(9,'Falabella','Banco Falabella','80010009','Corriente','activo'),
(10,'RappiPay','RappiBank','80010010','Ahorros','activo'),
(11,'Sura EPS','Bancolombia','80010011','Corriente','activo'),
(12,'Claro Empresas','BBVA','80010012','Corriente','activo'),
(13,'Amazon Prime','Nu Bank','80010013','Ahorros','activo'),
(14,'Gym BodyTech','Banco Caja Social','80010014','Ahorros','inactivo'),
(15,'Uber Colombia','Davivienda','80010015','Corriente','activo');

INSERT INTO cuentas (
id_cliente,
id_tipo_cuenta,
numero_cuenta,
saldo,
moneda,
estado,
fecha_apertura
)
VALUES
(1,1,'21000001',4500000,'COP','activa','2024-01-10'),
(1,2,'21000002',1200000,'COP','activa','2024-02-10'),

(2,1,'21000003',980000,'COP','activa','2024-01-12'),
(2,4,'21000004',2500000,'COP','activa','2024-03-01'),

(3,1,'21000005',12000,'COP','bloqueada','2024-01-15'),
(3,2,'21000006',0,'COP','cancelada','2024-02-18'),

(4,1,'21000007',3400000,'COP','activa','2024-03-20'),

(5,1,'21000008',820000,'COP','cancelada','2024-04-02'),
(5,2,'21000009',430000,'COP','bloqueada','2024-04-10'),

(6,1,'21000010',9600000,'COP','activa','2024-05-01'),
(6,4,'21000011',720000,'COP','activa','2024-05-05'),

(7,1,'21000012',150000,'COP','activa','2024-06-01'),
(7,2,'21000013',250000,'COP','activa','2024-06-05'),

(8,1,'21000014',5200000,'COP','activa','2024-07-01'),
(8,3,'21000015',8800000,'COP','activa','2024-07-10'),

(9,1,'21000016',990000,'COP','bloqueada','2024-08-01'),

(10,1,'21000017',3100000,'COP','activa','2024-08-15'),
(10,2,'21000018',780000,'COP','activa','2024-08-20'),

(11,1,'21000019',670000,'COP','activa','2024-09-01'),

(12,1,'21000020',2500000,'COP','activa','2024-09-10'),
(12,2,'21000021',450000,'COP','activa','2024-09-15'),

(13,1,'21000022',0,'COP','cancelada','2024-10-01'),

(14,1,'21000023',350000,'COP','activa','2024-10-10'),
(14,4,'21000024',1500000,'COP','activa','2024-10-15'),

(15,1,'21000025',7200000,'COP','activa','2024-11-01'),

(16,1,'21000026',1300000,'COP','activa','2024-11-05'),

(17,1,'21000027',640000,'COP','bloqueada','2024-11-15'),

(18,1,'21000028',2900000,'COP','activa','2024-12-01'),

(19,1,'21000029',50000,'COP','bloqueada','2024-12-10'),

(20,1,'21000030',4700000,'COP','activa','2024-12-15');


INSERT INTO transacciones (
id_cuenta,
id_categoria,
id_canal,
id_beneficiario,
tipo_transaccion,
monto,
descripcion,
fecha_transaccion,
estado
)
VALUES

(1,1,1,1,'Transferencia',250000,'Transferencia desde app móvil','2026-01-01 08:30:00','completada'),
(2,2,2,2,'Pago Servicios',180000,'Pago factura agua','2026-01-02 09:00:00','completada'),
(3,3,3,NULL,'Retiro',400000,'Retiro cajero automático','2026-01-03 10:00:00','completada'),
(4,4,5,8,'Compra',350000,'Compra supermercado','2026-01-03 11:00:00','completada'),
(5,1,1,3,'Transferencia',950000,'Transferencia sospechosa','2026-01-03 12:00:00','anulada'),

(6,2,2,4,'Pago Servicios',120000,'Pago Movistar','2026-01-04 08:00:00','pendiente'),
(7,5,4,NULL,'Consignación',900000,'Ingreso oficina','2026-01-04 09:00:00','completada'),
(8,3,3,NULL,'Retiro',70000,'Retiro ATM','2026-01-04 10:00:00','completada'),
(9,1,1,5,'Transferencia',120000,'Transferencia Nequi','2026-01-04 11:00:00','completada'),
(10,6,2,9,'Pago Tarjeta',1200000,'Pago TC','2026-01-04 12:00:00','completada'),

(11,4,5,10,'Compra',220000,'Compra tecnología','2026-01-05 08:00:00','completada'),
(12,2,2,11,'Pago Servicios',98000,'Pago EPS','2026-01-05 09:00:00','completada'),
(13,3,3,NULL,'Retiro',300000,'Retiro efectivo','2026-01-05 10:00:00','completada'),
(14,1,1,12,'Transferencia',450000,'Transferencia bancaria','2026-01-05 11:00:00','completada'),
(15,4,5,13,'Compra',670000,'Compra electrodomésticos','2026-01-05 12:00:00','completada'),

(16,2,2,14,'Pago Servicios',145000,'Pago internet hogar','2026-01-06 08:00:00','pendiente'),
(17,1,1,15,'Transferencia',890000,'Envío Daviplata','2026-01-06 09:00:00','completada'),
(18,3,3,NULL,'Retiro',50000,'Retiro cajero','2026-01-06 10:00:00','completada'),
(19,4,5,8,'Compra',120000,'Compra supermercado','2026-01-06 11:00:00','completada'),
(20,5,4,NULL,'Consignación',3000000,'Ingreso nómina','2026-01-06 12:00:00','completada'),

(21,1,1,2,'Transferencia',150000,'Transferencia ahorro','2026-01-07 08:00:00','completada'),
(22,2,2,1,'Pago Servicios',87000,'Pago gas natural','2026-01-07 09:00:00','completada'),
(23,3,3,NULL,'Retiro',200000,'Retiro efectivo','2026-01-07 10:00:00','completada'),
(24,4,5,9,'Compra',540000,'Compra ropa','2026-01-07 11:00:00','completada'),
(25,6,2,9,'Pago Tarjeta',600000,'Pago tarjeta','2026-01-07 12:00:00','completada'),

(26,1,1,10,'Transferencia',780000,'Transferencia app','2026-01-08 08:00:00','completada'),
(27,2,2,11,'Pago Servicios',200000,'Pago seguro','2026-01-08 09:00:00','pendiente'),
(28,3,3,NULL,'Retiro',150000,'Retiro ATM','2026-01-08 10:00:00','completada'),
(29,4,5,12,'Compra',90000,'Compra restaurante','2026-01-08 11:00:00','completada'),
(30,5,4,NULL,'Consignación',450000,'Ingreso efectivo','2026-01-08 12:00:00','completada'),

(1,4,5,13,'Compra',250000,'Compra online','2026-01-09 08:00:00','completada'),
(2,1,1,14,'Transferencia',320000,'Transferencia ahorro','2026-01-09 09:00:00','completada'),
(3,2,2,15,'Pago Servicios',130000,'Pago Uber','2026-01-09 10:00:00','completada'),
(4,3,3,NULL,'Retiro',60000,'Retiro ATM','2026-01-09 11:00:00','completada'),
(5,1,1,1,'Transferencia',1500000,'Movimiento sospechoso','2026-01-09 12:00:00','anulada'),

(6,4,5,2,'Compra',760000,'Compra computador','2026-01-10 08:00:00','completada'),
(7,2,2,3,'Pago Servicios',340000,'Pago universidad','2026-01-10 09:00:00','completada'),
(8,3,3,NULL,'Retiro',110000,'Retiro efectivo','2026-01-10 10:00:00','completada'),
(9,1,1,4,'Transferencia',920000,'Transferencia internacional','2026-01-10 11:00:00','pendiente'),
(10,6,2,5,'Pago Tarjeta',780000,'Pago TC','2026-01-10 12:00:00','completada'),

(11,4,5,6,'Compra',56000,'Compra Spotify','2026-01-11 08:00:00','completada'),
(12,2,2,7,'Pago Servicios',45000,'Pago Netflix','2026-01-11 09:00:00','completada'),
(13,3,3,NULL,'Retiro',250000,'Retiro ATM','2026-01-11 10:00:00','completada'),
(14,1,1,8,'Transferencia',340000,'Transferencia bancaria','2026-01-11 11:00:00','completada'),
(15,4,5,9,'Compra',820000,'Compra celular','2026-01-11 12:00:00','completada'),

(16,2,2,10,'Pago Servicios',76000,'Pago agua','2026-01-12 08:00:00','completada'),
(17,1,1,11,'Transferencia',150000,'Transferencia ahorro','2026-01-12 09:00:00','completada'),
(18,3,3,NULL,'Retiro',30000,'Retiro ATM','2026-01-12 10:00:00','completada'),
(19,4,5,12,'Compra',120000,'Compra mercado','2026-01-12 11:00:00','completada'),
(20,5,4,NULL,'Consignación',850000,'Ingreso oficina','2026-01-12 12:00:00','completada'),

(21,1,1,13,'Transferencia',410000,'Transferencia digital','2026-01-13 08:00:00','completada'),
(22,2,2,14,'Pago Servicios',95000,'Pago internet','2026-01-13 09:00:00','completada'),
(23,3,3,NULL,'Retiro',500000,'Retiro alto monto','2026-01-13 10:00:00','pendiente'),
(24,4,5,15,'Compra',640000,'Compra televisor','2026-01-13 11:00:00','completada'),
(25,6,2,1,'Pago Tarjeta',980000,'Pago TC','2026-01-13 12:00:00','completada'),

(26,1,1,2,'Transferencia',730000,'Transferencia empresarial','2026-01-14 08:00:00','completada'),
(27,2,2,3,'Pago Servicios',210000,'Pago matrícula','2026-01-14 09:00:00','completada'),
(28,3,3,NULL,'Retiro',100000,'Retiro ATM','2026-01-14 10:00:00','completada'),
(29,4,5,4,'Compra',250000,'Compra ropa','2026-01-14 11:00:00','completada'),
(30,5,4,NULL,'Consignación',1000000,'Ingreso efectivo','2026-01-14 12:00:00','completada'),

(1,1,1,5,'Transferencia',350000,'Transferencia ahorro','2026-01-15 08:00:00','completada'),
(2,2,2,6,'Pago Servicios',89000,'Pago streaming','2026-01-15 09:00:00','completada'),
(3,3,3,NULL,'Retiro',150000,'Retiro efectivo','2026-01-15 10:00:00','completada'),
(4,4,5,7,'Compra',420000,'Compra muebles','2026-01-15 11:00:00','completada'),
(5,1,1,8,'Transferencia',2500000,'Transferencia sospechosa','2026-01-15 12:00:00','anulada'),

(6,2,2,9,'Pago Servicios',115000,'Pago energía','2026-01-16 08:00:00','completada'),
(7,1,1,10,'Transferencia',650000,'Transferencia bancaria','2026-01-16 09:00:00','completada'),
(8,3,3,NULL,'Retiro',85000,'Retiro ATM','2026-01-16 10:00:00','completada'),
(9,4,5,11,'Compra',180000,'Compra mercado','2026-01-16 11:00:00','completada'),
(10,6,2,12,'Pago Tarjeta',720000,'Pago TC','2026-01-16 12:00:00','completada'),

(11,1,1,13,'Transferencia',940000,'Transferencia empresarial','2026-01-17 08:00:00','pendiente'),
(12,2,2,14,'Pago Servicios',132000,'Pago telefonía','2026-01-17 09:00:00','completada'),
(13,3,3,NULL,'Retiro',270000,'Retiro ATM','2026-01-17 10:00:00','completada'),
(14,4,5,15,'Compra',310000,'Compra accesorios','2026-01-17 11:00:00','completada'),
(15,5,4,NULL,'Consignación',450000,'Ingreso oficina','2026-01-17 12:00:00','completada');

INSERT INTO auditoria_transacciones (
id_transaccion,
accion,
usuario_responsable,
detalle,
fecha_evento,
ip_origen
)
VALUES

(1,'CREACIÓN','admin_finanzas','Transacción creada correctamente','2026-01-01 08:31:00','192.168.1.10'),
(2,'VALIDACIÓN','sistema','Pago validado','2026-01-02 09:02:00','192.168.1.11'),
(3,'CONSULTA','admin_operaciones','Consulta de retiro','2026-01-03 10:05:00','192.168.1.12'),
(4,'PAGO','sistema_pagos','Compra aprobada','2026-01-03 11:03:00','192.168.1.13'),
(5,'ALERTA','motor_fraude','Transferencia sospechosa detectada','2026-01-03 12:02:00','192.168.1.14'),

(6,'VALIDACIÓN','sistema','Pago pendiente','2026-01-04 08:05:00','192.168.1.15'),
(7,'CREACIÓN','admin_finanzas','Consignación registrada','2026-01-04 09:02:00','192.168.1.16'),
(8,'CONSULTA','admin_operaciones','Consulta retiro ATM','2026-01-04 10:03:00','192.168.1.17'),
(9,'PAGO','sistema_pagos','Transferencia aprobada','2026-01-04 11:04:00','192.168.1.18'),
(10,'VALIDACIÓN','sistema','Pago tarjeta exitoso','2026-01-04 12:05:00','192.168.1.19'),

(11,'CREACIÓN','admin_finanzas','Compra registrada','2026-01-05 08:01:00','192.168.1.20'),
(12,'PAGO','sistema_pagos','Pago EPS aprobado','2026-01-05 09:02:00','192.168.1.21'),
(13,'CONSULTA','admin_operaciones','Consulta retiro','2026-01-05 10:03:00','192.168.1.22'),
(14,'VALIDACIÓN','sistema','Transferencia validada','2026-01-05 11:04:00','192.168.1.23'),
(15,'PAGO','sistema_pagos','Compra exitosa','2026-01-05 12:05:00','192.168.1.24'),

(16,'ALERTA','motor_fraude','Pago pendiente de validación','2026-01-06 08:02:00','192.168.1.25'),
(17,'CREACIÓN','admin_finanzas','Transferencia registrada','2026-01-06 09:03:00','192.168.1.26'),
(18,'CONSULTA','admin_operaciones','Retiro ATM','2026-01-06 10:04:00','192.168.1.27'),
(19,'PAGO','sistema_pagos','Compra mercado','2026-01-06 11:05:00','192.168.1.28'),
(20,'VALIDACIÓN','sistema','Ingreso nómina aprobado','2026-01-06 12:06:00','192.168.1.29'),

(21,'CREACIÓN','admin_finanzas','Transferencia creada','2026-01-07 08:01:00','192.168.1.30'),
(22,'PAGO','sistema_pagos','Pago gas aprobado','2026-01-07 09:02:00','192.168.1.31'),
(23,'CONSULTA','admin_operaciones','Consulta retiro alto monto','2026-01-07 10:03:00','192.168.1.32'),
(24,'PAGO','sistema_pagos','Compra aprobada','2026-01-07 11:04:00','192.168.1.33'),
(25,'VALIDACIÓN','sistema','Pago TC validado','2026-01-07 12:05:00','192.168.1.34'),

(26,'CREACIÓN','admin_finanzas','Transferencia empresarial','2026-01-08 08:01:00','192.168.1.35'),
(27,'ALERTA','motor_fraude','Pago matrícula sospechoso','2026-01-08 09:02:00','192.168.1.36'),
(28,'CONSULTA','admin_operaciones','Consulta ATM','2026-01-08 10:03:00','192.168.1.37'),
(29,'PAGO','sistema_pagos','Compra ropa aprobada','2026-01-08 11:04:00','192.168.1.38'),
(30,'VALIDACIÓN','sistema','Ingreso efectivo validado','2026-01-08 12:05:00','192.168.1.39');


INSERT INTO pagos (
id_transaccion,
referencia_pago,
servicio_pagado,
valor,
fecha_pago,
estado
)
VALUES

(2,'PAY1001','Factura Agua',180000,'2026-01-02 09:05:00','pagado'),

(6,'PAY1002','Servicio Movistar',120000,'2026-01-04 08:10:00','pendiente'),

(10,'PAY1003','Pago Tarjeta Gold',1200000,'2026-01-04 12:10:00','pagado'),

(12,'PAY1004','Pago EPS Sura',98000,'2026-01-05 09:05:00','pagado'),

(16,'PAY1005','Internet Hogar',145000,'2026-01-06 08:05:00','pendiente'),

(22,'PAY1006','Gas Natural',87000,'2026-01-07 09:05:00','pagado'),

(25,'PAY1007','Pago Tarjeta Crédito',600000,'2026-01-07 12:05:00','pagado'),

(27,'PAY1008','Pago Seguro Vehicular',200000,'2026-01-08 09:05:00','pendiente'),

(33,'PAY1009','Servicio Uber',130000,'2026-01-09 10:05:00','pagado'),

(37,'PAY1010','Pago Universidad',340000,'2026-01-10 09:05:00','pagado'),

(40,'PAY1011','Pago Tarjeta Crédito',780000,'2026-01-10 12:10:00','pagado'),

(42,'PAY1012','Spotify Premium',56000,'2026-01-11 08:05:00','pagado'),

(43,'PAY1013','Netflix Colombia',45000,'2026-01-11 09:05:00','pagado'),

(46,'PAY1014','Pago Agua',76000,'2026-01-12 08:05:00','pagado'),

(52,'PAY1015','Internet Fibra',95000,'2026-01-13 09:05:00','pagado'),

(55,'PAY1016','Pago Tarjeta Gold',980000,'2026-01-13 12:05:00','pagado'),

(57,'PAY1017','Pago Matrícula',210000,'2026-01-14 09:05:00','pagado'),

(62,'PAY1018','Servicio Streaming',89000,'2026-01-15 09:05:00','pagado'),

(66,'PAY1019','Factura Energía',115000,'2026-01-16 08:05:00','pagado'),

(72,'PAY1020','Pago Telefonía',132000,'2026-01-17 09:05:00','pagado');

select * from productos_financieros;