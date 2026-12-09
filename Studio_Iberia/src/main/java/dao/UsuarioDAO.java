
package dao;

import model.Usuario;
import util.ConexionBD;
import util.PasswordUtil;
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
            ORDER BY u.Id_Usuario DESC
            LIMIT 1
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, identificador);
            ps.setString(2, identificador);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    String almacenada = rs.getString("contraseña");
                    if (!PasswordUtil.verificar(password, almacenada)) {
                        return null;
                    }
                    int idUsuario = rs.getInt("Id_Usuario");
                    if (!PasswordUtil.estaHasheada(almacenada)) {
                        actualizarHashAntiguo(idUsuario, almacenada, PasswordUtil.hash(password));
                    }

                    Usuario u = new Usuario();

                    u.setId(rs.getInt("Id_Usuario"));
                    u.setNombre(rs.getString("nombre_Usuario"));
                    u.setEmail(rs.getString("correo"));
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

    private void actualizarHashAntiguo(int idUsuario, String anterior, String nuevoHash) {
        String sql = "UPDATE usuario SET contraseña = ? WHERE Id_Usuario = ? AND contraseña = ?";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nuevoHash);
            ps.setInt(2, idUsuario);
            ps.setString(3, anterior);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo actualizar el formato de la contraseña.", e);
        }
    }

    public boolean registrarEstudiante(String nombre, String correo, String password) {
        String sql = "INSERT INTO usuario (nombre_Usuario, contraseña, correo, id_tipo_usuario) "
                + "SELECT ?, ?, ?, Id_tUsuario FROM tipousuario WHERE NombreTipoUsuario = 'Estudiante' LIMIT 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nombre);
            ps.setString(2, PasswordUtil.hash(password));
            ps.setString(3, correo);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            if (e.getSQLState() != null && e.getSQLState().startsWith("23")) return false;
            throw new RuntimeException("No se pudo registrar el estudiante.", e);
        }
    }

    public List<Usuario> listar() {

        List<Usuario> lista = new ArrayList<>();

        String sql = """
            SELECT
                u.Id_Usuario,
                u.nombre_Usuario,
                u.correo,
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
    public int contarTodos() {
        String sql = "SELECT COUNT(*) FROM usuario";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo contar los usuarios.", e);
        }
    }

    /** Actualiza datos y rol de una cuenta que no sea SuperAdministrador. */
    public boolean actualizarDesdeAdmin(int idUsuario, String nombre, String correo, String rol) {
        if (idUsuario <= 0 || nombre == null || nombre.isBlank()
                || correo == null || correo.isBlank()
                || rol == null
                || !java.util.Set.of("Estudiante", "Moderador", "Administrador").contains(rol)) {
            return false;
        }
        String sql = "UPDATE usuario SET nombre_Usuario = ?, correo = ?, "
                + "id_tipo_usuario = (SELECT t.Id_tUsuario FROM tipousuario t WHERE t.NombreTipoUsuario = ?) "
                + "WHERE Id_Usuario = ? "
                + "AND id_tipo_usuario <> (SELECT sa.Id_tUsuario FROM tipousuario sa WHERE sa.NombreTipoUsuario = 'SuperAdministrador') "
                + "AND ? IN ('Estudiante', 'Moderador', 'Administrador')";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nombre.trim());
            ps.setString(2, correo.trim());
            ps.setString(3, rol);
            ps.setInt(4, idUsuario);
            ps.setString(5, rol);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            if (e.getSQLState() != null && e.getSQLState().startsWith("23")) return false;
            throw new RuntimeException("No se pudo actualizar el usuario.", e);
        }
    }

    /** Elimina cuentas normales, pero nunca una cuenta SuperAdministrador. */
    public boolean eliminarDesdeAdmin(int idUsuario) {
        if (idUsuario <= 0) return false;
        String sql = "DELETE FROM usuario WHERE Id_Usuario = ? "
                + "AND id_tipo_usuario <> (SELECT sa.Id_tUsuario FROM tipousuario sa WHERE sa.NombreTipoUsuario = 'SuperAdministrador')";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            // Las claves foráneas preservan matrículas y progreso históricos.
            if (e.getSQLState() != null && e.getSQLState().startsWith("23")) return false;
            throw new RuntimeException("No se pudo eliminar el usuario.", e);
        }
    }

}
