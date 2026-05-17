USE gestion_financiera;
CREATE TABLE tipos_documento (
    id_tipo_documento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    abreviatura VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    id_tipo_documento INT NOT NULL,
    numero_documento VARCHAR(30) NOT NULL UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(200),
    fecha_nacimiento DATE,
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_cliente_tipo_documento
        FOREIGN KEY (id_tipo_documento)
        REFERENCES tipos_documento(id_tipo_documento),

    CONSTRAINT chk_estado_cliente
        CHECK (estado IN ('activo', 'inactivo', 'bloqueado'))
);

CREATE TABLE tipos_cuenta (
    id_tipo_cuenta INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);


CREATE TABLE cuentas (
    id_cuenta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_tipo_cuenta INT NOT NULL,
    numero_cuenta VARCHAR(30) NOT NULL UNIQUE,
    saldo DECIMAL(15,2) NOT NULL,
    moneda VARCHAR(10) NOT NULL,
    estado VARCHAR(20) NOT NULL,
    fecha_apertura DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_cuenta_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_cuenta_tipo
        FOREIGN KEY (id_tipo_cuenta)
        REFERENCES tipos_cuenta(id_tipo_cuenta),

    CONSTRAINT chk_estado_cuenta
        CHECK (estado IN ('activa', 'bloqueada', 'cancelada')),

    CONSTRAINT chk_saldo
        CHECK (saldo >= 0)
);

CREATE TABLE productos_financieros (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    tipo_producto VARCHAR(50) NOT NULL,
    descripcion VARCHAR(255),
    tasa_interes DECIMAL(5,2),
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT chk_estado_producto
        CHECK (estado IN ('activo', 'inactivo')),

    CONSTRAINT chk_tasa_interes
        CHECK (tasa_interes >= 0)
);

CREATE TABLE cliente_producto (
    id_cliente_producto INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    fecha_adquisicion DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_cliente_producto_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_cliente_producto_producto
        FOREIGN KEY (id_producto)
        REFERENCES productos_financieros(id_producto),

    CONSTRAINT chk_estado_cliente_producto
        CHECK (estado IN ('activo', 'cancelado', 'pendiente'))
);

CREATE TABLE categorias_transaccion (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE canales_transaccion (
    id_canal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE beneficiarios (
    id_beneficiario INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    banco VARCHAR(100),
    numero_cuenta VARCHAR(30) NOT NULL,
    tipo_cuenta VARCHAR(30),
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_beneficiario_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT chk_estado_beneficiario
        CHECK (estado IN ('activo', 'inactivo'))
);

CREATE TABLE transacciones (
    id_transaccion INT AUTO_INCREMENT PRIMARY KEY,
    id_cuenta INT NOT NULL,
    id_categoria INT NOT NULL,
    id_canal INT NOT NULL,
    id_beneficiario INT,
    tipo_transaccion VARCHAR(50) NOT NULL,
    monto DECIMAL(15,2) NOT NULL,
    descripcion VARCHAR(255),
    fecha_transaccion TIMESTAMP NOT NULL,
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaccion_cuenta
        FOREIGN KEY (id_cuenta)
        REFERENCES cuentas(id_cuenta),

    CONSTRAINT fk_transaccion_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias_transaccion(id_categoria),

    CONSTRAINT fk_transaccion_canal
        FOREIGN KEY (id_canal)
        REFERENCES canales_transaccion(id_canal),

    CONSTRAINT fk_transaccion_beneficiario
        FOREIGN KEY (id_beneficiario)
        REFERENCES beneficiarios(id_beneficiario),

    CONSTRAINT chk_estado_transaccion
        CHECK (estado IN ('completada', 'pendiente', 'anulada')),

    CONSTRAINT chk_monto
        CHECK (monto > 0)
);

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_transaccion INT NOT NULL,
    referencia_pago VARCHAR(50) NOT NULL UNIQUE,
    servicio_pagado VARCHAR(100) NOT NULL,
    valor DECIMAL(15,2) NOT NULL,
    fecha_pago TIMESTAMP NOT NULL,
    estado VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_pago_transaccion
        FOREIGN KEY (id_transaccion)
        REFERENCES transacciones(id_transaccion),

    CONSTRAINT chk_estado_pago
        CHECK (estado IN ('pagado', 'pendiente', 'rechazado')),

    CONSTRAINT chk_valor_pago
        CHECK (valor > 0)
);

CREATE TABLE auditoria_transacciones (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    id_transaccion INT NOT NULL,
    accion VARCHAR(50) NOT NULL,
    usuario_responsable VARCHAR(100) NOT NULL,
    detalle TEXT,
    fecha_evento TIMESTAMP NOT NULL,
    ip_origen VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_auditoria_transaccion
        FOREIGN KEY (id_transaccion)
        REFERENCES transacciones(id_transaccion)
);
