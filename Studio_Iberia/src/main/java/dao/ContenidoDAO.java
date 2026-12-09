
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


    /** Comprueba que el módulo y la edición académica pertenecen al mismo ciclo. */
    public boolean pertenecenAlMismoCiclo(int idModulo, int idCursoAcademico) throws SQLException {
        String sql = "SELECT 1 FROM modulo m "
                + "INNER JOIN curso_academico ca ON ca.Id_Ciclo = m.Id_Ciclo "
                + "WHERE m.Id_Modulo = ? AND ca.Id_CursoAcademico = ? LIMIT 1";
        try (Connection con = ConexionBD.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idModulo);
            ps.setInt(2, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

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
            "ORDER BY c.Id_Contenido ASC";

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
    /** Lista únicamente los contenidos publicados de un módulo y curso. */
    public List<Contenido> listarPublicadosPorModuloYCurso(int idModulo, int idCursoAcademico) throws SQLException {
        List<Contenido> lista = new ArrayList<>();
        String sql = "SELECT Id_Contenido, Id_Modulo, Id_CursoAcademico, Titulo, Descripcion, Cuerpo, Orden, Publicado "
                + "FROM contenido WHERE Id_Modulo = ? AND Id_CursoAcademico = ? AND Publicado = 1 "
                + "ORDER BY Id_Contenido ASC";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idModulo);
            ps.setInt(2, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Contenido c = new Contenido();
                    c.setIdContenido(rs.getInt("Id_Contenido"));
                    c.setIdModulo(rs.getInt("Id_Modulo"));
                    c.setIdCursoAcademico(rs.getInt("Id_CursoAcademico"));
                    c.setTitulo(rs.getString("Titulo"));
                    c.setDescripcion(rs.getString("Descripcion"));
                    c.setCuerpo(rs.getString("Cuerpo"));
                    c.setOrden(rs.getInt("Orden"));
                    c.setPublicado(rs.getBoolean("Publicado"));
                    lista.add(c);
                }
            }
        }
        return lista;
    }

    public int contarPublicados() throws SQLException {
        String sql = "SELECT COUNT(*) FROM contenido WHERE Publicado = 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

}
