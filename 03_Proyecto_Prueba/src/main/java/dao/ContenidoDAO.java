
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Contenido;
import util.ConexionBD;

public class ContenidoDAO {

    // LISTAR TODOS LOS CONTENIDOS
    public List<Contenido> listarTodos() throws SQLException {

        List<Contenido> lista = new ArrayList<>();

        String sql =
            "SELECT c.*, tc.Nombre AS tipo_nombre, " +
            "m.Nombre AS modulo_nombre " +
            "FROM contenido c " +
            "INNER JOIN tipocontenido tc " +
            "ON c.Id_TipoContenido = tc.Id_TipoContenido " +
            "INNER JOIN modulo m " +
            "ON c.Id_Modulo = m.Id_Modulo " +
            "ORDER BY c.Id_Contenido DESC";

        try (Connection con = ConexionBD. getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Contenido contenido = new Contenido();

                contenido.setIdContenido(
                    rs.getInt("Id_Contenido"));

                contenido.setIdModulo(
                    rs.getInt("Id_Modulo"));

                contenido.setIdCursoAcademico(
                    rs.getInt("Id_CursoAcademico"));

                contenido.setIdTipoContenido(
                    rs.getInt("Id_TipoContenido"));

                contenido.setTitulo(
                    rs.getString("Titulo"));

                contenido.setDescripcion(
                    rs.getString("Descripcion"));

                contenido.setCuerpo(
                    rs.getString("Cuerpo"));

                contenido.setOrden(
                    rs.getInt("Orden"));

                contenido.setPublicado(
                    rs.getBoolean("Publicado"));

                contenido.setTipoContenido(
                    rs.getString("tipo_nombre"));

                contenido.setNombreModulo(
                    rs.getString("modulo_nombre"));

                lista.add(contenido);
            }
        }

        return lista;
    }

    // OBTENER CONTENIDO POR ID
    public Contenido obtenerPorId(int id) throws SQLException {

        String sql =
            "SELECT * FROM contenido WHERE Id_Contenido = ?";

        try (Connection con = ConexionBD. getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Contenido contenido = new Contenido();

                    contenido.setIdContenido(
                        rs.getInt("Id_Contenido"));

                    contenido.setIdModulo(
                        rs.getInt("Id_Modulo"));

                    contenido.setIdCursoAcademico(
                        rs.getInt("Id_CursoAcademico"));

                    contenido.setIdTipoContenido(
                        rs.getInt("Id_TipoContenido"));

                    contenido.setTitulo(
                        rs.getString("Titulo"));

                    contenido.setDescripcion(
                        rs.getString("Descripcion"));

                    contenido.setCuerpo(
                        rs.getString("Cuerpo"));

                    contenido.setOrden(
                        rs.getInt("Orden"));

                    contenido.setPublicado(
                        rs.getBoolean("Publicado"));

                    return contenido;
                }
            }
        }

        return null;
    }

    // CREAR CONTENIDO
    public boolean crear(Contenido contenido) throws SQLException {

        String sql =
            "INSERT INTO contenido " +
            "(Id_Modulo, Id_CursoAcademico, Id_TipoContenido, " +
            "Titulo, Descripcion, Cuerpo, Orden, Publicado) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = ConexionBD. getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contenido.getIdModulo());
            ps.setInt(2, contenido.getIdCursoAcademico());
            ps.setInt(3, contenido.getIdTipoContenido());

            ps.setString(4, contenido.getTitulo());
            ps.setString(5, contenido.getDescripcion());
            ps.setString(6, contenido.getCuerpo());

            ps.setInt(7, contenido.getOrden());
            ps.setBoolean(8, contenido.isPublicado());

            return ps.executeUpdate() > 0;
        }
    }

    // MODIFICAR CONTENIDO
    public boolean modificar(Contenido contenido) throws SQLException {

        String sql =
            "UPDATE contenido SET " +
            "Id_Modulo = ?, " +
            "Id_CursoAcademico = ?, " +
            "Id_TipoContenido = ?, " +
            "Titulo = ?, " +
            "Descripcion = ?, " +
            "Cuerpo = ?, " +
            "Orden = ?, " +
            "Publicado = ? " +
            "WHERE Id_Contenido = ?";

        try (Connection con = ConexionBD. getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contenido.getIdModulo());
            ps.setInt(2, contenido.getIdCursoAcademico());
            ps.setInt(3, contenido.getIdTipoContenido());

            ps.setString(4, contenido.getTitulo());
            ps.setString(5, contenido.getDescripcion());
            ps.setString(6, contenido.getCuerpo());

            ps.setInt(7, contenido.getOrden());
            ps.setBoolean(8, contenido.isPublicado());

            ps.setInt(9, contenido.getIdContenido());

            return ps.executeUpdate() > 0;
        }
    }

    // ELIMINAR CONTENIDO
    public boolean eliminar(int id) throws SQLException {

        String sql =
            "DELETE FROM contenido WHERE Id_Contenido = ?";

        try (Connection con = ConexionBD. getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;
        }
    }
}
