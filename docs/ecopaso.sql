CREATE DATABASE IF NOT EXISTS ecopaso;
USE ecopaso;
CREATE TABLE categoria (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(50) NOT NULL);
CREATE TABLE producto (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, descripcion VARCHAR(255),
  precio DECIMAL(10,2) NOT NULL, stock INT NOT NULL DEFAULT 0, categoria_id INT,
  FOREIGN KEY (categoria_id) REFERENCES categoria(id));
CREATE TABLE cliente (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, correo VARCHAR(100) UNIQUE);
CREATE TABLE pedido (id INT AUTO_INCREMENT PRIMARY KEY, fecha DATE, total DECIMAL(10,2), cliente_id INT,
  FOREIGN KEY (cliente_id) REFERENCES cliente(id));
CREATE TABLE detalle_pedido (id INT AUTO_INCREMENT PRIMARY KEY, pedido_id INT, producto_id INT, cantidad INT,
  FOREIGN KEY (pedido_id) REFERENCES pedido(id), FOREIGN KEY (producto_id) REFERENCES producto(id));
INSERT INTO categoria(nombre) VALUES ('Running'),('Urbano'),('Trekking');
INSERT INTO producto(nombre,descripcion,precio,stock,categoria_id) VALUES
('EcoRun Olivo','Suela de caucho reciclado',1299,25,1),('Brisa Urbana','Algodón orgánico',1099,3,2),
('Sendero Trail','Biodegradable',1599,0,3),('Nube Verde','Vegano y ligero',999,40,2),
('Rio Flex','Espuma de caña de azúcar',1399,4,1),('Pino Alto','Corcho y cáñamo',1799,12,3);