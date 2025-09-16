-- Consultas SELECT para el sistema GameZone
-- Este script contiene todas las consultas proporcionadas adaptadas para la estructura de la base de datos

USE itproyects;

-- ==============================================
-- 1. CONSULTAS BÁSICAS
-- ==============================================

-- SELECT * FROM itproyects.customer; (tabla original)
SELECT * FROM customer;

-- SELECT específico - Columnas seleccionadas
-- Ver solo información básica de clientes
SELECT nombre, apellido, email FROM clientes;

-- Ver información comercial de videojuegos
SELECT titulo, precio, stock, plataforma FROM videojuegos;

-- Información de contacto de clientes VIP
SELECT nombre, apellido, telefono, email 
FROM clientes;

-- SELECT con alias de columnas
SELECT 
    nombre AS 'Nombre del Cliente',
    email AS 'Correo Electrónico',
    puntos_fidelidad AS 'Puntos'
FROM clientes;

-- SELECT con cálculos
SELECT 
    titulo,
    precio,
    precio * 0.9 AS 'Precio con Descuento',
    stock,
    precio * stock AS 'Valor Total Inventario'
FROM videojuegos;

-- ==============================================
-- 2. EJEMPLOS PRÁCTICOS PARA GAMEZONE
-- ==============================================

-- 1. Videojuegos caros (más de $60.000)
SELECT titulo, precio, plataforma 
FROM videojuegos 
WHERE precio > 60000;

-- 2. Clientes con membresía específica
SELECT nombre, apellido, nivel_membresia 
FROM clientes 
WHERE nivel_membresia = 'Platino';

-- 3. Juegos de plataformas específicas
SELECT titulo, genero, precio 
FROM videojuegos 
WHERE plataforma IN ('PlayStation 5', 'Xbox Series X', 'Nintendo Switch');

-- 4. Clientes con nombres que empiecen por 'M'
SELECT nombre, apellido, email 
FROM clientes 
WHERE nombre LIKE 'M%';

-- 5. Videojuegos en rango de precio medio
SELECT titulo, precio, stock 
FROM videojuegos 
WHERE precio BETWEEN 30000 AND 70000;

-- ==============================================
-- 3. CONDICIONES COMPLEJAS
-- ==============================================

-- Combinando condiciones con AND
SELECT titulo, precio, stock 
FROM videojuegos 
WHERE genero = 'Acción' AND precio < 50000 AND stock > 5;

-- Combinando condiciones con OR
SELECT nombre, nivel_membresia, puntos_fidelidad 
FROM clientes 
WHERE nivel_membresia = 'Oro' OR puntos_fidelidad > 1000;

-- Condiciones complejas con paréntesis
SELECT titulo, precio, plataforma 
FROM videojuegos 
WHERE (genero = 'RPG' OR genero = 'Aventura') 
  AND precio BETWEEN 40000 AND 80000 
  AND stock > 0;

-- ==============================================
-- 4. ORDENAMIENTO
-- ==============================================

-- Clientes ordenados alfabéticamente
SELECT nombre, apellido, email 
FROM clientes 
ORDER BY nombre ASC;

-- Videojuegos del más caro al más barato
SELECT titulo, precio, genero 
FROM videojuegos 
ORDER BY precio DESC;

-- Ventas más recientes primero
SELECT id_venta, fecha_venta, total 
FROM ventas 
ORDER BY fecha_venta DESC;

-- Ordenar por género y luego por precio
SELECT titulo, genero, precio 
FROM videojuegos 
ORDER BY genero ASC, precio DESC;

-- Ordenar clientes por membresía y puntos
SELECT nombre, nivel_membresia, puntos_fidelidad 
FROM clientes 
ORDER BY nivel_membresia DESC, puntos_fidelidad DESC;

-- ==============================================
-- 5. LIMIT Y PAGINACIÓN
-- ==============================================

-- Top 5 videojuegos más caros
SELECT titulo, precio, plataforma 
FROM videojuegos 
ORDER BY precio DESC 
LIMIT 5;

-- Últimos 10 clientes registrados
SELECT nombre, apellido, fecha_registro 
FROM clientes 
ORDER BY fecha_registro DESC 
LIMIT 10;

