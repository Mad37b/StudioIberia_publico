package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Centraliza la conexión con MySQL.
 * En local conserva los valores de desarrollo habituales; en otros equipos
 * se pueden configurar STUDIO_DB_URL, STUDIO_DB_USER y STUDIO_DB_PASSWORD.
 */
public final class ConexionBD {

    private static final String URL = System.getenv().getOrDefault("STUDIO_DB_URL","jdbc:mysql://localhost:3306/Studio_Iberia?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8"
    );
    private static final String USER = System.getenv().getOrDefault("STUDIO_DB_USER", "root");
    private static final String PASSWORD = System.getenv().getOrDefault("STUDIO_DB_PASSWORD", "");

    private ConexionBD() {
    }

    public static Connection conectar() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("No se encuentra el controlador JDBC de MySQL.", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static Connection getConexion() throws SQLException {
        return conectar();
    }
}
