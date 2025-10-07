-- =====================================================
-- POBLAMIENTO DE DATOS - MiniMarket "Doña Marta"
-- =====================================================

-- =======================
-- Secuencias para IDs
-- =======================
-- AFP: inicia 210, incrementa 6
CREATE SEQUENCE seq_afp START WITH 210 INCREMENT BY 6;

-- SALUD: inicia 2050, incrementa 10
CREATE SEQUENCE seq_salud START WITH 2050 INCREMENT BY 10;

-- EMPLEADO: inicia 750, incrementa 3
CREATE SEQUENCE seq_empleado START WITH 750 INCREMENT BY 3;

-- VENTA: inicia 5050, incrementa 3
CREATE SEQUENCE seq_venta START WITH 5050 INCREMENT BY 3;

-- =======================
-- AFP
-- =======================
INSERT INTO AFP (id_afp, nombre) VALUES (seq_afp.NEXTVAL, 'AFP Habitat');
INSERT INTO AFP (id_afp, nombre) VALUES (seq_afp.NEXTVAL, 'AFP PlanVital');
INSERT INTO AFP (id_afp, nombre) VALUES (seq_afp.NEXTVAL, 'AFP Capital');

-- =======================
-- SALUD
-- =======================
INSERT INTO SALUD (id_salud, nombre) VALUES (seq_salud.NEXTVAL, 'Fonasa');
INSERT INTO SALUD (id_salud, nombre) VALUES (seq_salud.NEXTVAL, 'Isapre Colmena');
INSERT INTO SALUD (id_salud, nombre) VALUES (seq_salud.NEXTVAL, 'Isapre Cruz Blanca');

-- =======================
-- REGION
-- =======================
INSERT INTO REGION (id_region, nombre) VALUES (1, 'Metropolitana');
INSERT INTO REGION (id_region, nombre) VALUES (2, 'Valparaiso');
INSERT INTO REGION (id_region, nombre) VALUES (3, 'Biobío');

-- =======================
-- PROVEEDOR
-- =======================
INSERT INTO PROVEEDOR (id_proveedor, nombre, email, id_region)
VALUES (1, 'Proveedor A', 'contacto@proveedora.cl', 1);

INSERT INTO PROVEEDOR (id_proveedor, nombre, email, id_region)
VALUES (2, 'Proveedor B', 'ventas@proveedorb.cl', 2);

INSERT INTO PROVEEDOR (id_proveedor, nombre, email, id_region)
VALUES (3, 'Proveedor C', 'info@proveedorc.cl', 3);

-- =======================
-- MARCA
-- =======================
INSERT INTO MARCA (id_marca, nombre) VALUES (1, 'MarcaX');
INSERT INTO MARCA (id_marca, nombre) VALUES (2, 'MarcaY');
INSERT INTO MARCA (id_marca, nombre) VALUES (3, 'MarcaZ');

-- =======================
-- CATEGORIA
-- =======================
INSERT INTO CATEGORIA (id_categoria, nombre) VALUES (1, 'Bebidas');
INSERT INTO CATEGORIA (id_categoria, nombre) VALUES (2, 'Snacks');
INSERT INTO CATEGORIA (id_categoria, nombre) VALUES (3, 'Aseo');

-- =======================
-- PRODUCTO
-- =======================
INSERT INTO PRODUCTO (id_producto, nombre, id_marca, id_categoria, stock_minimo, origen, formato)
VALUES (1, 'Coca-Cola 500ml', 1, 1, 5, 'Nacional', 'Botella');

INSERT INTO PRODUCTO (id_producto, nombre, id_marca, id_categoria, stock_minimo, origen, formato)
VALUES (2, 'Papitas', 2, 2, 5, 'Importado', 'Bolsa');

INSERT INTO PRODUCTO (id_producto, nombre, id_marca, id_categoria, stock_minimo, origen, formato)
VALUES (3, 'Jabon', 3, 3, 10, 'Nacional', 'Barra');

-- =======================
-- EMPLEADO
-- =======================
INSERT INTO EMPLEADO (id_empleado, nombre, apellido_paterno, apellido_materno, sueldo_base, bono_jefatura, id_afp, id_salud, activo)
VALUES (seq_empleado.NEXTVAL, 'Juan', 'Perez', 'Gomez', 600000, 50000, 210, 2050, 'S');

INSERT INTO EMPLEADO (id_empleado, nombre, apellido_paterno, apellido_materno, sueldo_base, bono_jefatura, id_afp, id_salud, activo)
VALUES (seq_empleado.NEXTVAL, 'Maria', 'Lopez', 'Diaz', 700000, NULL, 216, 2060, 'S');

INSERT INTO EMPLEADO (id_empleado, nombre, apellido_paterno, apellido_materno, sueldo_base, bono_jefatura, id_afp, id_salud, activo)
VALUES (seq_empleado.NEXTVAL, 'Pedro', 'Martinez', 'Salas', 500000, 20000, 222, 2070, 'S');

INSERT INTO EMPLEADO (id_empleado, nombre, apellido_paterno, apellido_materno, sueldo_base, bono_jefatura, id_afp, id_salud, activo)
VALUES (seq_empleado.NEXTVAL, 'Ana', 'Rojas', 'Soto', 450000, NULL, 210, 2050, 'N');

-- =======================
-- VENDEDOR (con comisión)
-- =======================
ALTER TABLE VENDEDOR ADD (comision NUMBER(5,2) DEFAULT 0);

INSERT INTO VENDEDOR (id_vendedor, id_empleado, comision) VALUES (1, 750, 0.10);
INSERT INTO VENDEDOR (id_vendedor, id_empleado, comision) VALUES (2, 753, 0.15);
INSERT INTO VENDEDOR (id_vendedor, id_empleado, comision) VALUES (3, 756, 0.05);

-- =======================
-- MEDIO_PAGO
-- =======================
INSERT INTO MEDIO_PAGO (id_medio_pago, nombre) VALUES (1, 'Efectivo');
INSERT INTO MEDIO_PAGO (id_medio_pago, nombre) VALUES (2, 'Tarjeta');
INSERT INTO MEDIO_PAGO (id_medio_pago, nombre) VALUES (3, 'Transferencia');

-- =======================
-- VENTA
-- =======================
INSERT INTO VENTA (id_venta, id_vendedor, id_medio_pago, total, fecha_venta)
VALUES (seq_venta.NEXTVAL, 1, 1, 5000, TO_DATE('2025-10-06','YYYY-MM-DD'));

INSERT INTO VENTA (id_venta, id_vendedor, id_medio_pago, total, fecha_venta)
VALUES (seq_venta.NEXTVAL, 2, 2, 12000, TO_DATE('2025-10-05','YYYY-MM-DD'));

-- =======================
-- DETALLE_VENTA
-- =======================
INSERT INTO DETALLE_VENTA (id_detalle, id_venta, id_producto, cantidad, precio_unitario)
VALUES (1, 5050, 1, 2, 2500);

INSERT INTO DETALLE_VENTA (id_detalle, id_venta, id_producto, cantidad, precio_unitario)
VALUES (2, 5053, 2, 4, 3000);

INSERT INTO DETALLE_VENTA (id_detalle, id_venta, id_producto, cantidad, precio_unitario)
VALUES (3, 5053, 3, 1, 5000);
