-- Creación de las tablas para el sistema GameZone
-- Este script crea las tablas necesarias para implementar las consultas del sistema de videojuegos

USE itproyects;

-- Tabla de proveedores
CREATE TABLE IF NOT EXISTS proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    contacto VARCHAR(200),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(300),
    created_date DATETIME NOT NULL DEFAULT NOW()
) ENGINE=InnoDB;

-- Tabla de clientes (GameZone)
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(300),
    nivel_membresia ENUM('Bronce', 'Plata', 'Oro', 'Platino') DEFAULT 'Bronce',
    puntos_fidelidad INT DEFAULT 0,
    fecha_registro DATETIME NOT NULL DEFAULT NOW(),
    created_date DATETIME NOT NULL DEFAULT NOW()
) ENGINE=InnoDB;

-- Tabla de videojuegos
CREATE TABLE IF NOT EXISTS videojuegos (
    id_videojuego INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    genero VARCHAR(100) NOT NULL,
    plataforma VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    desarrollador VARCHAR(200),
    clasificacion_edad VARCHAR(20),
    id_proveedor INT,
    created_date DATETIME NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_videojuegos_proveedor FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
) ENGINE=InnoDB;

-- Tabla de ventas
CREATE TABLE IF NOT EXISTS ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_venta DATETIME NOT NULL DEFAULT NOW(),
    total DECIMAL(10,2) NOT NULL,
    metodo_pago ENUM('Efectivo', 'Tarjeta', 'Transferencia') DEFAULT 'Efectivo',
    created_date DATETIME NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;

-- Tabla de detalles de venta
CREATE TABLE IF NOT EXISTS detalle_venta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_videojuego INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    created_date DATETIME NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_detalle_venta FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    CONSTRAINT fk_detalle_videojuego FOREIGN KEY (id_videojuego) REFERENCES videojuegos(id_videojuego)
) ENGINE=InnoDB;

-- Insertar datos de ejemplo para proveedores
INSERT INTO proveedores (nombre, contacto, telefono, email, direccion) VALUES
('Electronic Arts', 'Juan Pérez', '3001234567', 'contacto@ea.com', 'Calle 123 #45-67, Bogotá'),
('Ubisoft Colombia', 'María García', '3002345678', 'ventas@ubisoft.co', 'Carrera 15 #93-47, Bogotá'),
('Sony Interactive', 'Carlos López', '3003456789', 'info@sony.com', 'Av. 68 #25-47, Bogotá'),
('Microsoft Gaming', 'Ana Martínez', '3004567890', 'gaming@microsoft.com', 'Calle 100 #11-20, Bogotá'),
('Nintendo Colombia', 'Luis Rodríguez', '3005678901', 'nintendo@colombia.com', 'Carrera 7 #32-16, Bogotá');

-- Insertar datos de ejemplo para clientes
INSERT INTO clientes (nombre, apellido, email, telefono, direccion, nivel_membresia, puntos_fidelidad, fecha_registro) VALUES
('Andrés', 'Quintero', 'andres.quintero@email.com', '3001111111', 'Calle 80 #10-15', 'Platino', 2500, '2024-01-15 10:30:00'),
('María', 'González', 'maria.gonzalez@email.com', '3002222222', 'Carrera 15 #45-20', 'Oro', 1800, '2024-02-20 14:15:00'),
('Carlos', 'López', 'carlos.lopez@email.com', '3003333333', 'Av. 68 #25-30', 'Plata', 1200, '2024-03-10 09:45:00'),
('Ana', 'Martínez', 'ana.martinez@email.com', '3004444444', 'Calle 100 #11-25', 'Oro', 1600, '2024-01-25 16:20:00'),
('Luis', 'Rodríguez', 'luis.rodriguez@email.com', '3005555555', 'Carrera 7 #32-10', 'Bronce', 800, '2024-04-05 11:10:00'),
('Sofía', 'Hernández', 'sofia.hernandez@email.com', '3006666666', 'Calle 127 #15-40', 'Platino', 2200, '2024-02-14 13:30:00'),
('Miguel', 'Díaz', 'miguel.diaz@email.com', '3007777777', 'Av. 19 #80-25', 'Oro', 1500, '2024-03-22 15:45:00'),
('Laura', 'Sánchez', 'laura.sanchez@email.com', '3008888888', 'Carrera 50 #25-60', 'Plata', 1000, '2024-04-12 12:00:00'),
('Alejandro', 'Ramírez', 'alejandro.ramirez@email.com', '3009999999', 'Calle 85 #15-30', 'Bronce', 600, '2024-05-01 10:15:00'),
('Valentina', 'Castro', 'valentina.castro@email.com', '3010000000', 'Av. 13 #45-70', 'Platino', 2800, '2024-01-08 14:25:00');

