-- SECUENCIAS
CREATE SEQUENCE seq_afp START WITH 210 INCREMENT BY 6;
CREATE SEQUENCE seq_venta START WITH 5050 INCREMENT BY 3;
CREATE SEQUENCE seq_salud START WITH 2050 INCREMENT BY 10;
CREATE SEQUENCE seq_empleado START WITH 750 INCREMENT BY 3;

-- TABLAS
CREATE TABLE REGION (
    id_region NUMBER PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL
);

CREATE TABLE MEDIO_PAGO (
    id_medio_pago NUMBER PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL
);

CREATE TABLE AFP (
    id_afp NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL
);

CREATE TABLE SALUD (
    id_salud NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL
);

CREATE TABLE MARCA (
    id_marca NUMBER PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL,
    CONSTRAINT un_marca UNIQUE(nombre)
);

CREATE TABLE CATEGORIA (
    id_categoria NUMBER PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL
);

CREATE TABLE PROVEEDOR (
    id_proveedor NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    id_region NUMBER NOT NULL,
    CONSTRAINT un_proveedor_email UNIQUE(email),
    CONSTRAINT fk_proveedor_region FOREIGN KEY(id_region) REFERENCES REGION(id_region)
);

CREATE TABLE PRODUCTO (
    id_producto NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    id_marca NUMBER NOT NULL,
    id_categoria NUMBER NOT NULL,
    stock_minimo NUMBER NOT NULL CHECK (stock_minimo >= 3),
    origen VARCHAR2(50),
    formato VARCHAR2(50),
    CONSTRAINT fk_producto_marca FOREIGN KEY(id_marca) REFERENCES MARCA(id_marca),
    CONSTRAINT fk_producto_categoria FOREIGN KEY(id_categoria) REFERENCES CATEGORIA(id_categoria)
);

CREATE TABLE EMPLEADO (
    id_empleado NUMBER PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL,
    apellido_paterno VARCHAR2(50) NOT NULL,
    apellido_materno VARCHAR2(50) NOT NULL,
    sueldo_base NUMBER NOT NULL CHECK (sueldo_base >= 400000),
    bono_jefatura NUMBER,
    id_afp NUMBER NOT NULL,
    id_salud NUMBER NOT NULL,
    activo CHAR(1) DEFAULT 'S' CHECK (activo IN ('S','N')),
    CONSTRAINT fk_empleado_afp FOREIGN KEY(id_afp) REFERENCES AFP(id_afp),
    CONSTRAINT fk_empleado_salud FOREIGN KEY(id_salud) REFERENCES SALUD(id_salud)
);

CREATE TABLE VENDEDOR (
    id_vendedor NUMBER PRIMARY KEY,
    id_empleado NUMBER NOT NULL,
    comision NUMBER CHECK (comision BETWEEN 0 AND 0.25),
    CONSTRAINT fk_vendedor_empleado FOREIGN KEY(id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENTA (
    id_venta NUMBER PRIMARY KEY,
    id_vendedor NUMBER NOT NULL,
    id_medio_pago NUMBER NOT NULL,
    fecha_venta DATE DEFAULT SYSDATE,
    total NUMBER,
    CONSTRAINT fk_venta_vendedor FOREIGN KEY(id_vendedor) REFERENCES VENDEDOR(id_vendedor),
    CONSTRAINT fk_venta_mediopago FOREIGN KEY(id_medio_pago) REFERENCES MEDIO_PAGO(id_medio_pago)
);

CREATE TABLE DETALLE_VENTA (
    id_detalle NUMBER PRIMARY KEY,
    id_venta NUMBER NOT NULL,
    id_producto NUMBER NOT NULL,
    cantidad NUMBER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMBER NOT NULL,
    CONSTRAINT fk_detalle_venta FOREIGN KEY(id_venta) REFERENCES VENTA(id_venta),
    CONSTRAINT fk_detalle_producto FOREIGN KEY(id_producto) REFERENCES PRODUCTO(id_producto)
);
