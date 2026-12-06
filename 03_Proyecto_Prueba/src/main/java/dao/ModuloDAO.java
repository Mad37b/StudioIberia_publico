
package dao;

import model.Modulo;
import model.Ciclo;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ModuloDAO {

    // Obtener ciclo
    public Ciclo obtenerCiclo(int idCiclo) {

        String sql = """
            SELECT Id_Ciclo, Nombre, Siglas
            FROM ciclo
            WHERE Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    Ciclo ciclo = new Ciclo();

                    ciclo.setId(rs.getInt("Id_Ciclo"));
                    ciclo.setNombre(rs.getString("Nombre"));
                    ciclo.setSiglas(rs.getString("Siglas"));

                    return ciclo;
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al consultar el ciclo: " + e.getMessage(), e);
        }

        return null;
    }

    // Listar módulos de un ciclo
    public List<Modulo> listarPorCiclo(int idCiclo) {

        List<Modulo> modulos = new ArrayList<>();

        String sql = """
            SELECT Id_Modulo, Nombre, Descripcion, Orden, Estado
            FROM modulo
            WHERE Id_Ciclo = ?
            ORDER BY Orden, Nombre
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Modulo modulo = new Modulo();

                    modulo.setId(rs.getInt("Id_Modulo"));
                    modulo.setNombre(rs.getString("Nombre"));
                    modulo.setDescripcion(rs.getString("Descripcion"));
                    modulo.setOrden(rs.getInt("Orden"));
                    modulo.setEstado(rs.getBoolean("Estado"));

                    modulos.add(modulo);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al listar módulos: " + e.getMessage(), e);
        }

        return modulos;
    }

    // Crear módulo
    public boolean crear(int idCiclo, String nombre, String descripcion, int orden) {

        String sql = """
            INSERT INTO modulo
                (Id_Ciclo, Nombre, Descripcion, Orden, Estado)
            VALUES (?, ?, ?, ?, 1)
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCiclo);
            ps.setString(2, nombre);
            ps.setString(3, descripcion);
            ps.setInt(4, orden);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al crear el módulo: " + e.getMessage(), e);
        }
    }

    // Modificar módulo
    public boolean actualizar(
            int idModulo,
            int idCiclo,
            String nombre,
            String descripcion,
            int orden,
            boolean estado) {

        String sql = """
            UPDATE modulo
            SET Nombre = ?,
                Descripcion = ?,
                Orden = ?,
                Estado = ?
            WHERE Id_Modulo = ?
              AND Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setString(2, descripcion);
            ps.setInt(3, orden);
            ps.setBoolean(4, estado);
            ps.setInt(5, idModulo);
            ps.setInt(6, idCiclo);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al actualizar el módulo: " + e.getMessage(), e);
        }
    }

    // Eliminar módulo
    public boolean eliminar(int idModulo, int idCiclo) {

        String sql = """
            DELETE FROM modulo
            WHERE Id_Modulo = ?
              AND Id_Ciclo = ?
        """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idModulo);
            ps.setInt(2, idCiclo);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw new RuntimeException("Error al eliminar el módulo: " + e.getMessage(), e);
        }
    }
}