-- Página 1: Primeros 10 videojuegos
SELECT titulo, precio FROM videojuegos ORDER BY titulo LIMIT 10;

-- Página 2: Siguientes 10 videojuegos (del 11 al 20)
SELECT titulo, precio FROM videojuegos ORDER BY titulo LIMIT 10 OFFSET 10;

-- Página 3: Del 21 al 30
SELECT titulo, precio FROM videojuegos ORDER BY titulo LIMIT 10 OFFSET 20;

-- ==============================================
-- 6. CONSULTAS ESPECÍFICAS SOLICITADAS
-- ==============================================

-- Consulta original solicitada
SELECT nombre, email, telefono
FROM clientes 
WHERE nivel_membresia = 'Oro'
ORDER BY nombre ASC
LIMIT 10;

-- Videojuegos disponibles ordenados por precio
SELECT titulo, precio, stock, plataforma 
FROM videojuegos 
WHERE stock > 0 
ORDER BY precio DESC 
LIMIT 10;

-- Clientes VIP con teléfono
SELECT nombre, apellido, telefono, email, puntos_fidelidad 
FROM clientes 
WHERE nivel_membresia IN ('Oro', 'Platino') 
  AND telefono IS NOT NULL 
ORDER BY puntos_fidelidad DESC;

-- Videojuegos con stock bajo (usando JOIN con proveedores)
SELECT titulo, stock, precio, p.nombre AS proveedor 
FROM videojuegos v
JOIN proveedores p ON v.id_proveedor = p.id_proveedor
WHERE stock <= 3 
ORDER BY stock ASC;

-- Ventas de la última semana
SELECT v.id_venta, v.fecha_venta, c.nombre, c.apellido, v.total 
FROM ventas v
JOIN clientes c ON v.id_cliente = c.id_cliente
WHERE v.fecha_venta >= DATE_SUB(NOW(), INTERVAL 7 DAY)
ORDER BY v.fecha_venta DESC;

-- Videojuegos de Nintendo disponibles
SELECT titulo, precio, stock, clasificacion_edad 
FROM videojuegos 
WHERE plataforma LIKE '%Nintendo%' 
  AND stock > 0 
ORDER BY precio ASC;

-- Clientes con nombres específicos y puntos altos
SELECT nombre, apellido, puntos_fidelidad, nivel_membresia 
FROM clientes 
WHERE (nombre LIKE 'A%' OR nombre LIKE 'M%' OR nombre LIKE 'S%') 
  AND puntos_fidelidad > 500 
ORDER BY puntos_fidelidad DESC;

-- Top 5 videojuegos de PlayStation 5
SELECT titulo, precio, stock, desarrollador 
FROM videojuegos 
WHERE plataforma = 'PlayStation 5' 
  AND stock > 0 
ORDER BY precio DESC 
LIMIT 5;

-- ==============================================
-- 7. CONSULTAS ADICIONALES ÚTILES
-- ==============================================

-- Resumen de ventas por cliente
SELECT 
    c.nombre,
    c.apellido,
    COUNT(v.id_venta) AS total_compras,
    SUM(v.total) AS total_gastado,
    AVG(v.total) AS promedio_compra
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_gastado DESC;

-- Videojuegos por género
SELECT 
    genero,
    COUNT(*) AS cantidad_juegos,
    AVG(precio) AS precio_promedio,
    SUM(stock) AS stock_total
FROM videojuegos
GROUP BY genero
ORDER BY cantidad_juegos DESC;

-- Clientes por nivel de membresía
SELECT 
    nivel_membresia,
    COUNT(*) AS cantidad_clientes,
    AVG(puntos_fidelidad) AS puntos_promedio
FROM clientes
GROUP BY nivel_membresia
ORDER BY cantidad_clientes DESC;

-- Ventas por mes
SELECT 
    DATE_FORMAT(fecha_venta, '%Y-%m') AS mes,
    COUNT(*) AS total_ventas,
    SUM(total) AS ingresos_totales
FROM ventas
GROUP BY DATE_FORMAT(fecha_venta, '%Y-%m')
ORDER BY mes DESC;

