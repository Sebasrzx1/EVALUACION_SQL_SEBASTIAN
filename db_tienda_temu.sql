CREATE DATABASE IF NOT EXISTS temu
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE temu;

-- 1. TABLA DE CATEGORÍAS
CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL
);

-- 2. TABLA DE SUBCATEGORÍAS
CREATE TABLE subcategorias (
    id_subcategoria INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    id_categoria INT NOT NULL,
	FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

-- 3. TABLA DE PROVEEDORES
CREATE TABLE proveedores (
    id_proveedor INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    nit VARCHAR(20)  NOT NULL UNIQUE,
    telefono  VARCHAR(20),
    email VARCHAR(100)
);

-- 4. TABLA DE PRODUCTOS
CREATE TABLE productos (
    id_producto INT  PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2)  NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    fecha_registro  DATE NOT NULL,
    id_subcategoria INT NOT NULL,
    id_proveedor INT NOT NULL,
    FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
);

-- 5. TABAL DE CLIENTES
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(12),
    direccion TEXT
);

-- 6. TABLA DE ADMINISTRADORES
CREATE TABLE administradores (
    id_administrador INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(200)
);

-- 7. TABLA DE VENTAS
CREATE TABLE ventas (
    id_venta INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    id_cliente INT NOT NULL,
    id_administrador INT NOT NULL,
	FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
	FOREIGN KEY (id_administrador) REFERENCES administradores(id_administrador)
);

-- 8. TABLA DE DETALLE DE VENTAS
CREATE TABLE detalle_ventas (
    id_detalle INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
	FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- ============================================================
--  INSERCIÓN DE DATOS DE PRUEBA
-- ============================================================

-- Datos de Categorías
INSERT INTO categorias (nombre) VALUES
    ('Hogar'),
    ('Tecnología'),
    ('Deportes');

-- Subcategorías
INSERT INTO subcategorias (nombre, id_categoria) VALUES
    ('Sala',      1),   -- Hogar -> Sala
    ('Limpieza',    1),   -- Hogar -> Limpieza
    ('Audio',       2),   -- Tecnología -> Audio
    ('Computación', 2),   -- Tecnología -> Computación
    ('Fitness',     3);   -- Deportes -> Fitness

-- Proveedores
INSERT INTO proveedores (nombre, nit, telefono, email) VALUES
    ('Muebles Colombia S.A.',  '900123456-1', '3001234567', 'ventas@muebles.com'),
    ('Sony de Colombia',     '800987654-2', '3109876543', 'ventas@sony.com.co'),
    ('MundoTech S.A.S',    '700456789-3', '3205556677', 'info@mundotech.com'),
    ('InHogar S.A.S.',   '600321654-4', '3154443322', 'compras@inhogar.com');

-- Productos
INSERT INTO productos (nombre, precio, stock, fecha_registro, id_subcategoria, id_proveedor) VALUES
    ('Alfombra de lana',          89900.00,  50, '2025-11-10', 1, 1),
    ('Audífonos sony',          199900.00,  30, '2026-01-15', 3, 2),
    ('Teclado Mecánico DELL',149900.00, 20, '2026-02-20', 4, 3),
    ('Detergente FAB liquido',      320000.00,  15, '2025-09-05', 2, 4),
    ('Banda de Ejercicio',       75000.00,  40, '2026-03-01', 5, 4);

-- Clientes
INSERT INTO clientes (nombre, email, telefono, direccion) VALUES
    ('Ana Gómez',    'ana.gomez@email.com',    '3001112233', 'cra 7 #18-29'),
    ('Luis Herrera', 'luis.herrera@email.com', '3119998877', 'cll 12 #20-5'),
    ('Marta Ríos',   'marta.rios@email.com',   '3204445566', 'cll 9 CASA B 31-45 ');

-- Administradores
INSERT INTO administradores (nombre, email, password_hash) VALUES
    ('Carlos Mendoza', 'carlos.mendoza@tienda.com', '$2b$10$ljbvSm496P52FAJTsRXy8u8a/JSjb2m/n9VFZ41quG.L/GL9Pff6u'),
    ('Sofía Torres',   'sofia.torres@tienda.com', '$2b$10$ljbvSm496P52FAJTsRXy8u8a/JSjb2m/n9VFZ41quG.L/GL9Pff6u');

-- Ventas
INSERT INTO ventas (fecha, total, id_cliente, id_administrador) VALUES
    ('2026-03-10', 289800.00, 1, 1),
    ('2026-04-05', 199900.00, 2, 2),
    ('2026-05-20', 469800.00, 3, 1);

-- Detalle de ventas
INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
    -- Venta 1: Alfombra + Audífonos
    (1, 1, 1,  89900.00,  89900.00),
    (1, 2, 1, 199900.00, 199900.00),
    
    -- Venta 2: Audífonos
    (2, 2, 1, 199900.00, 199900.00),
    
    -- Venta 3: Teclado + Banda de ejercicio x2
    (3, 3, 2, 149900.00, 299800.00),
    (3, 5, 2,  75000.00, 150000.00);





-- CONSULTAS SQL

-- 1. Muestre nombre del producto, categoria, subcategria, ordene desde el producto más reciente al más antiguo.
SELECT 
p.nombre,
c.nombre AS categoria,
sc.nombre AS subcategoria
FROM productos p
INNER JOIN subcategorias sc ON p.id_subcategoria = sc.id_subcategoria
INNER JOIN categorias c ON sc.id_categoria = c.id_categoria
ORDER BY p.fecha_registro DESC;

-- 2. Liste cliente, administrador, total de venta, fecha de venta
SELECT
c.nombre AS cliente_atendido,
a.nombre AS administrador,
v.total,
v.fecha AS fecha_venta
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN administradores a ON v.id_administrador = a.id_administrador
ORDER BY v.fecha DESC;

-- 3. Muestre el detalle de la venta #1
SELECT 
p.nombre AS producto,
dv.cantidad AS cantidad_producto,
dv.precio_unitario,
dv.subtotal
FROM detalle_ventas dv
INNER JOIN productos p ON dv.id_producto = p.id_producto
LIMIT 1;

-- 4. Liste producto, proveedor, y NIT del proveedor
SELECT 
p.nombre AS nombre_producto,
pv.nombre AS proveedor,
pv.nit AS NIT_proveedor
FROM productos p
INNER JOIN proveedores pv ON p.id_proveedor = pv.id_proveedor;


-- 5. Muestre el total vendido por categoria 
SELECT
    c.nombre AS categoria,
    SUM(dv.subtotal) AS total_vendido
FROM detalle_ventas AS dv
INNER JOIN productos p ON dv.id_producto = p.id_producto
INNER JOIN subcategorias s ON p.id_subcategoria = s.id_subcategoria
INNER JOIN categorias c ON s.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nombre
ORDER BY total_vendido DESC;