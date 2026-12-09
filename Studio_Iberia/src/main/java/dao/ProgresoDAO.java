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

    /** Registra la finalización de un contenido sin duplicar el progreso. */
    public boolean marcarCompletado(int idUsuario, int idContenido) {
        String sql = "INSERT INTO progreso (Id_Usuario, Id_Contenido, Estado, Fecha_Inicio, Fecha_Completado) "
                + "VALUES (?, ?, 1, NOW(), NOW()) "
                + "ON DUPLICATE KEY UPDATE Estado = 1, "
                + "Fecha_Inicio = COALESCE(Fecha_Inicio, NOW()), Fecha_Completado = NOW()";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idContenido);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo actualizar el progreso.", e);
        }
    }

    public java.util.Set<Integer> listarIdsCompletados(int idUsuario, int idCursoAcademico) {
        java.util.Set<Integer> ids = new java.util.HashSet<>();
        String sql = "SELECT p.Id_Contenido FROM progreso p INNER JOIN contenido c ON c.Id_Contenido = p.Id_Contenido "
                + "WHERE p.Id_Usuario = ? AND c.Id_CursoAcademico = ? AND p.Estado = 1 AND c.Publicado = 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ids.add(rs.getInt(1));
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo consultar el progreso del estudiante.", e);
        }
        return ids;
    }

    // Cuenta únicamente los contenidos publicados del módulo elegido.
    public int contarContenidosPublicados(int idModulo, int idCursoAcademico) {
        String sql = "SELECT COUNT(*) FROM contenido "
                + "WHERE Id_Modulo = ? AND Id_CursoAcademico = ? AND Publicado = 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idModulo);
            ps.setInt(2, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (SQLException e) {
            throw new RuntimeException("ERROR AL CONTAR CONTENIDOS DEL MÓDULO: " + e.getMessage(), e);
        }
    }

    // Cuenta los contenidos completados dentro del módulo en el que está matriculado.
    public int contarContenidosCompletados(int idUsuario, int idModulo, int idCursoAcademico) {
        String sql = "SELECT COUNT(*) FROM progreso p "
                + "INNER JOIN contenido c ON p.Id_Contenido = c.Id_Contenido "
                + "WHERE p.Id_Usuario = ? AND c.Id_Modulo = ? "
                + "AND c.Id_CursoAcademico = ? AND c.Publicado = 1 AND p.Estado = 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idModulo);
            ps.setInt(3, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (SQLException e) {
            throw new RuntimeException("ERROR AL CONTAR CONTENIDOS COMPLETADOS DEL MÓDULO: " + e.getMessage(), e);
        }
    }

    // Devuelve los contenidos completados de un módulo concreto.
    public java.util.Set<Integer> listarIdsCompletados(int idUsuario, int idModulo, int idCursoAcademico) {
        java.util.Set<Integer> ids = new java.util.HashSet<>();
        String sql = "SELECT p.Id_Contenido FROM progreso p "
                + "INNER JOIN contenido c ON c.Id_Contenido = p.Id_Contenido "
                + "WHERE p.Id_Usuario = ? AND c.Id_Modulo = ? AND c.Id_CursoAcademico = ? "
                + "AND p.Estado = 1 AND c.Publicado = 1";
        try (Connection con = ConexionBD.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idModulo);
            ps.setInt(3, idCursoAcademico);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ids.add(rs.getInt(1));
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo consultar el progreso del módulo.", e);
        }
        return ids;
    }

}
