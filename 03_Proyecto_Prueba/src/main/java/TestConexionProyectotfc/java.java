/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package TestConexionProyectotfc;

/**
 *
 * @author Ulises III
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class java {

    // Ajusta puerto, usuario y contraseña según tu instalación local de MySQL/MariaDB
    private static final String URL = "jdbc:mysql://localhost:3306/proyectotfc?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static void main(String[] args) {
        String sql = """
                SELECT u.Id_Usuario, u.nombre_Usuario, u.contraseña, u.correo,
                       u.telefono, t.NombreTipoUsuario
                FROM usuario u
                LEFT JOIN tipousuario t ON u.id_tipo_usuario = t.Id_tUsuario
                """;

        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("Conexión correcta a la base de datos 'proyectotfc'.\n");
            System.out.printf("%-4s %-15s %-16s %-26s %-12s %-18s%n",
                    "ID", "Usuario", "Contraseña", "Correo", "Teléfono", "Tipo");
            System.out.println("-".repeat(105));

            int contador = 0;
            while (rs.next()) {
                contador++;
                System.out.printf("%-4d %-15s %-16s %-26s %-12s %-18s%n",
                        rs.getInt("Id_Usuario"),
                        rs.getString("nombre_Usuario"),
                        rs.getString("contraseña"),
                        rs.getString("correo"),
                        rs.getString("telefono"),
                        rs.getString("NombreTipoUsuario"));
            }

            System.out.println("\nTotal de filas leídas: " + contador);

        } catch (SQLException e) {
            System.err.println("Error al conectar o consultar 'proyectotfc': " + e.getMessage());
            e.printStackTrace();
        }
    }
}