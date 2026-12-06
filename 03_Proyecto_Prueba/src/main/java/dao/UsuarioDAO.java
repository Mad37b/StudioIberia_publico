
package dao;

import model.Usuario;
import util.ConexionBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public Usuario login(String identificador, String password) {

        String sql = """
            SELECT
                u.Id_Usuario,
                u.nombre_Usuario,
                u.correo,
                u.contraseña,
                u.id_tipo_usuario,
                u.fecha_registro,
                t.NombreTipoUsuario
            FROM usuario u
            LEFT JOIN tipousuario t
                ON u.id_tipo_usuario = t.Id_tUsuario
            WHERE (u.nombre_Usuario = ? OR u.correo = ?)
              AND u.contraseña = ?
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, identificador);
            ps.setString(2, identificador);
            ps.setString(3, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Usuario u = new Usuario();

                    u.setId(rs.getInt("Id_Usuario"));
                    u.setNombre(rs.getString("nombre_Usuario"));
                    u.setEmail(rs.getString("correo"));
                    u.setPassword(rs.getString("contraseña"));
                    u.setRol(rs.getString("NombreTipoUsuario"));
                    u.setActivo(true);
                    u.setFechaRegistro(
                        rs.getTimestamp("fecha_registro")
                    );

                    return u;
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(
                "ERROR EN LOGIN: " + e.getMessage(), e
            );
        }

        return null;
    }

    public List<Usuario> listar() {

        List<Usuario> lista = new ArrayList<>();

        String sql = """
            SELECT
                u.Id_Usuario,
                u.nombre_Usuario,
                u.correo,
                u.contraseña,
                u.id_tipo_usuario,
                u.fecha_registro,
                t.NombreTipoUsuario
            FROM usuario u
            LEFT JOIN tipousuario t
                ON u.id_tipo_usuario = t.Id_tUsuario
            ORDER BY u.Id_Usuario DESC
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Usuario u = new Usuario();

                u.setId(rs.getInt("Id_Usuario"));
                u.setNombre(rs.getString("nombre_Usuario"));
                u.setEmail(rs.getString("correo"));
                u.setPassword(rs.getString("contraseña"));
                u.setRol(rs.getString("NombreTipoUsuario"));
                u.setActivo(true);
                u.setFechaRegistro(
                    rs.getTimestamp("fecha_registro")
                );

                lista.add(u);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }
}