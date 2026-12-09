package dao;

import model.Rama;
import util.ConexionBD;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Acceso a datos de las ramas formativas.
 * En la base de datos esta entidad se almacena en la tabla `formacion`.
 */
public class RamaDAO {

    private Rama map(ResultSet rs) throws SQLException {
        Rama rama = new Rama();
        rama.setId(rs.getInt("Id_Formacion"));
        rama.setNombre(rs.getString("Nombre"));
        rama.setDescripcion(rs.getString("Descripcion"));
        rama.setIcono(rs.getString("Icono"));
        rama.setEstado(rs.getBoolean("Estado"));
        // La tabla formacion no tiene una columna Clave.
        rama.setClave(null);
        return rama;
    }

    public List<Rama> listar(boolean soloActivas) {
        List<Rama> lista = new ArrayList<>();
        String sql = "SELECT Id_Formacion, Nombre, Descripcion, Icono, Estado "
                + "FROM formacion "
                + (soloActivas ? "WHERE Estado = 1 " : "")
                + "ORDER BY Nombre";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("No se pudieron cargar las formaciones", e);
        }
        return lista;
    }

    public Rama obtener(int id) {
        String sql = "SELECT Id_Formacion, Nombre, Descripcion, Icono, Estado "
                + "FROM formacion WHERE Id_Formacion = ?";
        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo consultar la formación", e);
        }
    }

    public boolean guardar(Rama rama) {
        boolean nueva = rama.getId() <= 0;
        String sql = nueva
                ? "INSERT INTO formacion (Nombre, Descripcion, Icono, Estado) VALUES (?, ?, ?, ?)"
                : "UPDATE formacion SET Nombre = ?, Descripcion = ?, Icono = ?, Estado = ? WHERE Id_Formacion = ?";

        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            ps.setString(1, rama.getNombre());
            ps.setString(2, rama.getDescripcion());
            ps.setString(3, rama.getIcono());
            ps.setBoolean(4, rama.isEstado());
            if (!nueva) ps.setInt(5, rama.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo guardar la formación", e);
        }
    }

    public boolean cambiarEstado(int id, boolean estado) {
        String sql = "UPDATE formacion SET Estado = ? WHERE Id_Formacion = ?";
        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            ps.setBoolean(1, estado);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo cambiar el estado de la formación", e);
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM formacion WHERE Id_Formacion = ?";
        try (Connection conexion = ConexionBD.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("No se puede eliminar una formación con ciclos asociados", e);
        }
    }
}
