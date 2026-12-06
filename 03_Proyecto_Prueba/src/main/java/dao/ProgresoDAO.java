package dao;

import model.Progreso;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProgresoDAO {

    // Consultar el progreso de un estudiante en un curso académico
    public List<Progreso> listarPorUsuarioYCurso(int idUsuario, int idCursoAcademico) {

        List<Progreso> lista = new ArrayList<>();

        String sql = """
            SELECT
                p.Id_Progreso,
                p.Id_Usuario,
                p.Id_Contenido,
                p.Estado,
                p.Fecha_Inicio,
                p.Fecha_Completado,
                c.Titulo AS TituloContenido,
                m.Nombre AS NombreModulo
            FROM progreso p
            INNER JOIN contenido c
                ON p.Id_Contenido = c.Id_Contenido
            INNER JOIN modulo m
                ON c.Id_Modulo = m.Id_Modulo
            WHERE p.Id_Usuario = ?
              AND c.Id_CursoAcademico = ?
            ORDER BY m.Orden, c.Orden
            """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ps.setInt(2, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Progreso p = new Progreso();

                    p.setIdProgreso(rs.getInt("Id_Progreso"));
                    p.setIdUsuario(rs.getInt("Id_Usuario"));
                    p.setIdContenido(rs.getInt("Id_Contenido"));

                    p.setCompletado(rs.getBoolean("Estado"));

                    p.setFechaInicio(
                            rs.getTimestamp("Fecha_Inicio"));

                    p.setFechaCompletado(
                            rs.getTimestamp("Fecha_Completado"));

                    p.setTituloContenido(
                            rs.getString("TituloContenido"));

                    p.setNombreModulo(
                            rs.getString("NombreModulo"));

                    lista.add(p);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(
                    "ERROR AL CONSULTAR EL PROGRESO: "
                    + e.getMessage(), e);
        }

        return lista;
    }

    // Contar contenidos publicados de un curso académico
    public int contarContenidosPublicados(int idCursoAcademico) {

        String sql = """
            SELECT COUNT(*)
            FROM contenido
            WHERE Id_CursoAcademico = ?
              AND Publicado = 1
            """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(
                    "ERROR AL CONTAR CONTENIDOS: " + e.getMessage(), e);
        }

        return 0;
    }

    // Contar contenidos completados por un estudiante
    public int contarContenidosCompletados(
            int idUsuario, int idCursoAcademico) {

        String sql = """
            SELECT COUNT(*)
            FROM progreso p
            INNER JOIN contenido c
                ON p.Id_Contenido = c.Id_Contenido
            WHERE p.Id_Usuario = ?
              AND c.Id_CursoAcademico = ?
              AND c.Publicado = 1
              AND p.Estado = 1
            """;

        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ps.setInt(2, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(
                    "ERROR AL CONTAR CONTENIDOS COMPLETADOS: "
                    + e.getMessage(), e);
        }

        return 0;
    }

}
