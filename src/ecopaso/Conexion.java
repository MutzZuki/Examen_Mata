package ecopaso;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    // Cambia usuario/contraseña si tu MySQL es distinto
    public static final String URL = "jdbc:mysql://localhost/examen";
    public static final String USER = "root";
    public static final String PASS = "";

    public static Connection getConexion() throws SQLException {
        try { Class.forName("com.mysql.jdbc.Driver"); }
        catch (ClassNotFoundException e) { throw new SQLException("Driver MySQL no encontrado", e); }
        Connection cn = DriverManager.getConnection(URL, USER, PASS);
        try { cn.createStatement().execute("SET NAMES utf8"); } catch (SQLException e) { /* ignorar */ }
        return cn;
    }
}