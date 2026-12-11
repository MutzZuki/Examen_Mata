package ecopaso;

public class Producto {
    private int id;
    private String nombre;
    private String categoria;
    private double precio;
    private int stock;
    private String descripcion;
    private String color; // color de fondo de la imagen (variable de diseño por clase CSS)

    public Producto(int id, String nombre, String categoria, double precio, int stock, String descripcion, String color) {
        this.id = id; this.nombre = nombre; this.categoria = categoria;
        this.precio = precio; this.stock = stock; this.descripcion = descripcion; this.color = color;
    }
    public int getId() { return id; }
    public String getNombre() { return nombre; }
    public String getCategoria() { return categoria; }
    public double getPrecio() { return precio; }
    public int getStock() { return stock; }
    public String getDescripcion() { return descripcion; }
    public String getColor() { return color; }

    /** RF-02: disponible / pocas / agotado */
    public String getEstado() {
        if (stock <= 0) return "agotado";
        if (stock <= 5) return "pocas";
        return "disponible";
    }
    /** RF-04: etiqueta de texto para daltonismo */
    public String getEtiqueta() {
        if (stock <= 0) return "Agotado";
        if (stock <= 5) return "Pocas unidades (" + stock + ")";
        return "Disponible";
    }
}
