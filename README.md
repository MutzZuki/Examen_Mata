# 🌿 EcoPaso - Tienda online de calzado deportivo sostenible

![Banner EcoPaso](img/banner.jpg)

Examen práctico 3er parcial - Ingeniería de Software.
Autor: **Mata Hernández Armando Misael**

## Tecnologías
JSP / Java (Tomcat 9), MySQL (XAMPP), HTML y CSS.

## Funciones
- Catálogo con banner, categorías y cuadrícula de productos.
- Estado de inventario con color y etiqueta de texto (Disponible / Pocas unidades / Agotado).
- Carrito de compra con contador de productos.
- Confirmar compra con dirección de envío; descuenta el stock en la base de datos.
- Colores definidos como variables globales (`--color-primary`, `--color-cta`, `--color-success`), regla 60-30-10.

## Cómo ejecutarlo
1. Iniciar **Apache** y **MySQL** en XAMPP.
2. En phpMyAdmin, base `examen`, ejecutar [docs/ecopaso.sql](docs/ecopaso.sql).
3. Copiar el proyecto en `Tomcat 9.0/webapps/Examen_Mata` e iniciar Tomcat.
4. Abrir `http://localhost:8090/Examen_Mata/` (según el puerto de tu Tomcat).

La conexión (usuario `root`, sin contraseña) está en `src/ecopaso/Conexion.java`.

## Diagramas y wireframes
| Casos de uso | Clases |
|---|---|
| ![Casos de uso](img/diagramas/casos_de_uso.png) | ![Clases](img/diagramas/diagrama_clases.png) |

| Entidad-relación | Wireframe |
|---|---|
| ![ER](img/diagramas/entidad_relacion.png) | ![Wireframe](img/diagramas/wireframe_escritorio.png) |

## Productos
![EcoRun Olivo](img/1.jpg)