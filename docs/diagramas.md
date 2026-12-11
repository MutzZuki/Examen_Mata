# EcoPaso - Diagramas (Caso práctico I)

## 1. Diagrama de clases
```mermaid
classDiagram
  class Cliente { -int id; -String nombre; -String correo; +registrar(); +iniciarSesion() }
  class Categoria { -int id; -String nombre }
  class Producto { -int id; -String nombre; -double precio; -int stock; -String descripcion; +getEstado(); +getEtiqueta() }
  class Pedido { -int id; -Date fecha; -double total; +agregarProducto(); +calcularTotal() }
  class DetallePedido { -int cantidad; -double subtotal }
  class ProductoDAO { +listar(); +categorias() }
  Categoria "1" --> "*" Producto
  Cliente "1" --> "*" Pedido
  Pedido "1" *-- "*" DetallePedido
  Producto "1" --> "*" DetallePedido
  ProductoDAO ..> Producto
```

## 2. Diagrama de casos de uso
```mermaid
flowchart LR
  V([Visitante]) --> A((Ver catálogo))
  V --> B((Filtrar por categoría))
  V --> C((Consultar disponibilidad))
  V --> D((Registrarse))
  CL([Cliente]) --> A
  CL --> E((Agregar al carrito))
  CL --> F((Comprar ahora))
  CL --> G((Ver pedidos))
  AD([Administrador]) --> H((Gestionar productos))
  AD --> I((Actualizar inventario))
  F -. include .-> E
  C -. extend .-> A
```

## 3. Diagrama entidad-relación
```mermaid
erDiagram
  CATEGORIA ||--o{ PRODUCTO : contiene
  CLIENTE ||--o{ PEDIDO : realiza
  PEDIDO ||--|{ DETALLE_PEDIDO : incluye
  PRODUCTO ||--o{ DETALLE_PEDIDO : aparece_en
  CATEGORIA { int id PK  varchar nombre }
  PRODUCTO { int id PK  varchar nombre  decimal precio  int stock  int categoria_id FK }
  CLIENTE { int id PK  varchar nombre  varchar correo }
  PEDIDO { int id PK  date fecha  decimal total  int cliente_id FK }
  DETALLE_PEDIDO { int id PK  int pedido_id FK  int producto_id FK  int cantidad }
```
Script SQL: [ecopaso.sql](ecopaso.sql)

## 4. Wireframes
```
+--------------------------------------------------+
| LOGO EcoPaso          Inicio  Running  Carrito   |  <- Encabezado
+--------------------------------------------------+
| Texto promocional            |   [ Imagen ]      |  <- Hero
| [Comprar ahora]              |   producto estrella|
+--------------------------------------------------+
| [Todos] [Running] [Urbano] [Trekking]            |  <- Categorías
+--------------------------------------------------+
| +--------+ +--------+ +--------+ +--------+      |
| | foto   | | foto   | | foto   | | foto   |      |  <- Cuadrícula
| | nombre | | nombre | | nombre | | nombre |      |
| | $precio| | $precio| | $precio| | $precio|      |
| |●Estado | |●Estado | |●Estado | |●Estado |      |
| |[Comprar]| |[Comprar]| |[Comprar]| |[Comprar]|  |
| +--------+ +--------+ +--------+ +--------+      |
+--------------------------------------------------+
| Pie de página                                    |
+--------------------------------------------------+
```

## 5. Layout y teoría del color
- Layout: CSS Grid (`.page`: header, hero+categorías, main, footer) y rejilla `auto-fill` de productos.
- Colores análogos: azul claro `#D6EAF3` y verde oliva `#4F5E22`.
- 60-30-10: fondo `#F4F8F3` (60%), azul/olivo claro en contenido (30%), CTA `#B4440E` (10%).
- Semántica: verde (disponible), naranja (pocas), rojo (agotado) + etiqueta de texto (RF-04).
- Contraste WCAG ≥ 4.5:1: blanco sobre `#4F5E22` ≈ 7:1, sobre `#B4440E` ≈ 5.9:1, texto de insignias sobre su fondo tintado ≥ 5:1.
- Variables globales en `css/estilos.css` (`--color-primary`, `--color-cta`, `--color-success`).