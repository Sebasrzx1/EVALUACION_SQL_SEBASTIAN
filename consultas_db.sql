
-- Usamos la base de datos
use temu;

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