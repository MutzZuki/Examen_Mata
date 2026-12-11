-- Pegar en phpMyAdmin > base de datos "examen" > pestaña SQL
DROP TABLE IF EXISTS eco_detalle_pedido;
DROP TABLE IF EXISTS eco_pedido;
DROP TABLE IF EXISTS eco_producto;
DROP TABLE IF EXISTS eco_categoria;

CREATE TABLE eco_categoria (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE eco_producto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255),
  precio DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  categoria_id INT NOT NULL,
  FOREIGN KEY (categoria_id) REFERENCES eco_categoria(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE eco_pedido (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fecha DATETIME NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  nombre VARCHAR(100),
  direccion VARCHAR(255),
  telefono VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE eco_detalle_pedido (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pedido_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  subtotal DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (pedido_id) REFERENCES eco_pedido(id),
  FOREIGN KEY (producto_id) REFERENCES eco_producto(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO eco_categoria (id, nombre) VALUES (1,'Running'),(2,'Urbano'),(3,'Trekking');

INSERT INTO eco_producto (id, nombre, descripcion, precio, stock, categoria_id) VALUES
(1,'EcoRun Olivo','Suela de caucho reciclado y malla de botellas PET.',1299.00,25,1),
(2,'Brisa Urbana','Tenis casual con algodón orgánico.',1099.00,3,2),
(3,'Sendero Trail','Agarre para montaña, materiales biodegradables.',1599.00,0,3),
(4,'Nube Verde','Ligero, vegano y sin pegamentos tóxicos.',999.00,40,2),
(5,'Rio Flex','Amortiguación de espuma de caña de azúcar.',1399.00,4,1),
(6,'Pino Alto','Bota baja impermeable de corcho y cáñamo.',1799.00,12,3);