-- Insertar datos de ejemplo para videojuegos
INSERT INTO videojuegos (titulo, genero, plataforma, precio, stock, desarrollador, clasificacion_edad, id_proveedor) VALUES
('FIFA 24', 'Deportes', 'PlayStation 5', 250000, 15, 'EA Sports', 'E', 1),
('Call of Duty: Modern Warfare III', 'Acción', 'Xbox Series X', 320000, 8, 'Infinity Ward', 'M', 2),
('The Legend of Zelda: Tears of the Kingdom', 'Aventura', 'Nintendo Switch', 280000, 12, 'Nintendo EPD', 'E10+', 5),
('Spider-Man 2', 'Acción', 'PlayStation 5', 350000, 6, 'Insomniac Games', 'T', 3),
('Hogwarts Legacy', 'RPG', 'PlayStation 5', 300000, 10, 'Avalanche Software', 'T', 2),
('Mario Kart 8 Deluxe', 'Carreras', 'Nintendo Switch', 220000, 20, 'Nintendo EAD', 'E', 5),
('Forza Horizon 5', 'Carreras', 'Xbox Series X', 280000, 7, 'Playground Games', 'E', 4),
('Assassin\'s Creed Mirage', 'Aventura', 'PlayStation 5', 290000, 9, 'Ubisoft Bordeaux', 'M', 2),
('Super Mario Bros. Wonder', 'Plataformas', 'Nintendo Switch', 240000, 18, 'Nintendo EPD', 'E', 5),
('Starfield', 'RPG', 'Xbox Series X', 320000, 5, 'Bethesda Game Studios', 'M', 4),
('God of War Ragnarök', 'Acción', 'PlayStation 5', 380000, 4, 'Santa Monica Studio', 'M', 3),
('Animal Crossing: New Horizons', 'Simulación', 'Nintendo Switch', 260000, 14, 'Nintendo EPD', 'E', 5),
('Cyberpunk 2077', 'RPG', 'PlayStation 5', 270000, 8, 'CD Projekt Red', 'M', 2),
('Gran Turismo 7', 'Carreras', 'PlayStation 5', 310000, 6, 'Polyphony Digital', 'E', 3),
('Xenoblade Chronicles 3', 'RPG', 'Nintendo Switch', 300000, 7, 'Monolith Soft', 'T', 5);

-- Insertar datos de ejemplo para ventas
INSERT INTO ventas (id_cliente, fecha_venta, total, metodo_pago) VALUES
(1, '2024-12-01 10:30:00', 250000, 'Tarjeta'),
(2, '2024-12-02 14:15:00', 320000, 'Efectivo'),
(3, '2024-12-03 09:45:00', 280000, 'Transferencia'),
(4, '2024-12-04 16:20:00', 350000, 'Tarjeta'),
(5, '2024-12-05 11:10:00', 220000, 'Efectivo'),
(6, '2024-12-06 13:30:00', 300000, 'Tarjeta'),
(7, '2024-12-07 15:45:00', 280000, 'Transferencia'),
(8, '2024-12-08 12:00:00', 290000, 'Efectivo'),
(9, '2024-12-09 10:15:00', 240000, 'Tarjeta'),
(10, '2024-12-10 14:25:00', 320000, 'Transferencia'),
(1, '2024-12-11 10:30:00', 380000, 'Tarjeta'),
(2, '2024-12-12 14:15:00', 260000, 'Efectivo'),
(3, '2024-12-13 09:45:00', 270000, 'Transferencia'),
(4, '2024-12-14 16:20:00', 310000, 'Tarjeta'),
(5, '2024-12-15 11:10:00', 300000, 'Efectivo');

-- Insertar datos de ejemplo para detalles de venta
INSERT INTO detalle_venta (id_venta, id_videojuego, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 1, 250000, 250000),
(2, 2, 1, 320000, 320000),
(3, 3, 1, 280000, 280000),
(4, 4, 1, 350000, 350000),
(5, 6, 1, 220000, 220000),
(6, 5, 1, 300000, 300000),
(7, 7, 1, 280000, 280000),
(8, 8, 1, 290000, 290000),
(9, 9, 1, 240000, 240000),
(10, 10, 1, 320000, 320000),
(11, 11, 1, 380000, 380000),
(12, 12, 1, 260000, 260000),
(13, 13, 1, 270000, 270000),
(14, 14, 1, 310000, 310000),
(15, 15, 1, 300000, 300000);

-- Actualizar el esquema de versiones
INSERT INTO schema_version (version, version_name, created_date) VALUES (4, 'ITP1.4__create_gamezone_tables.sql', NOW());

-- ROLLBACK (Para eliminar la migración en caso de fallos de manera ordenada)
-- SET SQL_SAFE_UPDATES = 0;
-- DROP TABLE IF EXISTS detalle_venta;
-- DROP TABLE IF EXISTS ventas;
-- DROP TABLE IF EXISTS videojuegos;
-- DROP TABLE IF EXISTS clientes;
-- DROP TABLE IF EXISTS proveedores;
-- DELETE FROM schema_version WHERE version = 4;

