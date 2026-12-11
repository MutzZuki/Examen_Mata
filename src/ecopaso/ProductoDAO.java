package ecopaso;

import java.sql.*;
import java.util.*;

public class ProductoDAO {
    private static Producto map(ResultSet rs) throws SQLException {
        int id = rs.getInt("id");
        return new Producto(id, rs.getString("nombre"), rs.getString("categoria"), rs.getDouble("precio"),
                rs.getInt("stock"), rs.getString("descripcion"), id % 2 == 1 ? "olivo" : "cielo");
    }
    private static final String SEL = "SELECT p.id,p.nombre,p.descripcion,p.precio,p.stock,c.nombre AS categoria "
            + "FROM eco_producto p JOIN eco_categoria c ON c.id=p.categoria_id ";

    public static List<Producto> listar() throws SQLException {
        List<Producto> l = new ArrayList<Producto>();
        Connection cn = Conexion.getConexion();
        try {
            ResultSet rs = cn.createStatement().executeQuery(SEL + "ORDER BY p.id");
            while (rs.next()) l.add(map(rs));
        } finally { cn.close(); }
        return l;
    }
    public static Producto buscar(int id) throws SQLException {
        Connection cn = Conexion.getConexion();
        try {
            PreparedStatement ps = cn.prepareStatement(SEL + "WHERE p.id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        } finally { cn.close(); }
    }
    public static List<String> categorias() throws SQLException {
        List<String> l = new ArrayList<String>();
        Connection cn = Conexion.getConexion();
        try {
            ResultSet rs = cn.createStatement().executeQuery("SELECT nombre FROM eco_categoria ORDER BY id");
            while (rs.next()) l.add(rs.getString(1));
        } finally { cn.close(); }
        return l;
    }
    /** Confirma la compra: descuenta stock y guarda pedido. Devuelve id del pedido. */
    public static int comprar(Map<Integer, Integer> carrito, String nombre, String direccion, String telefono) throws SQLException {
        Connection cn = Conexion.getConexion();
        try {
            cn.setAutoCommit(false);
            try {
                double total = 0;
                List<Object[]> det = new ArrayList<Object[]>();
                for (Map.Entry<Integer, Integer> e : carrito.entrySet()) {
                    PreparedStatement up = cn.prepareStatement("UPDATE eco_producto SET stock=stock-? WHERE id=? AND stock>=?");
                    up.setInt(1, e.getValue()); up.setInt(2, e.getKey()); up.setInt(3, e.getValue());
                    if (up.executeUpdate() == 0) throw new SQLException("Stock insuficiente para el producto " + e.getKey());
                    PreparedStatement pr = cn.prepareStatement("SELECT precio FROM eco_producto WHERE id=?");
                    pr.setInt(1, e.getKey());
                    ResultSet rs = pr.executeQuery(); rs.next();
                    double sub = rs.getDouble(1) * e.getValue();
                    total += sub;
                    det.add(new Object[]{e.getKey(), e.getValue(), sub});
                }
                PreparedStatement ip = cn.prepareStatement("INSERT INTO eco_pedido(fecha,total,nombre,direccion,telefono) VALUES(NOW(),?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
                ip.setDouble(1, total); ip.setString(2, nombre); ip.setString(3, direccion); ip.setString(4, telefono); ip.executeUpdate();
                ResultSet k = ip.getGeneratedKeys(); k.next();
                int pid = k.getInt(1);
                for (Object[] d : det) {
                    PreparedStatement id = cn.prepareStatement("INSERT INTO eco_detalle_pedido(pedido_id,producto_id,cantidad,subtotal) VALUES(?,?,?,?)");
                    id.setInt(1, pid); id.setInt(2, (Integer) d[0]); id.setInt(3, (Integer) d[1]); id.setDouble(4, (Double) d[2]);
                    id.executeUpdate();
                }
                cn.commit();
                return pid;
            } catch (SQLException ex) { cn.rollback(); throw ex; }
        } finally { cn.close(); }
    }
}