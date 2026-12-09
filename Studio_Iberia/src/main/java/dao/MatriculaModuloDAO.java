
package dao;

import model.MatriculaModulo;
import util.ConexionBD;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class MatriculaModuloDAO {

    /**
     * Inscribe al alumno en un módulo del curso académico indicado.
     * Comprueba que módulo y curso académico pertenecen al mismo ciclo.
     * Si existía una matrícula inactiva, la reactiva.
     */
    public boolean matricular(int idUsuario, int idModulo, int idCursoAcademico) {

        String sqlValidar = """
            SELECT 1
            FROM modulo m
            INNER JOIN curso_academico ca
                ON m.Id_Ciclo = ca.Id_Ciclo
            WHERE m.Id_Modulo = ?
              AND ca.Id_CursoAcademico = ?
              AND m.Estado = 1
              AND ca.Activo = 1
            """;

        String sqlBuscar = """
            SELECT Id_MatriculaModulo, Estado
            FROM matricula_modulo
            WHERE Id_Usuario = ?
              AND Id_Modulo = ?
              AND Id_CursoAcademico = ?
            FOR UPDATE
            """;

        String sqlReactivar = """
            UPDATE matricula_modulo
            SET Estado = 1,
                Fecha_Matricula = NOW()
            WHERE Id_MatriculaModulo = ?
            """;

        String sqlInsertar = """
            INSERT INTO matricula_modulo
                (Id_Usuario, Id_Modulo, Id_CursoAcademico)
            VALUES (?, ?, ?)
            """;

        try (Connection con = ConexionBD.conectar()) {

            con.setAutoCommit(false);

            try {

                // 1. Validar que el módulo y el curso coinciden.
                try (PreparedStatement ps = con.prepareStatement(sqlValidar)) {

                    ps.setInt(1, idModulo);
                    ps.setInt(2, idCursoAcademico);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return false;
                        }
                    }
                }

                // 2. Comprobar si ya existe una matrícula.
                try (PreparedStatement ps = con.prepareStatement(sqlBuscar)) {

                    ps.setInt(1, idUsuario);
                    ps.setInt(2, idModulo);
                    ps.setInt(3, idCursoAcademico);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {

                            int idMatricula = rs.getInt("Id_MatriculaModulo");
                            boolean activo = rs.getBoolean("Estado");

                            // Ya estaba matriculado.
                            if (activo) {
                                con.commit();
                                return true;
                            }

                            // Reactivar matrícula anterior.
                            try (PreparedStatement actualizar =
                                    con.prepareStatement(sqlReactivar)) {

                                actualizar.setInt(1, idMatricula);
                                actualizar.executeUpdate();
                            }

                            con.commit();
                            return true;
                        }
                    }
                }

                // 3. Crear una matrícula nueva.
                try (PreparedStatement ps = con.prepareStatement(sqlInsertar)) {

                    ps.setInt(1, idUsuario);
                    ps.setInt(2, idModulo);
                    ps.setInt(3, idCursoAcademico);

                    ps.executeUpdate();
                }

                con.commit();
                return true;

            } catch (SQLException e) {

                con.rollback();
                throw e;

            } finally {
                con.setAutoCommit(true);
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                    "No se pudo registrar la matrícula del módulo.", e
            );
        }
    }

    /**
     * Comprueba si el alumno tiene matrícula activa en un módulo concreto.
     */
    public boolean estaMatriculado(
            int idUsuario,
            int idModulo,
            int idCursoAcademico) {

        String sql = """
            SELECT 1
            FROM matricula_modulo
            WHERE Id_Usuario = ?
              AND Id_Modulo = ?
              AND Id_CursoAcademico = ?
              AND Estado = 1
            LIMIT 1
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ps.setInt(2, idModulo);
            ps.setInt(3, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                    "No se pudo comprobar la matrícula del módulo.", e
            );
        }
    }

    /**
     * Lista los módulos elegidos por un alumno.
     */
    public List<MatriculaModulo> listarPorUsuario(int idUsuario) {

        List<MatriculaModulo> lista = new ArrayList<>();

        String sql = """
            SELECT
                mm.Id_MatriculaModulo,
                mm.Id_Usuario,
                mm.Id_Modulo,
                mm.Id_CursoAcademico,
                mm.Fecha_Matricula,
                mm.Estado,
                m.Nombre AS NombreModulo,
                ca.Nombre AS NombreCurso,
                ci.Nombre AS NombreCiclo
            FROM matricula_modulo mm
            INNER JOIN modulo m
                ON mm.Id_Modulo = m.Id_Modulo
            INNER JOIN curso_academico ca
                ON mm.Id_CursoAcademico = ca.Id_CursoAcademico
            INNER JOIN ciclo ci
                ON m.Id_Ciclo = ci.Id_Ciclo
            WHERE mm.Id_Usuario = ?
            ORDER BY mm.Fecha_Matricula DESC
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    MatriculaModulo m = new MatriculaModulo();

                    m.setIdMatriculaModulo(
                            rs.getInt("Id_MatriculaModulo"));

                    m.setIdUsuario(
                            rs.getInt("Id_Usuario"));

                    m.setIdModulo(
                            rs.getInt("Id_Modulo"));

                    m.setIdCursoAcademico(
                            rs.getInt("Id_CursoAcademico"));

                    m.setFechaMatricula(
                            rs.getTimestamp("Fecha_Matricula"));

                    m.setActivo(
                            rs.getBoolean("Estado"));

                    m.setNombreModulo(
                            rs.getString("NombreModulo"));

                    m.setNombreCurso(
                            rs.getString("NombreCurso"));

                    m.setNombreCiclo(
                            rs.getString("NombreCiclo"));

                    lista.add(m);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                    "No se pudieron consultar las matrículas de módulos.", e
            );
        }

        return lista;
    }

    /**
     * Cuenta las matrículas activas de un módulo y curso académico.
     */
    public int contarMatriculados(int idModulo, int idCursoAcademico) {

        String sql = """
            SELECT COUNT(*)
            FROM matricula_modulo
            WHERE Id_Modulo = ?
              AND Id_CursoAcademico = ?
              AND Estado = 1
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idModulo);
            ps.setInt(2, idCursoAcademico);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                    "No se pudo contar los alumnos del módulo.", e
            );
        }

        return 0;
    }

    /**
     * Desactiva una matrícula sin eliminar su historial.
     */
    public boolean desactivar(
            int idUsuario,
            int idModulo,
            int idCursoAcademico) {

        String sql = """
            UPDATE matricula_modulo
            SET Estado = 0
            WHERE Id_Usuario = ?
              AND Id_Modulo = ?
              AND Id_CursoAcademico = ?
              AND Estado = 1
            """;

        try (Connection con = ConexionBD.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ps.setInt(2, idModulo);
            ps.setInt(3, idCursoAcademico);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            throw new RuntimeException(
                    "No se pudo desactivar la matrícula del módulo.", e
            );
        }
    }
}
