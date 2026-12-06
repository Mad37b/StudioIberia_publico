package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {

    private static final String URL ="jdbc:mysql://localhost:3306/proyectotfc?useSSL=false&serverTimezone=UTC";

    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static Connection conectar() throws SQLException {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("NO SE ENCUENTRA EL DRIVER MYSQL", e);
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
        public static Connection getConexion() throws SQLException {
            
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
}