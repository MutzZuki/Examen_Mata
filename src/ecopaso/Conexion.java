package ecopaso;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    // Cambia usuario/contraseña si tu MySQL es distinto
    public static final String URL = "jdbc:mysql://localhost:3306/examen?useUnicode=true&characterEncoding=UTF-8";
    public static final String USER = "root";
    public static final String PASS = "";

    public static Connection getConexion() throws SQLException {
        try { Class.forName("com.mysql.jdbc.Driver"); }
        catch (ClassNotFoundException e) { throw new SQLException("Driver MySQL no encontrado", e); }
        return DriverManager.getConnection(URL, USER, PASS);
    }
}