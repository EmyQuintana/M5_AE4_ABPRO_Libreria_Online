-- Active: 1755737509921@@127.0.0.1@3306@libreria_db
CREATE DATABASE libreria_db;
USE libreria_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cliente VARCHAR(100) NOT NULL,
    correo_cliente VARCHAR(100) NOT NULL,
    telefono_cliente VARCHAR(15) NOT NULL,
    dirrecion_cliente VARCHAR(255) NOT NULL
);
CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo_libro VARCHAR(255) NOT NULL,
    autor_libro VARCHAR(100) NOT NULL,
    precio_libro DECIMAL(10, 2) NOT NULL,
    cantidad_disponible INT NOT NULL,
    categoria_libro VARCHAR(50) NOT NULL
);
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_pedido DATE NOT NULL,
    total_pedido DECIMAL(10, 2) NOT NULL,
    estado_pedido VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;
CREATE TABLE detalles_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_libro INT,
    cantidad_libro INT NOT NULL,
    precio_libro DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
) ENGINE=InnoDB;
CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    fecha_pago DATE NOT NULL,
    monto_pago DECIMAL(10, 2) NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
) ENGINE=InnoDB;

-- El campo telefono_cliente debe permitir solo valores numéricos de 10 dígitos. --
ALTER TABLE clientes
MODIFY COLUMN telefono_cliente INT;
-- El campo correo_cliente debe ser único y no puede ser nulo. --
ALTER TABLE clientes
ADD UNIQUE KEY (correo_cliente);
-- El campo cantidad_disponible en la tabla Libros no puede ser negativo. --
ALTER TABLE libros
MODIFY COLUMN cantidad_disponible INT NOT NULL CHECK (cantidad_disponible >= 0);
-- Los campos id_pedido, id_cliente y id_libro deben ser obligatorios. --
-- No es necesario alterarlas, ya fueron creadas como obligatorias por el solo echo de ser claves primarias. --
-- Cada pedido debe estar asociado a un solo cliente y cada detalle de pedido debe referirse a un solo libro. --
-- No es necesario alterarlas, ya fueron agregadas. --

--Cambiar el tipo de dato de telefono_cliente a VARCHAR(20) para permitir más flexibilidad en la entrada de números internacionales.
ALTER TABLE clientes
MODIFY COLUMN telefono_cliente VARCHAR (20);

--Modificar el campo precio_libro en Libros para que acepte un valor con hasta 3 decimales (decimales(10,3)) en lugar de dos.
ALTER TABLE libros
MODIFY COLUMN precio_libro DECIMAL (10,3);
--Actualizar la tabla Pagos para incluir un nuevo campo fecha_confirmacion que registre cuándo se confirma el pago.
ALTER TABLE pagos
ADD COLUMN fecha_confirmacion DATE;

--Insertar datos en las tablas
INSERT INTO clientes (nombre_cliente, correo_cliente, telefono_cliente, dirrecion_cliente) VALUES
('Juan Pérez', 'juan.perez@email.com', '1234567890', 'Calle Falsa 123'),
('María López', 'maria.lopez@email.com', '0987654321', 'Avenida Siempreviva 742');

INSERT INTO libros (titulo_libro, autor_libro, precio_libro, cantidad_disponible, categoria_libro) VALUES
('Cien Años de Soledad', 'Gabriel García Márquez', 25.500, 50, 'Ficción'),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 30.750, 20, 'Clásico');
INSERT INTO pedidos (id_cliente, fecha_pedido, total_pedido, estado_pedido) VALUES
(1, '2024-10-25', 56.25, 'Pendiente'),
(2, '2024-10-26', 153.50, 'Completado');
INSERT INTO detalles_pedido (id_pedido, id_libro, cantidad_libro, precio_libro) VALUES
(1, 1, 1, 25.500),
(2, 2, 2, 30.750);

INSERT INTO pagos (id_pedido, fecha_pago, monto_pago, metodo_pago, fecha_confirmacion) VALUES
(1, '2024-10-25', 56.25, 'Tarjeta de crédito', '2024-10-25'),
(2, '2024-10-26', 153.50, 'Transferencia bancaria', '2025-08-27');

--Eliminar la tabla Detalles_Pedido y sus registros cuando se haya confirmado la entrega de todos los libros de un pedido.
DROP TABLE detalles_pedido;

-- Después de realizar los cambios en la estructura de la base de datos, eliminar la tabla Pagos. --
DROP TABLE pagos;
-- Truncar la tabla Pedidos para eliminar todos los registros de pedidos. Asegurarse de que esto no afecte la integridad referencial. --
TRUNCATE TABLE pedidos;
