-- Facturacion: estructura y datos de ejemplo inventados.
-- La estructura se reconstruyo a partir de las consultas del codigo.

CREATE DATABASE IF NOT EXISTS facturacion CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE facturacion;
SET NAMES utf8mb4;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120),
  espanol VARCHAR(20),
  ingles VARCHAR(20),
  frances VARCHAR(20),
  otro VARCHAR(20),
  fecha DATE,
  genero VARCHAR(20),
  perfil VARCHAR(30),
  correo VARCHAR(150),
  usuario VARCHAR(60) NOT NULL UNIQUE,
  clave VARCHAR(255) NOT NULL,
  foto VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE cliente (
  codigo VARCHAR(20) PRIMARY KEY,
  nombre VARCHAR(120),
  nacimiento DATE,
  edad INT,
  telefono VARCHAR(30),
  tipo VARCHAR(40),
  email VARCHAR(150),
  direccion VARCHAR(200),
  foto VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE producto (
  codigo VARCHAR(20) PRIMARY KEY,
  descripcion VARCHAR(150),
  marca VARCHAR(80),
  precio DECIMAL(12,2),
  tipo VARCHAR(40),
  impuesto VARCHAR(10),
  foto VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE vendedores (
  codigo VARCHAR(20) PRIMARY KEY,
  nombre VARCHAR(120),
  nacimiento DATE,
  edad INT,
  base DECIMAL(12,2),
  comision DECIMAL(12,2),
  sueldo DECIMAL(12,2),
  direccion VARCHAR(200),
  foto VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE factura (
  id_factura VARCHAR(20) PRIMARY KEY,
  fecha DATE NOT NULL,
  id_cliente VARCHAR(20) NOT NULL,
  id_vendedor VARCHAR(20) NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES cliente (codigo),
  FOREIGN KEY (id_vendedor) REFERENCES vendedores (codigo)
) ENGINE=InnoDB;

CREATE TABLE detalle (
  id_detalle VARCHAR(20) PRIMARY KEY,
  factura VARCHAR(20) NOT NULL,
  producto VARCHAR(20) NOT NULL,
  cantidad INT NOT NULL,
  FOREIGN KEY (factura) REFERENCES factura (id_factura),
  FOREIGN KEY (producto) REFERENCES producto (codigo)
) ENGINE=InnoDB;

-- Usuario de prueba: demo / demo1234
INSERT INTO usuarios (nombre, perfil, correo, usuario, clave) VALUES
('Usuario Demo', 'Administrador', 'demo@example.com', 'demo', '$2y$10$3VcubHbmYHP3ZUVT.LKk6ug0E04.IEldIt8CnZtDOKFK1vwtboJuK');

INSERT INTO cliente (codigo, nombre, nacimiento, edad, telefono, tipo, email, direccion) VALUES
('C001', 'Cliente Ejemplo Uno', '1990-01-15', 36, '0000-0001', 'Detalle', 'cliente1@example.com', 'Dirección de ejemplo 1'),
('C002', 'Cliente Ejemplo Dos', '1985-06-20', 41, '0000-0002', 'Mayoreo', 'cliente2@example.com', 'Dirección de ejemplo 2'),
('C003', 'Cliente Ejemplo Tres', '1998-11-03', 28, '0000-0003', 'Detalle', 'cliente3@example.com', 'Dirección de ejemplo 3');

INSERT INTO producto (codigo, descripcion, marca, precio, tipo, impuesto) VALUES
('P001', 'Café molido 400 g', 'Marca Ejemplo', 95.00, 'Comida', '15%'),
('P002', 'Jugo de naranja 1 L', 'Marca Ejemplo', 42.50, 'Bebidas', '15%'),
('P003', 'Mouse USB', 'Marca Ejemplo', 180.00, 'Tecnologia', '15%');

INSERT INTO vendedores (codigo, nombre, nacimiento, edad, base, comision, sueldo, direccion) VALUES
('V001', 'Vendedor Ejemplo Uno', '1992-03-10', 34, 10000, 1500, 11500, 'Dirección de ejemplo 4'),
('V002', 'Vendedor Ejemplo Dos', '1988-09-25', 38, 10000, 2000, 12000, 'Dirección de ejemplo 5');

INSERT INTO factura VALUES ('F001', '2026-01-10', 'C001', 'V001'), ('F002', '2026-01-12', 'C002', 'V002');
INSERT INTO detalle VALUES ('D001', 'F001', 'P001', 2), ('D002', 'F002', 'P003', 1);
